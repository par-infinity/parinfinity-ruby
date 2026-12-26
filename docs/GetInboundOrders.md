# ParInfinity::GetInboundOrders

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **data** | [**Array&lt;NumberOrder&gt;**](NumberOrder.md) |  |  |
| **total_count** | **Integer** |  |  |
| **paging** | [**Paging**](Paging.md) |  | [optional] |

## Example

```ruby
require 'parinfinity'

instance = ParInfinity::GetInboundOrders.new(
  data: null,
  total_count: 40,
  paging: null
)
```

