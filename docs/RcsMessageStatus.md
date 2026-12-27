# ParInfinity::RcsMessageStatus

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** |  | [optional] |
| **from** | **String** |  | [optional] |
| **to** | **String** |  | [optional] |
| **message_type** | **String** |  | [optional] |
| **traffic_type** | **String** |  | [optional] |
| **status** | **String** |  | [optional] |
| **error** | **String** |  | [optional] |
| **error_code** | **String** |  | [optional] |
| **sent_at** | **String** |  | [optional] |
| **delivered_at** | **String** | Empty until it is delivered | [optional] |
| **read_at** | **String** | Empty until it is read | [optional] |

## Example

```ruby
require 'parinfinity'

instance = ParInfinity::RcsMessageStatus.new(
  id: null,
  from: my-agent,
  to: 12025550123,
  message_type: text,
  traffic_type: authentication,
  status: null,
  error: null,
  error_code: null,
  sent_at: 2026-12-27T10:15:02Z,
  delivered_at: null,
  read_at: null
)
```

