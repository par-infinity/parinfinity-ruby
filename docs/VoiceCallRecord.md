# ParInfinity::VoiceCallRecord

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **detected_callerid** | **String** | Caller number. Present on normalized current and legacy records. | [optional] |
| **caller** | **String** | Caller number on records that have not been normalized. | [optional] |
| **in_callee** | **String** | Called number. Present on normalized current and legacy records. | [optional] |
| **callee** | **String** | Called number on records that have not been normalized. | [optional] |
| **src_ip** | **String** | IP address on your side of the call. Empty when not known. | [optional] |
| **client_ip** | **String** | Same as &#x60;src_ip&#x60; (legacy voice accounts only). | [optional] |
| **codec** | **String** |  | [optional] |
| **client** | **String** |  | [optional] |
| **client_account** | **String** |  | [optional] |
| **country_code** | **String** |  | [optional] |
| **area_code** | **String** |  | [optional] |
| **areacode** | **String** | Legacy form of &#x60;area_code&#x60;. | [optional] |
| **country** | **String** |  | [optional] |
| **start_time** | **Time** |  | [optional] |
| **answer_time** | **Time** |  | [optional] |
| **end_time** | **Time** |  | [optional] |
| **call_duration** | **Float** |  | [optional] |
| **client_charged_duration** | **Float** |  | [optional] |
| **client_charges** | **Float** |  | [optional] |
| **extension** | **String** |  | [optional] |
| **fail_reason** | [**VoiceCallRecordFailReason**](VoiceCallRecordFailReason.md) |  | [optional] |
| **termination_reason** | [**VoiceCallRecordTerminationReason**](VoiceCallRecordTerminationReason.md) |  | [optional] |
| **hangup_side** | **String** |  | [optional] |
| **direction** | **String** |  | [optional] |
| **call_direction** | **String** |  | [optional] |
| **callee_type** | [**VoiceCallRecordCalleeType**](VoiceCallRecordCalleeType.md) |  | [optional] |
| **call_id** | **String** | Switch call ID (current voice accounts). Use it with &#x60;GET /call/recording/{call_id}/&#x60; to download the call&#39;s recording.  | [optional] |
| **recording** | **Boolean** | &#x60;true&#x60; if the call was recorded (an answered call on your PBX). Download it with &#x60;GET /call/recording/{call_id}/&#x60;; right after the call it may answer \&quot;Recording not ready yet\&quot; for a few seconds. Always &#x60;false&#x60; for legacy voice accounts.  | [optional] |

## Example

```ruby
require 'parinfinity'

instance = ParInfinity::VoiceCallRecord.new(
  detected_callerid: 441111111111,
  caller: 441111111111,
  in_callee: 442222222222,
  callee: 442222222222,
  src_ip: 192.0.2.10,
  client_ip: 192.0.2.10,
  codec: PCMA,
  client: client-account,
  client_account: client-account,
  country_code: 44,
  area_code: 44,
  areacode: 44,
  country: United Kingdom(44),
  start_time: null,
  answer_time: null,
  end_time: null,
  call_duration: 60,
  client_charged_duration: 60,
  client_charges: 0.123456,
  extension: 1001,
  fail_reason: null,
  termination_reason: null,
  hangup_side: Caller,
  direction: null,
  call_direction: OUT,
  callee_type: null,
  call_id: null,
  recording: null
)
```

