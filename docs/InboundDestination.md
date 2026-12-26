# ParInfinity::InboundDestination

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** |  | [optional] |
| **country_id** | **String** |  | [optional] |
| **name** | **String** |  | [optional] |
| **destination_type** | **String** |  | [optional] |

## Example

```ruby
require 'parinfinity'

instance = ParInfinity::InboundDestination.new(
  id: b48a8a9d-0c76-46f1-9348-c988953e51d8,
  country_id: 98c0e625-a96a-495e-a4eb-da26d5e75a2c,
  name: Aachen,
  destination_type: Fixed
)
```

