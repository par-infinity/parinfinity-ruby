# ParInfinity::SmsSendBatch

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **from** | **String** | Approved sender ID or number. Leave it out to use the sender ID saved in the portal for the country of each number. | [optional] |
| **sender_by_country** | **Boolean** | Optional. true: use the sender ID saved in the portal for the country of each number, and &#x60;from&#x60; for the other countries. | [optional] |
| **phone_numbers** | **Array&lt;String&gt;** |  |  |
| **message** | **String** |  |  |
| **bind_name** | **String** |  |  |
| **campaign_name** | **String** |  |  |
| **pe_id** | **String** | Optional. Send pe_id and template_id together. | [optional] |
| **template_id** | **String** | Optional. Send pe_id and template_id together. | [optional] |

## Example

```ruby
require 'parinfinity'

instance = ParInfinity::SmsSendBatch.new(
  from: 12345,
  sender_by_country: false,
  phone_numbers: [&quot;15551231241&quot;,&quot;155512846124&quot;,&quot;15551246192&quot;],
  message: This is a test message,
  bind_name: bind1,
  campaign_name: Test Campaign,
  pe_id: 54342445353452,
  template_id: 2372168395432
)
```

