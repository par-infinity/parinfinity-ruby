# ParInfinity::SmsSend

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **from** | **String** | Approved sender ID or number. Leave it out to use the sender ID saved in the portal for the country of the number. | [optional] |
| **to** | **String** |  |  |
| **message** | **String** | Use #OTP4# and #OTP6# as placeholder to generate OTP |  |
| **bind_name** | **String** |  |  |
| **pe_id** | **String** | Optional. Send pe_id and template_id together. | [optional] |
| **template_id** | **String** | Optional. Send pe_id and template_id together. | [optional] |

## Example

```ruby
require 'parinfinity'

instance = ParInfinity::SmsSend.new(
  from: 12345,
  to: 123456789,
  message: This is a test message,
  bind_name: bind1,
  pe_id: 54342445353452,
  template_id: 2372168395432
)
```

