# ParInfinity::RcsCapabilities

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **to** | **String** |  | [optional] |
| **reachable** | **Boolean** |  | [optional] |
| **features** | **Array&lt;String&gt;** |  | [optional] |

## Example

```ruby
require 'parinfinity'

instance = ParInfinity::RcsCapabilities.new(
  to: 12025550123,
  reachable: null,
  features: null
)
```

