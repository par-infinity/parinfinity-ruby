# ParInfinity::InboundTrunk

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **trunk_id** | **String** |  | [optional] |
| **label** | **String** |  | [optional] |
| **destinations** | [**Array&lt;InboundTrunkDestination&gt;**](InboundTrunkDestination.md) |  | [optional] |
| **transport** | **String** |  | [optional] |
| **strip** | **Integer** | Leading digits removed from the called number (0-10). | [optional] |
| **prefix** | **String** | Digits added before the called number (up to 10 of 0-9 + | [optional] |
| **suffix** | **String** | Digits added after the called number. | [optional] |
| **rewrite_applied** | **Boolean** | false while the transport / strip / prefix / suffix are saved but not yet applied by our switch (calls then go over UDP with the number unchanged). | [optional] |
| **numbers** | **Integer** | Numbers forwarding to this trunk. | [optional] |
| **created_at** | **Time** |  | [optional] |
| **updated_at** | **Time** |  | [optional] |

## Example

```ruby
require 'parinfinity'

instance = ParInfinity::InboundTrunk.new(
  trunk_id: 0b7f2c3e-6a41-4c2d-9d55-2f1e8a7b9c10,
  label: Main PBX,
  destinations: null,
  transport: null,
  strip: 0,
  prefix: 0,
  suffix: ,
  rewrite_applied: null,
  numbers: 2,
  created_at: null,
  updated_at: null
)
```

