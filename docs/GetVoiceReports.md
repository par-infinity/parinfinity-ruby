# ParInfinity::GetVoiceReports

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **data** | [**Array&lt;VoiceCallRecord&gt;**](VoiceCallRecord.md) | Voice CDRs. Optional fields vary between current and legacy report backends. |  |
| **total_count** | **Integer** |  |  |
| **page_size** | **Integer** |  |  |
| **page_number** | **Integer** |  |  |
| **paging** | [**Paging**](Paging.md) |  | [optional] |

## Example

```ruby
require 'parinfinity'

instance = ParInfinity::GetVoiceReports.new(
  data: null,
  total_count: 40,
  page_size: 10,
  page_number: 1,
  paging: null
)
```

