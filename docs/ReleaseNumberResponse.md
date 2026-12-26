# ParInfinity::ReleaseNumberResponse

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **status** | **String** |  | [optional] |
| **message** | **String** |  | [optional] |
| **number** | **String** |  | [optional] |

## Example

```ruby
require 'parinfinity'

instance = ParInfinity::ReleaseNumberResponse.new(
  status: ok,
  message: Number released,
  number: 4930123456
)
```

