# ParInfinity::Send3CXRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **from** | **String** | One of your numbers forwarded to 3CX, E.164. |  |
| **to** | [**Send3CXRequestTo**](Send3CXRequestTo.md) |  |  |
| **text** | **String** |  |  |

## Example

```ruby
require 'parinfinity'

instance = ParInfinity::Send3CXRequest.new(
  from: +12025550100,
  to: null,
  text: Hello from our team
)
```

