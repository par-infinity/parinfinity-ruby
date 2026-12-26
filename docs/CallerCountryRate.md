# ParInfinity::CallerCountryRate

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **rate** | **Float** | Price per minute in the currency of the package. |  |
| **caller_countries** | **Array&lt;String&gt;** | ISO codes of the caller&#39;s country; \&quot;other\&quot; means every country that is not listed. |  |

## Example

```ruby
require 'parinfinity'

instance = ParInfinity::CallerCountryRate.new(
  rate: 0.05,
  caller_countries: [&quot;DE&quot;,&quot;FR&quot;]
)
```

