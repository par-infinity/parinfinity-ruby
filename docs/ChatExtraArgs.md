# ParInfinity::ChatExtraArgs

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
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

instance = ParInfinity::ChatExtraArgs.new(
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

