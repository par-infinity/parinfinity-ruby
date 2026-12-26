# ParInfinity::WhatsappInteractiveDetails

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **interactive_id** | **String** |  | [optional] |
| **interactive_name** | **String** |  | [optional] |
| **interactive_type** | **String** |  | [optional] |
| **interactive** | **Array&lt;Hash&lt;String, Object&gt;&gt;** | The header, body, footer and action the message has, in the format of the WhatsApp Business API. | [optional] |

## Example

```ruby
require 'parinfinity'

instance = ParInfinity::WhatsappInteractiveDetails.new(
  interactive_id: null,
  interactive_name: Main menu,
  interactive_type: button,
  interactive: null
)
```

