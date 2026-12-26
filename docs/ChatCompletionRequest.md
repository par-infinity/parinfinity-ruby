# ParInfinity::ChatCompletionRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **model** | **String** | A model enabled for your account. |  |
| **messages** | [**Array&lt;ChatMessage&gt;**](ChatMessage.md) | The conversation so far, oldest first. |  |
| **max_output_tokens** | **Integer** | Most tokens the answer may have. The highest value is a limit of your account. | [optional] |
| **extra_args** | [**ChatExtraArgs**](ChatExtraArgs.md) |  | [optional] |

## Example

```ruby
require 'parinfinity'

instance = ParInfinity::ChatCompletionRequest.new(
  model: your-model,
  messages: [{&quot;role&quot;:&quot;user&quot;,&quot;content&quot;:&quot;Hello&quot;}],
  max_output_tokens: null,
  extra_args: null
)
```

