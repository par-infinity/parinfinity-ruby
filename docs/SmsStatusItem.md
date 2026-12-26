# ParInfinity::SmsStatusItem

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **message_id** | **String** |  | [optional] |
| **status** | **String** | &#x60;ESME_ROK&#x60; once the operator accepted the message; after the delivery receipt, the final result: &#x60;DELIVRD&#x60;, &#x60;UNDELIV&#x60;, &#x60;REJECTD&#x60;, &#x60;EXPIRED&#x60;, &#x60;DELETED&#x60; or &#x60;UNKNOWN&#x60; (also in &#x60;delivery_report.status&#x60;). Other &#x60;ESME_…&#x60; values: refused when submitted.  | [optional] |
| **from** | **String** |  | [optional] |
| **to** | **String** |  | [optional] |
| **country** | **String** |  | [optional] |
| **country_code** | **String** |  | [optional] |
| **message_count** | **String** |  | [optional] |
| **direction** | **String** |  | [optional] |
| **sent_at** | **Time** |  | [optional] |
| **delivery_report** | [**SmsStatusItemDeliveryReport**](SmsStatusItemDeliveryReport.md) |  | [optional] |

## Example

```ruby
require 'parinfinity'

instance = ParInfinity::SmsStatusItem.new(
  message_id: null,
  status: DELIVRD,
  from: ACME,
  to: 4917612345678,
  country: null,
  country_code: null,
  message_count: 1,
  direction: OUT,
  sent_at: null,
  delivery_report: null
)
```

