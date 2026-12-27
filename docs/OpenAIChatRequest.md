# ParInfinity::OpenAIChatRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **model** | **String** | A model &#x60;id&#x60; of **List models (OpenAI format)**. |  |
| **messages** | [**Array&lt;ChatMessage&gt;**](ChatMessage.md) |  |  |
| **max_tokens** | **Integer** | Most tokens the answer may have; &#x60;max_completion_tokens&#x60; is the same. The highest value is a limit of your account. | [optional] |
| **max_completion_tokens** | **Integer** |  | [optional] |
| **stream** | **Boolean** | &#x60;true&#x60;: the answer comes in parts, as server-sent events that end with &#x60;data: [DONE]&#x60;. | [optional][default to false] |
| **stream_options** | [**OpenAIChatRequestStreamOptions**](OpenAIChatRequestStreamOptions.md) |  | [optional] |
| **user** | **String** | Accepted, not used. | [optional] |
| **temperature** | **Float** |  | [optional] |
| **top_p** | **Float** |  | [optional] |
| **seed** | **Integer** |  | [optional] |
| **stop** | [**ChatExtraArgsStop**](ChatExtraArgsStop.md) |  | [optional] |
| **tools** | **Array&lt;Hash&lt;String, Object&gt;&gt;** |  | [optional] |
| **tool_choice** | [**ChatExtraArgsToolChoice**](ChatExtraArgsToolChoice.md) |  | [optional] |
| **response_format** | **Hash&lt;String, Object&gt;** |  | [optional] |
| **frequency_penalty** | **Float** |  | [optional] |
| **presence_penalty** | **Float** |  | [optional] |
| **parallel_tool_calls** | **Boolean** |  | [optional] |

## Example

```ruby
require 'parinfinity'

instance = ParInfinity::OpenAIChatRequest.new(
  model: your-model,
  messages: [{&quot;role&quot;:&quot;user&quot;,&quot;content&quot;:&quot;Hello&quot;}],
  max_tokens: null,
  max_completion_tokens: null,
  stream: null,
  stream_options: null,
  user: null,
  temperature: null,
  top_p: null,
  seed: null,
  stop: null,
  tools: null,
  tool_choice: null,
  response_format: null,
  frequency_penalty: null,
  presence_penalty: null,
  parallel_tool_calls: null
)
```

