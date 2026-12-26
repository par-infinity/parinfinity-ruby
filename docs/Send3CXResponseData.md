# ParInfinity::Send3CXResponseData

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **record_type** | **String** |  | [optional] |
| **direction** | **String** |  | [optional] |
| **id** | **String** |  | [optional] |
| **type** | **String** |  | [optional] |
| **from** | [**Send3CXResponseDataFrom**](Send3CXResponseDataFrom.md) |  | [optional] |
| **to** | [**Array&lt;Send3CXResponseDataToInner&gt;**](Send3CXResponseDataToInner.md) |  | [optional] |
| **text** | **String** |  | [optional] |
| **received_at** | **Time** |  | [optional] |

## Example

```ruby
require 'parinfinity'

instance = ParInfinity::Send3CXResponseData.new(
  record_type: message,
  direction: outbound,
  id: a1b2c3d4-e5f6-7890-abcd-ef1234567890,
  type: SMS,
  from: null,
  to: null,
  text: null,
  received_at: null
)
```

