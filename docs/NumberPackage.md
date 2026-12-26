# ParInfinity::NumberPackage

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** |  | [optional] |
| **package_name** | **String** |  | [optional] |
| **destination_id** | **String** |  | [optional] |
| **currency** | **String** |  | [optional] |
| **categories** | [**Array&lt;NumberPackageCategory&gt;**](NumberPackageCategory.md) |  | [optional] |

## Example

```ruby
require 'parinfinity'

instance = ParInfinity::NumberPackage.new(
  id: 892069bd-b7fb-46ad-b2c3-7a9ee7bd4a0c,
  package_name: Germany Aachen,
  destination_id: b48a8a9d-0c76-46f1-9348-c988953e51d8,
  currency: USD,
  categories: null
)
```

