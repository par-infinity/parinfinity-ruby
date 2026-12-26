# ParInfinity::AIErrorResponseError

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **code** | [**AIErrorResponseErrorCode**](AIErrorResponseErrorCode.md) |  |  |
| **message** | **String** |  |  |
| **reason** | **String** | Only for errors of the API key, allowed IPs and rate limit. | [optional] |

## Example

```ruby
require 'parinfinity'

instance = ParInfinity::AIErrorResponseError.new(
  code: null,
  message: Model is not allowed for this customer,
  reason: null
)
```

