# ParInfinity::RcsCard

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **title** | **String** |  | [optional] |
| **description** | **String** |  | [optional] |
| **media_id** | **String** | A file of your Media Center (instead of &#x60;link&#x60;) | [optional] |
| **link** | **String** | Public link of an image, GIF, video or PDF | [optional] |
| **thumbnail** | **String** |  | [optional] |
| **alt_text** | **String** | Describes the image or video for screen readers | [optional] |
| **height** | **String** |  | [optional][default to &#39;medium&#39;] |
| **orientation** | **String** | Only for &#x60;card&#x60; | [optional][default to &#39;vertical&#39;] |
| **image_side** | **String** | Only for a horizontal card | [optional][default to &#39;left&#39;] |
| **suggestions** | [**Array&lt;RcsSuggestion&gt;**](RcsSuggestion.md) |  | [optional] |

## Example

```ruby
require 'parinfinity'

instance = ParInfinity::RcsCard.new(
  title: null,
  description: null,
  media_id: null,
  link: null,
  thumbnail: null,
  alt_text: null,
  height: null,
  orientation: null,
  image_side: null,
  suggestions: null
)
```

