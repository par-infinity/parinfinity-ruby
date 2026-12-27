# ParInfinity::AIModel

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | The value for &#x60;model&#x60;. |  |
| **object** | **String** |  |  |
| **created** | **Integer** |  |  |
| **owned_by** | **String** |  |  |
| **name** | **String** | Name of the model. | [optional] |
| **endpoints** | **Array&lt;String&gt;** | Where the model can be used. | [optional] |

## Example

```ruby
require 'parinfinity'

instance = ParInfinity::AIModel.new(
  id: your-model,
  object: model,
  created: null,
  owned_by: null,
  name: null,
  endpoints: null
)
```

