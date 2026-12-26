# ParInfinity::AIRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **request_id** | **String** |  |  |
| **model** | **String** |  |  |
| **state** | **String** |  |  |
| **currency** | **String** |  |  |
| **reserved** | **String** | Amount reserved from your balance, as decimal text. |  |
| **charged** | **String** | Amount charged, as decimal text; null until it is settled. | [optional] |
| **usage** | [**AIUsage**](AIUsage.md) |  | [optional] |
| **result** | **Hash&lt;String, Object&gt;** | The answer of the model: &#x60;choices&#x60; for a chat completion, &#x60;text&#x60; for a transcription, with &#x60;model&#x60; &#x3D; the model you asked for. Null until the request is completed. | [optional] |
| **error** | **String** | A short text when the request failed. | [optional] |

## Example

```ruby
require 'parinfinity'

instance = ParInfinity::AIRequest.new(
  request_id: null,
  model: your-model,
  state: completed,
  currency: USD,
  reserved: 0.0042,
  charged: 0.0009,
  usage: null,
  result: null,
  error: null
)
```

