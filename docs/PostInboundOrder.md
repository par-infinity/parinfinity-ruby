# ParInfinity::PostInboundOrder

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **order_id** | **String** |  |  |
| **status** | **String** |  |  |
| **total_amount** | **Float** |  |  |

## Example

```ruby
require 'parinfinity'

instance = ParInfinity::PostInboundOrder.new(
  order_id: abcni423da,
  status: Pending,
  total_amount: 100.23
)
```

