# ParInfinity::SendRcsMessageRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **from** | **String** | The ID of your RCS agent, with or without &#x60;@rbm.goog&#x60; |  |
| **to** | **String** | Number in international format |  |
| **message_type** | **String** |  |  |
| **traffic_type** | **String** | Required, except for a template (then it replaces the template&#39;s own) | [optional] |
| **ttl** | **Integer** | Seconds after which an undelivered message is taken back (6 seconds to 15 days). Without it Google keeps trying. | [optional] |
| **message** | **String** |  | [optional] |
| **media_id** | **String** |  | [optional] |
| **link** | **String** | Public link of the file | [optional] |
| **thumbnail** | **String** | Public link of a small preview image (up to 100 kB) | [optional] |
| **card** | [**RcsCard**](RcsCard.md) |  | [optional] |
| **cards** | [**Array&lt;RcsCard&gt;**](RcsCard.md) |  | [optional] |
| **card_width** | **String** | Only for &#x60;carousel&#x60; | [optional][default to &#39;medium&#39;] |
| **fit** | **Boolean** | For &#x60;card&#x60; (vertical) and &#x60;carousel&#x60;. &#x60;true&#x60; shows the whole image or video instead of cropping it. | [optional][default to false] |
| **template_id** | **String** |  | [optional] |
| **variables** | **Array&lt;String&gt;** | The values for &#x60;{{1}}&#x60;, &#x60;{{2}}&#x60; and so on, in this order | [optional] |
| **suggestions** | [**Array&lt;RcsSuggestion&gt;**](RcsSuggestion.md) |  | [optional] |

## Example

```ruby
require 'parinfinity'

instance = ParInfinity::SendRcsMessageRequest.new(
  from: my-agent,
  to: 12025550123,
  message_type: null,
  traffic_type: null,
  ttl: null,
  message: null,
  media_id: null,
  link: null,
  thumbnail: null,
  card: null,
  cards: null,
  card_width: null,
  fit: null,
  template_id: null,
  variables: null,
  suggestions: null
)
```

