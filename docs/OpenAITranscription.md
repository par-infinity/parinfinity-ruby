# ParInfinity::OpenAITranscription

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **text** | **String** |  |  |
| **task** | **String** | This and the next fields only with &#x60;verbose_json&#x60;. | [optional] |
| **language** | **String** |  | [optional] |
| **duration** | **Float** |  | [optional] |
| **segments** | **Array&lt;Hash&lt;String, Object&gt;&gt;** |  | [optional] |
| **words** | **Array&lt;Hash&lt;String, Object&gt;&gt;** |  | [optional] |

## Example

```ruby
require 'parinfinity'

instance = ParInfinity::OpenAITranscription.new(
  text: Hello, I am calling about my order.,
  task: null,
  language: null,
  duration: null,
  segments: null,
  words: null
)
```

