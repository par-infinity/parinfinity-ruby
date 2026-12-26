# ParInfinity::GetInboundDestinations

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **data** | [**Array&lt;InboundDestination&gt;**](InboundDestination.md) |  |  |
| **total_count** | **Integer** |  |  |
| **paging** | [**Paging**](Paging.md) |  | [optional] |

## Example

```ruby
require 'parinfinity'

instance = ParInfinity::GetInboundDestinations.new(
  data: null,
  total_count: 60000,
  paging: null
)
```

