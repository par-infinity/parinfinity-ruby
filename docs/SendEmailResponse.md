# ParInfinity::SendEmailResponse

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **status** | **String** |  | [optional] |
| **message** | **String** |  | [optional] |
| **server_id** | **String** |  | [optional] |

## Example

```ruby
require 'parinfinity'

instance = ParInfinity::SendEmailResponse.new(
  status: ok,
  message: Email Sent,
  server_id: null
)
```

