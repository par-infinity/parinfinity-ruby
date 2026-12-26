# Handwritten; not changed by regenerating.
require "openssl"

module ParInfinity
  module Webhooks
    # True when a webhook request really comes from PAR Infinity and is at most +tolerance+ seconds old.
    # +raw_body+ is the body as received, before parsing JSON. Events can arrive more than once: ignore an
    # event_id you already processed.
    def self.verify(secret, headers, raw_body, tolerance: 300)
      raise ArgumentError, "secret is required" if secret.to_s.empty?

      # Rack names headers HTTP_X_WEBHOOK_TIMESTAMP
      found = headers.to_h { |k, v| [k.to_s.downcase.tr("_", "-").sub(/\Ahttp-/, ""), Array(v).first.to_s] }
      timestamp = found["x-webhook-timestamp"].to_s
      return false unless timestamp.match?(/\A[0-9]{1,12}\z/) && (Time.now.to_i - timestamp.to_i).abs <= tolerance

      expected = "sha256=" + OpenSSL::HMAC.hexdigest("SHA256", secret, "#{timestamp}.".b + raw_body.b)
      OpenSSL.secure_compare(expected, found["x-webhook-signature"].to_s)
    end
  end
end
