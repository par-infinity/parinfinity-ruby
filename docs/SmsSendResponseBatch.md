# ParInfinity::SmsSendResponseBatch

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **status** | **String** |  | [optional] |
| **message** | **String** |  | [optional] |
| **batch_id** | **String** | Identifies this batch in its delivery reports (sms_status events) | [optional] |

## Example

```ruby
require 'parinfinity'

instance = ParInfinity::SmsSendResponseBatch.new(
  status: ok,
  message: Messages Sent,
  batch_id: 3f2b9c0d8e7a4b6c9d1e2f3a4b5c6d7e
)
```

