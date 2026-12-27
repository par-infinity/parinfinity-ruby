# ParInfinity::RcsSuggestion

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **type** | **String** | - &#x60;reply&#x60;: sends its text back to you - &#x60;url&#x60;: needs &#x60;url&#x60; - &#x60;dial&#x60;: needs &#x60;phone_number&#x60; - &#x60;location&#x60;: needs &#x60;latitude&#x60; and &#x60;longitude&#x60;, or &#x60;query&#x60; - &#x60;share_location&#x60;: asks the user for a location - &#x60;calendar&#x60;: needs &#x60;title&#x60;, &#x60;start_time&#x60; and &#x60;end_time&#x60; - &#x60;copy&#x60;: needs &#x60;copy_text&#x60;  |  |
| **text** | **String** |  |  |
| **reply_id** | **String** | Your own value, sent back in &#x60;rcs_received&#x60; when the user taps it. Without it, &#x60;text&#x60; is sent back. | [optional] |
| **persistent** | **Boolean** | Only for &#x60;text&#x60; messages, at most 4. The button stays with the message in Google Messages. | [optional] |
| **url** | **String** |  | [optional] |
| **webview** | **String** | Opens &#x60;url&#x60; inside the messages app, where the phone supports it | [optional] |
| **phone_number** | **String** |  | [optional] |
| **latitude** | **Float** |  | [optional] |
| **longitude** | **Float** |  | [optional] |
| **label** | **String** | Name shown at the location | [optional] |
| **query** | **String** | Text to search on the map, instead of &#x60;latitude&#x60; and &#x60;longitude&#x60; | [optional] |
| **title** | **String** | Calendar event title | [optional] |
| **description** | **String** | Calendar event description, or the description of a webview for screen readers | [optional] |
| **start_time** | **Time** |  | [optional] |
| **end_time** | **Time** |  | [optional] |
| **copy_text** | **String** |  | [optional] |
| **fallback_url** | **String** | Opened when the phone does not support the action | [optional] |

## Example

```ruby
require 'parinfinity'

instance = ParInfinity::RcsSuggestion.new(
  type: null,
  text: Copy code,
  reply_id: null,
  persistent: null,
  url: null,
  webview: null,
  phone_number: null,
  latitude: null,
  longitude: null,
  label: null,
  query: null,
  title: null,
  description: null,
  start_time: null,
  end_time: null,
  copy_text: null,
  fallback_url: null
)
```

