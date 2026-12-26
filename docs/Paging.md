# ParInfinity::Paging

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **first** | **String** |  | [optional] |
| **last** | **String** |  | [optional] |
| **_next** | **String** |  | [optional] |
| **prev** | **String** |  | [optional] |

## Example

```ruby
require 'parinfinity'

instance = ParInfinity::Paging.new(
  first: https://api.par-infinity.com/api/v1/.../?page_number&#x3D;1&amp;page_size&#x3D;10,
  last: https://api.par-infinity.com/api/v1/.../?page_number&#x3D;12&amp;page_size&#x3D;10,
  _next: https://api.par-infinity.com/api/v1/.../?page_number&#x3D;5&amp;page_size&#x3D;10,
  prev: https://api.par-infinity.com/api/v1/.../?page_number&#x3D;3&amp;page_size&#x3D;10
)
```

