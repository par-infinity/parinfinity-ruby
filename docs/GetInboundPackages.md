# ParInfinity::GetInboundPackages

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **data** | [**Array&lt;NumberPackage&gt;**](NumberPackage.md) |  |  |
| **total_count** | **Integer** |  |  |
| **paging** | [**Paging**](Paging.md) |  | [optional] |

## Example

```ruby
require 'parinfinity'

instance = ParInfinity::GetInboundPackages.new(
  data: null,
  total_count: 35000,
  paging: null
)
```

