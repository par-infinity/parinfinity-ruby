# Handwritten client on top of the generated code; not changed by regenerating.
require "json"
require "openssl"
require "time"
require "uri"
require "parinfinity"
require "parinfinity/webhooks"

module ParInfinity
  # The API could not be reached. The request was not sent, so it is safe to try again.
  class ConnectionFailed < StandardError; end

  # The connection broke or timed out after the request was sent: the API may have processed it. Check before
  # repeating a send, a call or an order, or you can be charged twice.
  class ResultUnknown < StandardError; end

  # X-Signature-SHA256 does not match the response.
  class InvalidSignature < StandardError; end

  class ApiError
    # Why the API refused the request.
    def reason
      error = JSON.parse(response_body.to_s)["error"]
      error["reason"] || error["message"] if error.is_a?(Hash) # AI errors have only a message
    rescue JSON::ParserError, TypeError
      nil
    end
  end

  # All API areas with one API key (portal: System > API Keys).
  class Client
    DEFAULT_HOST = "https://api.par-infinity.com/api/v1".freeze

    attr_reader :sms, :account, :numbers, :voice, :email, :whatsapp, :rcs, :media, :flow, :ai

    # timeout: seconds per request. max_retries: retries after 429 only. max_wait: longest wait for the rate limit in
    # seconds; a longer one is raised as the 429.
    def initialize(api_key, host: DEFAULT_HOST, timeout: 30, max_retries: 3, max_wait: 60)
      api_key = api_key.to_s.strip
      raise ArgumentError, "api_key is required" if api_key.empty?

      uri = URI(host)
      unless uri.scheme == "https" || %w[localhost 127.0.0.1 [::1]].include?(uri.host)
        raise ArgumentError, "host must start with https://, or the API key would be sent unencrypted"
      end
      config = Configuration.new do |c|
        c.scheme = uri.scheme
        c.host = uri.port == uri.default_port ? uri.host : "#{uri.host}:#{uri.port}"
        c.base_path = uri.path
        c.api_key["Authorization"] = api_key
        c.timeout = timeout
        c.return_binary_data = true
      end
      config.use(Transport, key: api_key, max_retries: max_retries, max_wait: max_wait)
      http = Http.new(config)
      http.user_agent = "parinfinity-ruby/0.2.0"
      @sms = SMSApi.new(http)
      @account = AccountApi.new(http)
      @numbers = NumbersApi.new(http)
      @voice = VoiceApi.new(http)
      @email = EmailApi.new(http)
      @whatsapp = WhatsAppApi.new(http)
      @rcs = RCSApi.new(http)
      @media = MediaApi.new(http)
      @flow = FlowApi.new(http)
      @ai = AIApi.new(http)
    end

    # Send one SMS. bind_name is your SMS account; without from the saved sender ID is used.
    def send_sms(to:, message:, bind_name:, from: nil)
      sms.send_sms(SmsSend.new({ to: to, message: message, bind_name: bind_name, from: from }.compact))
    end

    # Balance, overdraft and currency of the account.
    def balance
      account.client_balance
    end

    # The API key stays out of logs and consoles.
    def inspect
      "#<ParInfinity::Client>"
    end
  end

  # Sends times as 2026-01-31T10:00:00Z. The generated code sends 2026-01-31 10:00:00 UTC, which the API refuses.
  class Http < ApiClient
    def object_to_hash(obj)
      iso(super)
    end

    private

    def iso(value)
      case value
      when Hash then value.transform_values { |v| iso(v) }
      when Array then value.map { |v| iso(v) }
      when Time, DateTime then value.iso8601
      else value
      end
    end
  end
  private_constant :Http

  class Transport < Faraday::Middleware
    NOT_SENT = [Errno::ECONNREFUSED, Errno::EHOSTUNREACH, Errno::ENETUNREACH, SocketError, Net::OpenTimeout].freeze
    # GET paths for one item. The API answers an unknown ID with 200 and empty data.
    SINGLE_ITEM = %r{/(?:kyc/(?!types/|documents/)[^/]+
      |inbound/(?:countries|destinations|packages|orders|numbers|trunks)/[^/]+
      |whatsapp/(?:business|number|template|interactive)/[^/]+)/\z}x.freeze

    def initialize(app, options)
      super
      @key = options.fetch(:key)
      @max_retries = options.fetch(:max_retries)
      @max_wait = options.fetch(:max_wait)
    end

    def call(env)
      body = env[:body]
      headers = env[:request_headers].dup
      on_data = env[:request].on_data
      attempt = 0
      loop do
        env[:body] = body
        env[:request_headers] = headers.dup
        rewind(body)
        env[:request].on_data = nil # recordings are read whole, so that an error is never mistaken for audio
        response = send_once(env)
        # The API sends 429 before it processes anything, so a retry never repeats a send.
        if response.status == 429 && attempt < @max_retries
          reset = response.headers["X-RateLimit-Reset"].to_i
          wait = reset.positive? ? reset : 2**attempt
          if wait <= @max_wait
            attempt += 1
            sleep(wait)
            next
          end
        end
        check(env, response)
        on_data&.call(response.body, response.body.bytesize) if response.success?
        return response
      end
    end

    private

    # A retry sends uploads from the start again.
    def rewind(body)
      parts = body.is_a?(Hash) ? body.values : [body]
      parts.each do |part|
        io = part.respond_to?(:io) ? part.io : part
        io.rewind if io.respond_to?(:rewind)
      end
    end

    def send_once(env)
      @app.call(env)
    rescue Faraday::ConnectionFailed, Faraday::TimeoutError, Faraday::SSLError => e
      cause = e.wrapped_exception || e.cause
      raise ConnectionFailed, "Could not connect to the API: #{e.message}" if e.is_a?(Faraday::SSLError) || NOT_SENT.any? { |c| cause.is_a?(c) }

      raise ResultUnknown, "No complete answer from the API; the request may have been processed: #{e.message}"
    end

    def check(env, response)
      content = response.body.to_s
      # Not every answer is signed: refused keys and streamed recordings are not.
      signature = response.headers["X-Signature-SHA256"].to_s.strip.downcase
      unless signature.empty? || OpenSSL.secure_compare(OpenSSL::HMAC.hexdigest("SHA256", @key, content), signature)
        raise InvalidSignature, "The response signature is wrong: the response was changed on the way."
      end
      return unless env[:method] == :get && response.status == 200 && env[:url].path.match?(SINGLE_ITEM)

      data = begin
        JSON.parse(content)
      rescue JSON::ParserError
        nil
      end
      return unless data.is_a?(Hash) && data.key?("data") && (data["data"].nil? || data["data"].empty?)

      raise ApiError.new(code: 404, message: "Not Found", response_headers: response.headers,
                         response_body: '{"error":{"code":404,"message":"Not Found","reason":"No item has this ID"}}')
    end
  end
  private_constant :Transport
end
