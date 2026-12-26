# ParInfinity::WhatsappNumber

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **phone_number** | **String** |  | [optional] |
| **phone_number_id** | **String** |  | [optional] |
| **quality_rating** | **String** |  | [optional] |
| **number_status** | **String** |  | [optional] |
| **assigned_department** | **String** |  | [optional] |
| **business_id** | **String** |  | [optional] |

## Example

```ruby
require 'parinfinity'

instance = ParInfinity::WhatsappNumber.new(
  phone_number: 15551234567,
  phone_number_id: 106540352242922,
  quality_rating: GREEN,
  number_status: null,
  assigned_department: null,
  business_id: 102290129340398
)
```

