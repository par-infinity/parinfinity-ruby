# ParInfinity::SmsSendResponse

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **status** | **String** |  | [optional] |
| **message** | **String** |  | [optional] |
| **origination_message_id** | [**SmsSendResponseOriginationMessageId**](SmsSendResponseOriginationMessageId.md) |  | [optional] |
| **otp** | **String** | Only when the message had &#x60;#OTP4#&#x60; or &#x60;#OTP6#&#x60;: the code that was sent. | [optional] |

## Example

```ruby
require 'parinfinity'

instance = ParInfinity::SmsSendResponse.new(
  status: ok,
  message: Message Sent,
  origination_message_id: null,
  otp: 482913
)
```

