# ParInfinity::Send3CXResponseDataToInner

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **phone_number** | **String** |  | [optional] |
| **status** | **String** |  | [optional] |

## Example

```ruby
require 'parinfinity'

instance = ParInfinity::Send3CXResponseDataToInner.new(
  phone_number: +12025550123,
  status: queued
)
```

