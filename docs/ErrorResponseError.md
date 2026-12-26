# ParInfinity::ErrorResponseError

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **code** | **Integer** | The HTTP status code. |  |
| **message** | **String** | The name of the HTTP status. |  |
| **reason** | **String** | What was wrong. |  |

## Example

```ruby
require 'parinfinity'

instance = ParInfinity::ErrorResponseError.new(
  code: 422,
  message: Unprocessable Entity,
  reason: Could not process your request
)
```

