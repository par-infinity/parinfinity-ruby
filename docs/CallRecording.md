# ParInfinity::CallRecording

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **call_id** | **String** |  | [optional] |
| **originate_call_id** | **String** |  | [optional] |
| **switch_call_id** | **String** |  | [optional] |
| **start_time** | **Time** |  | [optional] |
| **end_time** | **Time** |  | [optional] |
| **duration** | **Float** |  | [optional] |
| **caller** | **String** |  | [optional] |
| **callee** | **String** |  | [optional] |
| **extension** | **String** |  | [optional] |
| **direction** | **String** |  | [optional] |
| **recording_path** | **String** |  | [optional] |

## Example

```ruby
require 'parinfinity'

instance = ParInfinity::CallRecording.new(
  call_id: null,
  originate_call_id: null,
  switch_call_id: null,
  start_time: null,
  end_time: null,
  duration: 42,
  caller: null,
  callee: null,
  extension: null,
  direction: null,
  recording_path: /api/v1/call/recording/7c1e.../?date&#x3D;06-12-2026
)
```

