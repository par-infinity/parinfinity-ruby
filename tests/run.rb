require "json"
require "net/http"
require "tempfile"
$LOAD_PATH.unshift File.expand_path("../lib", __dir__)
require "parinfinity/client"

API = ENV["FAKE_API"] || "http://127.0.0.1:8099"
RUN = "ruby#{Process.clock_gettime(Process::CLOCK_REALTIME, :nanosecond)}"
$passed = $failed = 0
def test(name) yield; $passed += 1
rescue StandardError, ScriptError => e then $failed += 1; puts "FAIL #{name}: #{e.class} #{e.message[0, 400]} #{e.backtrace[0].split('/').last}" end
def same(want, got) raise "want #{want.inspect} got #{got.inspect}" unless want == got end
def fails(type, code = nil)
  yield
rescue type => e then raise "code #{e.code}" if code && e.code != code; e
else raise ScriptError, "no #{type}" end
def make(s, **o) ParInfinity::Client.new("test-key", host: "#{API}/#{RUN}/#{s}/api/v1", **o) end
def calls(s) JSON.parse(Net::HTTP.get(URI("#{API}/#{RUN}/#{s}/_calls"))) end
def sms(c) c.send_sms(to: "12025550123", message: "Hi", bind_name: "b", from: "12345") end
E_ = ParInfinity::ApiError

test("send, then a dead reused connection") do
  c = make("reused-drop"); same "acba1293an", sms(c).origination_message_id
  fails(ParInfinity::ResultUnknown) { sms(c) }
  got = calls("reused-drop"); same 2, got.size
  same ["POST", "/api/v1/sms/send/", "test-key", "parinfinity-ruby/0.2.1"], got[0].values_at("method", "path", "auth", "agent")
  same({ "from" => "12345", "to" => "12025550123", "message" => "Hi", "bind_name" => "b" }, JSON.parse(got[0]["body"]))
end
ops = JSON.parse(Net::HTTP.get(URI("#{API}/_ops"))); same 61, ops.size
ok = make("ok"); low = ->(s) { s.to_s.downcase.delete("_-") }
areas = [ok.sms, ok.account, ok.numbers, ok.voice, ok.email, ok.whatsapp, ok.rcs, ok.media, ok.flow, ok.ai]
ops.each do |op|
  test(op["id"]) do
    area = areas.find { |a| a.public_methods(false).any? { |m| low.(m) == low.(op["id"]) } } or raise "no SDK method"
    m = area.method(area.public_methods(false).find { |x| low.(x) == low.(op["id"]) })
    values = op["params"].to_h { |p| [low.(p["name"]), p["value"]] }
    (op["form"] || []).each { |f| values[low.(f["name"])] = f["file"] ? Tempfile.new.tap { |t| t.write("file-content"); t.flush; t.rewind } : f["value"] }
    args = m.parameters.select { |k, _| k == :req }.map do |_, n|
      values.fetch(low.(n)) { op["schema"] == "ExecuteFlowRequest" ? op["body"] : ParInfinity.const_get(op["schema"].sub(/^./, &:upcase)).build_from_hash(op["body"]) }
    end
    raise "no result" if m.call(*args).nil?
  end
end
test("429") do
  same "ok", sms(make("limited")).status; same 2, calls("limited").size
  fails(E_, 429) { sms(make("limited-always", max_retries: 1)) }; same 2, calls("limited-always").size
  fails(E_, 429) { sms(make("limited-long")) }; same 1, calls("limited-long").size
end
test("an upload is repeated whole after 429") do
  c = ParInfinity::Client.new("test-key", host: "#{API}/#{RUN}u/limited/api/v1")
  c.ai.create_transcription(Tempfile.new.tap { |t| t.write("file-content"); t.flush }, "your-model", idempotency_key: "order-1042-summary")
end
%w[slow drop].each { |s| test("never repeats: #{s}") { fails(ParInfinity::ResultUnknown) { sms(make(s, timeout: 0.7)) }; same 1, calls(s).size } }
test("errors") do
  fails(E_, 500) { sms(make("e500")) }; same 1, calls("e500").size
  e = fails(E_, 401) { make("e401").balance }; same "Invalid token", e.reason; same false, e.message.include?("test-key")
  fails(ParInfinity::InvalidSignature) { make("bad-signature").balance }
  fails(E_, 302) { make("redirect").balance }; same 0, calls("stolen").size
  fails(ParInfinity::ConnectionFailed) { ParInfinity::Client.new("k", host: "http://127.0.0.1:1").balance }
  fails(ArgumentError) { ParInfinity::Client.new(" ") }
  fails(ArgumentError) { ParInfinity::Client.new("k", host: "http://api.par-infinity.com/api/v1") }
  same false, make("ok").inspect.include?("test-key")
end
test("not found") do
  c = make("empty"); fails(E_, 404) { c.numbers.inbound_order("x") }; fails(E_, 404) { c.whatsapp.whatsapp_template("x") }
  same [], c.numbers.inbound_orders.data; same [], c.account.kyc_types.data
end
test("trunk update") do
  n = make("update").numbers
  n.inbound_trunk_update("t", ParInfinity::UpdateInboundTrunkRequest.new(label: "New"))
  n.inbound_trunk_update("t", ParInfinity::UpdateInboundTrunkRequest.new(strip: 0, prefix: ""))
  same [{ "label" => "New" }, { "strip" => 0, "prefix" => "" }], calls("update").map { |c| JSON.parse(c["body"]) }
end
test("chat: text, images and AI errors") do
  chat = lambda do |s, content|
    make(s).ai.create_open_ai_chat_completion(ParInfinity::OpenAIChatRequest.new(model: "m", messages: [ParInfinity::ChatMessage.new(role: "user", content: content)]))
  end
  parts = JSON.parse('[{"type": "text", "text": "What is this?"}, {"type": "image_url", "image_url": {"url": "https://example.com/a.png"}}]')
  objects = [ParInfinity::ChatContentPart.new(type: "text", text: "What is this?"),
             ParInfinity::ChatContentPart.new(type: "image_url", image_url: ParInfinity::ChatContentPartImageUrl.new(url: "https://example.com/a.png"))]
  ["Hello", parts, objects].each { |c| chat.("chat", c) }
  same ["Hello", parts, parts], calls("chat").map { |c| JSON.parse(c["body"])["messages"][0]["content"] }
  same "This model does not exist", fails(E_, 404) { chat.("ai-error", "Hello") }.reason
  # The README says that these do not work. When this fails, they do: change the README.
  q = { model: "m", stream: true, messages: [ParInfinity::ChatMessage.new(role: "user", content: "Hello")] }
  fails(StandardError) { make("stream").ai.create_open_ai_chat_completion(ParInfinity::OpenAIChatRequest.new(q)) }
  fails(StandardError) { make("stream").ai.create_chat_completion(ParInfinity::ChatCompletionRequest.new(q)) }
  fails(StandardError) { make("text").ai.create_open_ai_transcription(Tempfile.new, "m", response_format: "text") }
end
test("RCS calendar button sends ISO times") do
  at = Time.utc(2030, 1, 31, 10)
  button = ParInfinity::RcsSuggestion.new(type: "calendar", text: "Add", title: "Visit", start_time: at, end_time: at + 3600)
  make("rcs").rcs.send_rcs_message(ParInfinity::SendRcsMessageRequest.new(from: "my-agent", to: "12025550123", message_type: "text", traffic_type: "transaction", message: "Hi", suggestions: [button]))
  same %w[2030-01-31T10:00:00Z 2030-01-31T11:00:00Z], JSON.parse(calls("rcs")[0]["body"])["suggestions"][0].values_at("start_time", "end_time")
end
test("recording") { same "ID3\x00\xff\r\n".b, make("recording").voice.get_call_recording("call-123").b }
test("webhook") do
  body = '{"event_id":"1"}'; now = Time.now.to_i
  h = ->(ts, a = "x-webhook-timestamp", b = "X-Webhook-Signature") { { a => ts.to_s, b => "sha256=" + OpenSSL::HMAC.hexdigest("SHA256", "s", "#{ts}.#{body}") } }
  v = ParInfinity::Webhooks.method(:verify)
  same [true, true, false, false, false, false], [v.("s", h.(now), body), v.("s", h.(now, "HTTP_X_WEBHOOK_TIMESTAMP", "HTTP_X_WEBHOOK_SIGNATURE"), body), v.("x", h.(now), body), v.("s", h.(now), body + " "), v.("s", h.(now - 400), body), v.("s", {}, body)]
end
puts "#{$passed} passed, #{$failed} failed"
exit($failed.zero? ? 0 : 1)
