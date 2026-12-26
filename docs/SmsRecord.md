# ParInfinity::SmsRecord

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **country_code** | **String** |  |  |
| **country** | **String** |  |  |
| **destination** | **String** |  |  |
| **message_count** | **String** |  |  |
| **message** | **String** |  |  |
| **status** | **String** |  |  |
| **direction** | **String** |  |  |
| **source** | **String** |  |  |
| **timestamp** | **String** |  |  |

## Example

```ruby
require 'parinfinity'

instance = ParInfinity::SmsRecord.new(
  country_code: 1,
  country: United States,
  destination: 15553209182,
  message_count: 1,
  message: This is a test message,
  status: Delivered,
  direction: null,
  source: Test,
  timestamp: 2025-12-08T15:04:27.311
)
```

