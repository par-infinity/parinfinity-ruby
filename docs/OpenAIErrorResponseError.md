# ParInfinity::OpenAIErrorResponseError

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **message** | **String** |  |  |
| **type** | **String** |  |  |
| **param** | **String** |  | [optional] |
| **code** | **String** |  | [optional] |

## Example

```ruby
require 'parinfinity'

instance = ParInfinity::OpenAIErrorResponseError.new(
  message: This model does not exist or is not enabled for your account,
  type: not_found_error,
  param: null,
  code: model_not_found
)
```

