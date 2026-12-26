# ParInfinity::WhatsappBusiness

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **business_id** | **String** |  | [optional] |
| **business_name** | **String** |  | [optional] |
| **message_template_namespace** | **String** |  | [optional] |
| **user_timezone** | **String** |  | [optional] |
| **business_manager_id** | **String** |  | [optional] |

## Example

```ruby
require 'parinfinity'

instance = ParInfinity::WhatsappBusiness.new(
  business_id: 102290129340398,
  business_name: Test company,
  message_template_namespace: null,
  user_timezone: null,
  business_manager_id: null
)
```

