# ParInfinity::UpdateInboundTrunkResponse

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **status** | **String** |  | [optional] |
| **message** | **String** |  | [optional] |
| **numbers_updated** | **Integer** |  | [optional] |
| **data** | [**InboundTrunk**](InboundTrunk.md) |  | [optional] |

## Example

```ruby
require 'parinfinity'

instance = ParInfinity::UpdateInboundTrunkResponse.new(
  status: ok,
  message: Inbound trunk updated,
  numbers_updated: 2,
  data: null
)
```

