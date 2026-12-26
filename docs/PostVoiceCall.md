# ParInfinity::PostVoiceCall

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **status** | **String** |  |  |
| **message** | **String** |  |  |
| **originate_call_id** | **String** | ID of this call request. The same value is sent as &#x60;originate_call_id&#x60; in the call&#39;s &#x60;call_notification&#x60; webhooks, and it can be used to download the call&#39;s recording with &#x60;GET /call/recording/{call_id}&#x60;.  |  |

## Example

```ruby
require 'parinfinity'

instance = ParInfinity::PostVoiceCall.new(
  status: ok,
  message: Call Originated,
  originate_call_id: 3f0c8a52-5d1e-4b8e-9c55-2b6f8f1d7a10
)
```

