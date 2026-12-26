# ParInfinity::OrderedPack

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **country** | **String** |  |  |
| **destination** | **String** |  |  |
| **type** | **String** |  |  |
| **currency** | **String** |  |  |
| **nrc** | **Float** |  |  |
| **mrc** | **Float** |  |  |
| **voice_in** | **Boolean** |  |  |
| **voice_out** | **Boolean** |  |  |
| **sms_in** | **Boolean** |  |  |
| **sms_out** | **Boolean** |  |  |

## Example

```ruby
require 'parinfinity'

instance = ParInfinity::OrderedPack.new(
  country: Australia,
  destination: Adelaide,
  type: Fixed,
  currency: USD,
  nrc: 20.8,
  mrc: 30.3,
  voice_in: true,
  voice_out: true,
  sms_in: false,
  sms_out: false
)
```

