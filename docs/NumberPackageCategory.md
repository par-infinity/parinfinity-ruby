# ParInfinity::NumberPackageCategory

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **category_id** | **String** | ID to order with. A category ID (a UUID), or for a bundle \&quot;&lt;category id&gt;__&lt;plan&gt;\&quot;, for example fc817204-79ee-4af1-b69c-1eccd8ec3935__starter_line. |  |
| **nrc** | **Float** |  |  |
| **mrc** | **Float** |  |  |
| **landline_voice_fee** | **Float** |  |  |
| **mobile_voice_fee** | **Float** |  |  |
| **initial_pulse** | **Integer** |  |  |
| **incremental_pulse** | **Integer** |  |  |
| **sms_fee** | **Float** | Only when &#x60;sms_out&#x60; is true. | [optional] |
| **default_channels** | **Integer** |  |  |
| **voice_in** | **Boolean** |  |  |
| **voice_out** | **Boolean** |  |  |
| **sms_in** | **Boolean** |  |  |
| **sms_out** | **Boolean** |  |  |
| **fax** | **Boolean** |  |  |
| **emergency** | **Boolean** |  |  |
| **pstn** | **Boolean** |  |  |
| **document_type** | **String** |  |  |
| **documents** | **Array&lt;String&gt;** |  |  |
| **delivery_time** | **Integer** |  |  |
| **contract_period** | **Integer** |  |  |
| **bundle** | **String** | Name of the bundle. This field and the ones below are sent only for bundles, whose category_id is \&quot;&lt;category id&gt;__&lt;plan&gt;\&quot;. | [optional] |
| **included_minutes** | **Integer** | Inbound minutes included per month. | [optional] |
| **overage_per_minute** | **Float** | Price per extra minute after the included minutes, for callers in the number&#39;s own country. | [optional] |
| **caller_country_rates** | [**Array&lt;CallerCountryRate&gt;**](CallerCountryRate.md) | Rates per extra minute, after the included minutes, for callers from other countries than the number&#39;s own, lowest rate first. Callers in the number&#39;s own country pay overage_per_minute, and so do callers from a country that is not listed when no entry holds \&quot;other\&quot;. An empty list means that every caller pays overage_per_minute. | [optional] |
| **after_minutes** | **String** | What happens when the included minutes are used up. \&quot;connect\&quot; &#x3D; calls go on at the extra-minute rate; \&quot;block\&quot; &#x3D; new calls are rejected until the renewal. | [optional] |
| **minimum_term_months** | **Integer** | Minimum term in full months, paid in advance. | [optional] |
| **billing** | **String** | Bundles are billed by calendar month. | [optional] |
| **renewal_day** | **Integer** | Day of the month on which the bundle and its minutes renew. | [optional] |
| **first_invoice** | **String** | What the first invoice covers. Charges count from the day the number is assigned; a difference to the day of the order is corrected on the balance. | [optional] |
| **included_channels** | **Integer** |  | [optional] |
| **max_channels** | **Integer** |  | [optional] |
| **upgradeable** | **Boolean** | Whether extra channels can be added. | [optional] |
| **extra_channel_nrc** | **Float** | One-time price per extra channel; null when channels cannot be added. | [optional] |
| **extra_channel_mrc** | **Float** | Monthly price per extra channel; null when channels cannot be added. | [optional] |
| **included_features** | **Array&lt;String&gt;** |  | [optional] |

## Example

```ruby
require 'parinfinity'

instance = ParInfinity::NumberPackageCategory.new(
  category_id: fc817204-79ee-4af1-b69c-1eccd8ec3935,
  nrc: 20.12,
  mrc: 20.12,
  landline_voice_fee: 0.05,
  mobile_voice_fee: 0.05,
  initial_pulse: 60,
  incremental_pulse: 60,
  sms_fee: 0.05,
  default_channels: 10,
  voice_in: true,
  voice_out: true,
  sms_in: false,
  sms_out: false,
  fax: true,
  emergency: false,
  pstn: false,
  document_type: local,
  documents: null,
  delivery_time: 5,
  contract_period: 0,
  bundle: Starter Line,
  included_minutes: 198,
  overage_per_minute: 0.04,
  caller_country_rates: null,
  after_minutes: null,
  minimum_term_months: 1,
  billing: calendar,
  renewal_day: 1,
  first_invoice: Setup + the rest of this month pro rata (monthly charge and minutes) + 1 full month; counted from the day the number is assigned; renews on the 1st of each month,
  included_channels: 1,
  max_channels: 5,
  upgradeable: true,
  extra_channel_nrc: 5,
  extra_channel_mrc: 10,
  included_features: [&quot;Voicemail&quot;,&quot;Extensions and ring groups&quot;]
)
```

