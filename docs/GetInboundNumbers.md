# ParInfinity::GetInboundNumbers

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **data** | [**Array&lt;ClientNumber&gt;**](ClientNumber.md) |  |  |
| **total_count** | **Integer** |  |  |
| **paging** | [**Paging**](Paging.md) |  | [optional] |

## Example

```ruby
require 'parinfinity'

instance = ParInfinity::GetInboundNumbers.new(
  data: null,
  total_count: 40,
  paging: null
)
```

