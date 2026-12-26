# ParInfinity::SendWhatsappMessageResponse

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **status** | **String** |  |  |
| **wa_id** | **String** | WhatsApp message ID; &#x60;-&#x60; when &#x60;status&#x60; is &#x60;failed&#x60;. |  |
| **id** | **String** | Our message ID. |  |

## Example

```ruby
require 'parinfinity'

instance = ParInfinity::SendWhatsappMessageResponse.new(
  status: sent,
  wa_id: wamid.HBgLMTIwMjU1NTAxMjM,
  id: null
)
```

