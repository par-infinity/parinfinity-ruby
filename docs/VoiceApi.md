# ParInfinity::VoiceApi

All URIs are relative to *https://api.par-infinity.com/api/v1*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**call_recordings**](VoiceApi.md#call_recordings) | **GET** /call/recordings/ | List Call Recordings |
| [**get_call_recording**](VoiceApi.md#get_call_recording) | **GET** /call/recording/{call_id}/ | Download a call recording |
| [**make_voice_call**](VoiceApi.md#make_voice_call) | **POST** /voice/call/ | Make a Voice call |


## call_recordings

> <ListCallRecordingsResponse> call_recordings(opts)

List Call Recordings

Your recorded calls of one UTC day, newest first (answered calls whose recording belongs to your account). Download one with `recording_path` (`GET /call/recording/{call_id}/?date=...`). A call that ended in the last few minutes may be listed before its file is ready (the download then answers \"Recording not ready yet\"). 

### Examples

```ruby
require 'time'
require 'parinfinity'
# setup authorization
ParInfinity.configure do |config|
  # Configure API key authorization: ApiKeyAuth
  config.api_key['Authorization'] = 'YOUR API KEY'
  # Uncomment the following line to set a prefix for the API key, e.g. 'Bearer' (defaults to nil)
  # config.api_key_prefix['Authorization'] = 'Bearer'
end

api_instance = ParInfinity::VoiceApi.new
opts = {
  date: '06-12-2026', # String | UTC day, DD-MM-YYYY (default today).
  page_number: 56, # Integer | 
  page_size: 56 # Integer | 
}

begin
  # List Call Recordings
  result = api_instance.call_recordings(opts)
  p result
rescue ParInfinity::ApiError => e
  puts "Error when calling VoiceApi->call_recordings: #{e}"
end
```

#### Using the call_recordings_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ListCallRecordingsResponse>, Integer, Hash)> call_recordings_with_http_info(opts)

```ruby
begin
  # List Call Recordings
  data, status_code, headers = api_instance.call_recordings_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ListCallRecordingsResponse>
rescue ParInfinity::ApiError => e
  puts "Error when calling VoiceApi->call_recordings_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **date** | **String** | UTC day, DD-MM-YYYY (default today). | [optional] |
| **page_number** | **Integer** |  | [optional][default to 1] |
| **page_size** | **Integer** |  | [optional][default to 10] |

### Return type

[**ListCallRecordingsResponse**](ListCallRecordingsResponse.md)

### Authorization

[ApiKeyAuth](../README.md#ApiKeyAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_call_recording

> File get_call_recording(call_id, opts)

Download a call recording

Download the recording of one answered call on your PBX as an audio file, sent as an attachment. Recordings are MP3 (`audio/mpeg`) today, but the format may change: use the `Content-Type` header (and the file name's extension in `Content-Disposition`) to know the format. A successful answer always has an audio type (or `application/octet-stream`); errors are `application/json`.  `call_id` can be any of: - `call_id` from the `call_notification` webhook - `originate_call_id` returned by `POST /voice/call` - `call_id` from `GET /reports/voice`  The recording is uploaded a few seconds after the call ends. Until then (for up to 10 minutes after the call) the answer is `404` with the message `Recording not ready yet` and a `Retry-After` header (seconds): wait and try again. Only answered, recorded calls of your own account are found; every other case (no recording, not your call, removed after your recording retention period) answers `404` `Recording not found`.  Whether a call was recorded: `recording` in `GET /reports/voice` and in the `call_notification` hangup event.  Requires an API key with the `voice` scope. 

### Examples

```ruby
require 'time'
require 'parinfinity'
# setup authorization
ParInfinity.configure do |config|
  # Configure API key authorization: ApiKeyAuth
  config.api_key['Authorization'] = 'YOUR API KEY'
  # Uncomment the following line to set a prefix for the API key, e.g. 'Bearer' (defaults to nil)
  # config.api_key_prefix['Authorization'] = 'Bearer'
end

api_instance = ParInfinity::VoiceApi.new
call_id = '7f00a920-7c0d-47c4-a0f7-d4bf45b7714f' # String | Letters, digits and `@ . _ : + -`, 6 to 128 characters. A trailing `.mp3` is ignored.
opts = {
  date: '19-11-2026' # String | The call's start day (UTC), `DD-MM-YYYY`; that day and the day before are searched. Without it, the last 3 days are searched. Send it for older calls. 
}

begin
  # Download a call recording
  result = api_instance.get_call_recording(call_id, opts)
  p result
rescue ParInfinity::ApiError => e
  puts "Error when calling VoiceApi->get_call_recording: #{e}"
end
```

#### Using the get_call_recording_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(File, Integer, Hash)> get_call_recording_with_http_info(call_id, opts)

```ruby
begin
  # Download a call recording
  data, status_code, headers = api_instance.get_call_recording_with_http_info(call_id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => File
rescue ParInfinity::ApiError => e
  puts "Error when calling VoiceApi->get_call_recording_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **call_id** | **String** | Letters, digits and &#x60;@ . _ : + -&#x60;, 6 to 128 characters. A trailing &#x60;.mp3&#x60; is ignored. |  |
| **date** | **String** | The call&#39;s start day (UTC), &#x60;DD-MM-YYYY&#x60;; that day and the day before are searched. Without it, the last 3 days are searched. Send it for older calls.  | [optional] |

### Return type

**File**

### Authorization

[ApiKeyAuth](../README.md#ApiKeyAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: audio/mpeg, audio/wav, application/octet-stream, application/json


## make_voice_call

> <PostVoiceCall> make_voice_call(make_voice_call_request)

Make a Voice call

Start a voice call on any number in the world.  The response contains `originate_call_id`. It is also sent in the call's `call_notification` webhooks and can be used to download the recording with `GET /call/recording/{call_id}/`. 

### Examples

```ruby
require 'time'
require 'parinfinity'
# setup authorization
ParInfinity.configure do |config|
  # Configure API key authorization: ApiKeyAuth
  config.api_key['Authorization'] = 'YOUR API KEY'
  # Uncomment the following line to set a prefix for the API key, e.g. 'Bearer' (defaults to nil)
  # config.api_key_prefix['Authorization'] = 'Bearer'
end

api_instance = ParInfinity::VoiceApi.new
make_voice_call_request = ParInfinity::MakeVoiceCallRequest.new({to: '15551928124', from: '15559381231', number: '123456789', from_type: 'extension'}) # MakeVoiceCallRequest | 

begin
  # Make a Voice call
  result = api_instance.make_voice_call(make_voice_call_request)
  p result
rescue ParInfinity::ApiError => e
  puts "Error when calling VoiceApi->make_voice_call: #{e}"
end
```

#### Using the make_voice_call_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<PostVoiceCall>, Integer, Hash)> make_voice_call_with_http_info(make_voice_call_request)

```ruby
begin
  # Make a Voice call
  data, status_code, headers = api_instance.make_voice_call_with_http_info(make_voice_call_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <PostVoiceCall>
rescue ParInfinity::ApiError => e
  puts "Error when calling VoiceApi->make_voice_call_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **make_voice_call_request** | [**MakeVoiceCallRequest**](MakeVoiceCallRequest.md) |  |  |

### Return type

[**PostVoiceCall**](PostVoiceCall.md)

### Authorization

[ApiKeyAuth](../README.md#ApiKeyAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

