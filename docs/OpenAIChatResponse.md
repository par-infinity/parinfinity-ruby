# ParInfinity::OpenAIChatResponse

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | Also the &#x60;request_id&#x60; for **Get an AI request**, which has the charge. |  |
| **object** | **String** |  |  |
| **created** | **Integer** |  |  |
| **model** | **String** |  |  |
| **choices** | [**Array&lt;OpenAIChatResponseChoicesInner&gt;**](OpenAIChatResponseChoicesInner.md) |  |  |
| **usage** | [**OpenAIUsage**](OpenAIUsage.md) |  | [optional] |

## Example

```ruby
require 'parinfinity'

instance = ParInfinity::OpenAIChatResponse.new(
  id: null,
  object: chat.completion,
  created: 1798000000,
  model: your-model,
  choices: null,
  usage: null
)
```

