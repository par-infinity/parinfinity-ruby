# ParInfinity::SmsStatusItemDeliveryReport

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **status** | **String** |  | [optional] |
| **error** | **String** |  | [optional] |
| **done_date** | **String** |  | [optional] |

## Example

```ruby
require 'parinfinity'

instance = ParInfinity::SmsStatusItemDeliveryReport.new(
  status: DELIVRD,
  error: 000,
  done_date: null
)
```

