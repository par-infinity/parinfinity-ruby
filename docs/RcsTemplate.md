# ParInfinity::RcsTemplate

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **template_id** | **String** |  | [optional] |
| **name** | **String** |  | [optional] |
| **traffic_type** | **String** |  | [optional] |
| **variables** | **Integer** | How many variables it needs | [optional] |
| **message** | **Object** | The message, with the fields of **Send an RCS message** | [optional] |

## Example

```ruby
require 'parinfinity'

instance = ParInfinity::RcsTemplate.new(
  template_id: null,
  name: null,
  traffic_type: null,
  variables: null,
  message: null
)
```

