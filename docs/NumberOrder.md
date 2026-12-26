# ParInfinity::NumberOrder

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** |  | [optional] |
| **date** | **String** |  | [optional] |
| **status** | **String** |  | [optional] |
| **total_amount** | **Float** |  | [optional] |
| **packages** | [**Array&lt;NumberOrderPackage&gt;**](NumberOrderPackage.md) |  | [optional] |

## Example

```ruby
require 'parinfinity'

instance = ParInfinity::NumberOrder.new(
  id: 240508JlVrQqnWiO,
  date: 08-05-2025 06:55:38,
  status: Completed,
  total_amount: 51.1,
  packages: null
)
```

