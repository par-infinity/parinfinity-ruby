# ParInfinity::ListCallRecordingsResponse

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **date** | **String** |  | [optional] |
| **total_count** | **Integer** |  | [optional] |
| **data** | [**Array&lt;CallRecording&gt;**](CallRecording.md) |  | [optional] |
| **paging** | [**Paging**](Paging.md) |  | [optional] |

## Example

```ruby
require 'parinfinity'

instance = ParInfinity::ListCallRecordingsResponse.new(
  date: 06-12-2026,
  total_count: 1,
  data: null,
  paging: null
)
```

