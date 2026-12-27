# ParInfinity::SendRcsMessageResponse

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** |  |  |
| **status** | **String** |  |  |
| **error** | **String** |  | [optional] |
| **error_code** | **String** | Google&#39;s HTTP status, empty when there is no error or no answer | [optional] |

## Example

```ruby
require 'parinfinity'

instance = ParInfinity::SendRcsMessageResponse.new(
  id: 0b7f2c3e-6a41-4c2d-9d55-2f1e8a7b9c10,
  status: null,
  error: ,
  error_code: 
)
```

