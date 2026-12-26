# ParInfinity::MakeVoiceCallRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **to** | **String** |  |  |
| **from** | **String** |  |  |
| **number** | **String** |  |  |
| **from_type** | **String** |  |  |

## Example

```ruby
require 'parinfinity'

instance = ParInfinity::MakeVoiceCallRequest.new(
  to: 15551928124,
  from: 15559381231,
  number: 123456789,
  from_type: null
)
```

