# ParInfinity::CreateInboundTrunkResponse

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **status** | **String** |  | [optional] |
| **message** | **String** |  | [optional] |
| **data** | [**InboundTrunk**](InboundTrunk.md) |  | [optional] |

## Example

```ruby
require 'parinfinity'

instance = ParInfinity::CreateInboundTrunkResponse.new(
  status: ok,
  message: Inbound trunk created,
  data: null
)
```

