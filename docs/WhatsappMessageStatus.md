# ParInfinity::WhatsappMessageStatus

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **message_id** | **String** | &#x60;id&#x60; from **Send a WhatsApp message**. | [optional] |
| **from_number** | **String** |  | [optional] |
| **destination_number** | **String** |  | [optional] |
| **message_direction** | **String** |  | [optional] |
| **wa_id** | **String** |  | [optional] |
| **status** | **String** |  | [optional] |
| **sent_time** | **String** | UTC | [optional] |

## Example

```ruby
require 'parinfinity'

instance = ParInfinity::WhatsappMessageStatus.new(
  message_id: null,
  from_number: 15551234567,
  destination_number: 12025550123,
  message_direction: OUT,
  wa_id: null,
  status: delivered,
  sent_time: 2026-01-31 12:00:00 +0000
)
```

