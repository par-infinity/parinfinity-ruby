# ParInfinity::CreateNumberOrderRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **package_id** | **String** |  |  |
| **category_id** | **String** | The &#x60;category_id&#x60; of the package from &#x60;GET /inbound/packages/&#x60;, for a bundle \&quot;&lt;category id&gt;__&lt;plan&gt;\&quot;. |  |
| **quantity** | **Float** |  | [optional] |
| **channels** | **Float** | Channels per number, at most the included plus the extra channels of the package (&#x60;max_channels&#x60; of a bundle). Leave it out or send &#x60;0&#x60; for the included channels; fewer than included also gives the included channels. More answers &#x60;403&#x60; with the allowed maximum.  | [optional] |
| **kyc_id** | **String** |  |  |
| **voice_forward_type** | **String** | &#x60;inbound_trunk&#x60;: voice_forward_destination is the trunk_id of one of your inbound trunks (&#x60;ip&#x60; also accepts a trunk_id, or an IPv4 address). | [optional] |
| **voice_forward_destination** | **String** |  | [optional] |

## Example

```ruby
require 'parinfinity'

instance = ParInfinity::CreateNumberOrderRequest.new(
  package_id: 12345dabuasdni23ndas,
  category_id: fc817204-79ee-4af1-b69c-1eccd8ec3935,
  quantity: 1,
  channels: 1,
  kyc_id: 2nbiu298das34,
  voice_forward_type: null,
  voice_forward_destination: 1234
)
```

