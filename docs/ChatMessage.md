# ParInfinity::ChatMessage

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **role** | **String** |  |  |
| **content** | **Object** | Text, or a list of parts (text and, for some models, images). May be null only for an &#x60;assistant&#x60; message with &#x60;tool_calls&#x60;. | [optional] |
| **tool_calls** | **Array&lt;Hash&lt;String, Object&gt;&gt;** |  | [optional] |
| **tool_call_id** | **String** | Required for the role &#x60;tool&#x60;. | [optional] |

## Example

```ruby
require 'parinfinity'

instance = ParInfinity::ChatMessage.new(
  role: null,
  content: null,
  tool_calls: null,
  tool_call_id: null
)
```

