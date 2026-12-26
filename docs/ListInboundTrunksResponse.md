# ParInfinity::ListInboundTrunksResponse

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **total_count** | **Integer** |  | [optional] |
| **data** | [**Array&lt;InboundTrunk&gt;**](InboundTrunk.md) |  | [optional] |

## Example

```ruby
require 'parinfinity'

instance = ParInfinity::ListInboundTrunksResponse.new(
  total_count: 1,
  data: null
)
```

