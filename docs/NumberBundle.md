# ParInfinity::NumberBundle

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **key** | **String** |  | [optional] |
| **name** | **String** |  | [optional] |
| **category_id** | **String** |  | [optional] |
| **included_minutes** | **Integer** |  | [optional] |
| **monthly_mrc** | **Float** |  | [optional] |
| **overage_per_minute** | **Float** | Price per extra minute after the included minutes, for callers in the number&#39;s own country. | [optional] |
| **caller_country_rates** | [**Array&lt;CallerCountryRate&gt;**](CallerCountryRate.md) | Rates per extra minute, after the included minutes, for callers from other countries than the number&#39;s own, lowest rate first. Callers in the number&#39;s own country pay overage_per_minute, and so do callers from a country that is not listed when no entry holds \&quot;other\&quot;. Fixed when the number was ordered; left out for numbers ordered before these rates were published. | [optional] |
| **commitment_months** | **Integer** |  | [optional] |
| **commitment_start** | **String** |  | [optional] |
| **commitment_end** | **String** |  | [optional] |

## Example

```ruby
require 'parinfinity'

instance = ParInfinity::NumberBundle.new(
  key: starter_line,
  name: Starter Line,
  category_id: fc817204-79ee-4af1-b69c-1eccd8ec3935__starter_line,
  included_minutes: 198,
  monthly_mrc: 13.49,
  overage_per_minute: 0.04,
  caller_country_rates: null,
  commitment_months: 1,
  commitment_start: 01-01-2027,
  commitment_end: 31-01-2027
)
```

