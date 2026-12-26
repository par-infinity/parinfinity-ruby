# ParInfinity::UpdateInboundTrunkRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **label** | **String** | 2 to 40 letters, numbers, spaces, _ . or -; unique in your account. | [optional] |
| **destinations** | **Array&lt;String&gt;** | 1 to 5 IPv4 addresses, each as \&quot;ip\&quot; or \&quot;ip:port\&quot; (5060 when no port is given). Calls are shared equally. Also accepted: one comma separated text, or objects with &#x60;ip&#x60; and &#x60;port&#x60;. | [optional] |
| **transport** | **String** |  | [optional] |
| **strip** | **Integer** |  | [optional] |
| **prefix** | **String** |  | [optional] |
| **suffix** | **String** |  | [optional] |

## Example

```ruby
require 'parinfinity'

instance = ParInfinity::UpdateInboundTrunkRequest.new(
  label: Main PBX,
  destinations: [&quot;203.0.113.10:5060&quot;,&quot;198.51.100.7&quot;],
  transport: null,
  strip: null,
  prefix: null,
  suffix: null
)
```

