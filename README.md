# PAR Infinity Ruby SDK

For Ruby 2.7 or newer.

[SDK page](https://par-infinity.com/developers/sdks/) | [API reference](https://par-infinity.com/developers/api/)

## Install

Add this to your `Gemfile` and run `bundle install`:

```ruby
gem "parinfinity"
```

## Use

```ruby
require "parinfinity/client"

client = ParInfinity::Client.new(ENV["PARINFINITY_API_KEY"]) # portal: System > API Keys

sent = client.send_sms(to: "12025550123", message: "Hello", bind_name: "my-sms-account")
puts sent.origination_message_id # a list for messages over 159 characters

orders = client.numbers.inbound_orders(page_number: 1, page_size: 50).data
```

Areas: `sms`, `account`, `numbers`, `voice`, `email`, `whatsapp`, `rcs`, `media`, `flow`, `ai`.

Errors: `ParInfinity::ApiError` (`code`, `reason`), `ConnectionFailed`, `ResultUnknown`, `InvalidSignature`.

Webhooks: `ParInfinity::Webhooks.verify(secret, headers, raw_body)` with the raw body, before parsing JSON.

## Good to know

- **Errors after a timeout:** "result unknown" means the request was sent but no answer came. It may have been processed: check before repeating a send, a call or an order, or you can be charged twice. "Connection failed" means it was never sent, so trying again is safe.
- **Rate limit:** on 429 the SDK waits as long as the API says and tries again, up to 3 times. It repeats nothing else that was sent.
- **Unknown IDs** give a 404 error.
- **Response signatures** are checked automatically.
- **Webhooks** can arrive more than once: ignore an `event_id` you already processed.
- Keep the API key on your server, never in an app or web page.

`bind_name` / `bindName` is the name of your SMS account in the portal. Every method is described in [docs](docs).

## AI

- Do not set `stream`, and do not use the plain text format for transcriptions: the SDK reads JSON answers only. The call raises an error after the API did the work, so it can be charged. To stream, use a library made for OpenAI with the base URL `https://api.par-infinity.com/api/v1/ai/openai`.
- An answer can take longer than the usual 30 seconds: set `timeout` when you make the client.

## Changed in 0.2.0

- New: RCS messages, and the AI endpoints in the OpenAI format.
- `create_transcription` and `create_chat_completion` take `idempotency_key:` as an option, because it is optional now. **Change your calls.**

## License

MIT, see [LICENSE](LICENSE).
