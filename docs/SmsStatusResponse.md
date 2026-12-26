# ParInfinity::SmsStatusResponse

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **data** | [**Array&lt;SmsStatusItem&gt;**](SmsStatusItem.md) |  | [optional] |
| **not_found** | **Array&lt;String&gt;** |  | [optional] |

## Example

```ruby
require 'parinfinity'

instance = ParInfinity::SmsStatusResponse.new(
  data: null,
  not_found: null
)
```

