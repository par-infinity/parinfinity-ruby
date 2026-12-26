# ParInfinity::KYCDocument

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** |  | [optional] |
| **kyc_type** | **String** | The document type (&#x60;GET /kyc/types/&#x60;). | [optional] |
| **file_type** | **String** |  | [optional] |

## Example

```ruby
require 'parinfinity'

instance = ParInfinity::KYCDocument.new(
  id: null,
  kyc_type: address,
  file_type: null
)
```

