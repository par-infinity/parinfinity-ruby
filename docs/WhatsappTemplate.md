# ParInfinity::WhatsappTemplate

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **template_id** | **String** |  | [optional] |
| **template_name** | **String** |  | [optional] |
| **status** | **String** |  | [optional] |
| **category** | **String** |  | [optional] |
| **language** | **String** |  | [optional] |
| **business_id** | **String** |  | [optional] |

## Example

```ruby
require 'parinfinity'

instance = ParInfinity::WhatsappTemplate.new(
  template_id: 594425479261596,
  template_name: order_update,
  status: APPROVED,
  category: UTILITY,
  language: en_US,
  business_id: 102290129340398
)
```

