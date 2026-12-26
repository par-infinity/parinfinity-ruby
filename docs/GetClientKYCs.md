# ParInfinity::GetClientKYCs

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **data** | [**Array&lt;ClientKYC&gt;**](ClientKYC.md) |  |  |
| **total_count** | **Integer** |  |  |
| **paging** | [**Paging**](Paging.md) |  | [optional] |

## Example

```ruby
require 'parinfinity'

instance = ParInfinity::GetClientKYCs.new(
  data: null,
  total_count: 40,
  paging: null
)
```

