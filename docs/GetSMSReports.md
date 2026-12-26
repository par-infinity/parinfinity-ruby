# ParInfinity::GetSMSReports

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **data** | [**Array&lt;SmsRecord&gt;**](SmsRecord.md) |  |  |
| **total_count** | **Integer** |  |  |
| **paging** | [**Paging**](Paging.md) |  | [optional] |

## Example

```ruby
require 'parinfinity'

instance = ParInfinity::GetSMSReports.new(
  data: null,
  total_count: 40,
  paging: null
)
```

