# ParInfinity::OpenAIUsage

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **prompt_tokens** | **Integer** |  | [optional] |
| **completion_tokens** | **Integer** |  | [optional] |
| **total_tokens** | **Integer** |  | [optional] |
| **prompt_tokens_details** | [**OpenAIUsagePromptTokensDetails**](OpenAIUsagePromptTokensDetails.md) |  | [optional] |
| **completion_tokens_details** | [**OpenAIUsageCompletionTokensDetails**](OpenAIUsageCompletionTokensDetails.md) |  | [optional] |

## Example

```ruby
require 'parinfinity'

instance = ParInfinity::OpenAIUsage.new(
  prompt_tokens: null,
  completion_tokens: null,
  total_tokens: null,
  prompt_tokens_details: null,
  completion_tokens_details: null
)
```

