# ParInfinity::ClientNumber

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **bundle** | [**NumberBundle**](NumberBundle.md) |  | [optional] |
| **channels** | **Float** |  | [optional] |
| **contract_period** | **Float** |  | [optional] |
| **destination_id** | **String** |  | [optional] |
| **emergency** | **Boolean** |  | [optional] |
| **fax** | **Boolean** |  | [optional] |
| **id** | **String** |  | [optional] |
| **number** | **String** |  | [optional] |
| **order_id** | **String** |  | [optional] |
| **package** | [**NumberPrice**](NumberPrice.md) |  | [optional] |
| **pstn** | **Boolean** |  | [optional] |
| **purchased_on** | **String** |  | [optional] |
| **renewal_on** | **String** |  | [optional] |
| **sms_in** | **Boolean** |  | [optional] |
| **sms_out** | **Boolean** |  | [optional] |
| **status** | **String** |  | [optional] |
| **voice_forward_destination** | **String** |  | [optional] |
| **voice_forward_type** | **String** |  | [optional] |
| **voice_in** | **Boolean** |  | [optional] |
| **voice_out** | **Boolean** |  | [optional] |

## Example

```ruby
require 'parinfinity'

instance = ParInfinity::ClientNumber.new(
  bundle: null,
  channels: 1,
  contract_period: 30,
  destination_id: 81c309cb-790d-4db1-a3ac-26175ecfeaab,
  emergency: true,
  fax: true,
  id: 0d5e4eef-7a96-4da6-9a42-22df2758d912,
  number: 155529812421,
  order_id: ad324nidas3,
  package: null,
  pstn: true,
  purchased_on: 01-01-2024 12:18:16,
  renewal_on: 01-02-2024 12:18:16,
  sms_in: true,
  sms_out: true,
  status: null,
  voice_forward_destination: x.x.x.x,
  voice_forward_type: null,
  voice_in: true,
  voice_out: true
)
```

