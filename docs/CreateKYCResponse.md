# ParInfinity::CreateKYCResponse

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **message** | **String** |  |  |
| **id** | **String** |  |  |
| **status** | **String** |  |  |

## Example

```ruby
require 'parinfinity'

instance = ParInfinity::CreateKYCResponse.new(
  message: KYC Created,
  id: 8e49c31a-a55c-5bb7-9ea3-eb0e2e26d3ba,
  status: Pending
)
```

