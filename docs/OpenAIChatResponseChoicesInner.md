# ParInfinity::OpenAIChatResponseChoicesInner

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **index** | **Integer** |  | [optional] |
| **finish_reason** | **String** |  | [optional] |
| **message** | [**ChatMessage**](ChatMessage.md) |  | [optional] |

## Example

```ruby
require 'parinfinity'

instance = ParInfinity::OpenAIChatResponseChoicesInner.new(
  index: null,
  finish_reason: stop,
  message: null
)
```

