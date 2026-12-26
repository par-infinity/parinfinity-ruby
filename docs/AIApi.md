# ParInfinity::AIApi

All URIs are relative to *https://api.par-infinity.com/api/v1*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**create_chat_completion**](AIApi.md#create_chat_completion) | **POST** /ai/chat/completions/ | Chat completion |
| [**create_transcription**](AIApi.md#create_transcription) | **POST** /ai/audio/transcriptions/ | Transcribe audio |
| [**get_ai_request**](AIApi.md#get_ai_request) | **GET** /ai/requests/{request_id}/ | Get an AI request |


## create_chat_completion

> <AIRequest> create_chat_completion(idempotency_key, chat_completion_request)

Chat completion

Send a conversation to a model and get its answer. The answer is in `result`.  Tools are never run by us: when the model wants one, `result` has the tool call for you to run. Streaming is not available: leave `stream` out. 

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

api_instance = ParInfinity::AIApi.new
idempotency_key = 'order-1042-summary' # String | 8 to 128 characters, different for each new request.
chat_completion_request = ParInfinity::ChatCompletionRequest.new({model: 'your-model', messages: [{"role": "user", "content": "Hello"}]}) # ChatCompletionRequest | 

begin
  # Chat completion
  result = api_instance.create_chat_completion(idempotency_key, chat_completion_request)
  p result
rescue ParInfinity::ApiError => e
  puts "Error when calling AIApi->create_chat_completion: #{e}"
end
```

#### Using the create_chat_completion_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<AIRequest>, Integer, Hash)> create_chat_completion_with_http_info(idempotency_key, chat_completion_request)

```ruby
begin
  # Chat completion
  data, status_code, headers = api_instance.create_chat_completion_with_http_info(idempotency_key, chat_completion_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <AIRequest>
rescue ParInfinity::ApiError => e
  puts "Error when calling AIApi->create_chat_completion_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **idempotency_key** | **String** | 8 to 128 characters, different for each new request. |  |
| **chat_completion_request** | [**ChatCompletionRequest**](ChatCompletionRequest.md) |  |  |

### Return type

[**AIRequest**](AIRequest.md)

### Authorization

[ApiKeyAuth](../README.md#ApiKeyAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## create_transcription

> <AIRequest> create_transcription(idempotency_key, file, model, opts)

Transcribe audio

Turn an audio file into text. By default the file is queued and the answer is `202`: ask for the result with **Get an AI request**. With `async` = `false` the answer has the result. 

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

api_instance = ParInfinity::AIApi.new
idempotency_key = 'order-1042-summary' # String | 8 to 128 characters, different for each new request.
file = File.new('/path/to/some/file') # File | The audio file. Size and length are limited by your account.
model = 'model_example' # String | A model enabled for your account.
opts = {
  extra_args: 'extra_args_example', # String | Optional JSON text with `language`, `prompt` or `temperature`.
  async: 'true' # String | `false`: wait for the result.
}

begin
  # Transcribe audio
  result = api_instance.create_transcription(idempotency_key, file, model, opts)
  p result
rescue ParInfinity::ApiError => e
  puts "Error when calling AIApi->create_transcription: #{e}"
end
```

#### Using the create_transcription_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<AIRequest>, Integer, Hash)> create_transcription_with_http_info(idempotency_key, file, model, opts)

```ruby
begin
  # Transcribe audio
  data, status_code, headers = api_instance.create_transcription_with_http_info(idempotency_key, file, model, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <AIRequest>
rescue ParInfinity::ApiError => e
  puts "Error when calling AIApi->create_transcription_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **idempotency_key** | **String** | 8 to 128 characters, different for each new request. |  |
| **file** | **File** | The audio file. Size and length are limited by your account. |  |
| **model** | **String** | A model enabled for your account. |  |
| **extra_args** | **String** | Optional JSON text with &#x60;language&#x60;, &#x60;prompt&#x60; or &#x60;temperature&#x60;. | [optional] |
| **async** | **String** | &#x60;false&#x60;: wait for the result. | [optional][default to &#39;true&#39;] |

### Return type

[**AIRequest**](AIRequest.md)

### Authorization

[ApiKeyAuth](../README.md#ApiKeyAuth)

### HTTP request headers

- **Content-Type**: multipart/form-data
- **Accept**: application/json


## get_ai_request

> <AIRequest> get_ai_request(request_id)

Get an AI request

The state, result, usage and charge of one of your AI requests. 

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

api_instance = ParInfinity::AIApi.new
request_id = 'request_id_example' # String | `request_id` from the answer of the request

begin
  # Get an AI request
  result = api_instance.get_ai_request(request_id)
  p result
rescue ParInfinity::ApiError => e
  puts "Error when calling AIApi->get_ai_request: #{e}"
end
```

#### Using the get_ai_request_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<AIRequest>, Integer, Hash)> get_ai_request_with_http_info(request_id)

```ruby
begin
  # Get an AI request
  data, status_code, headers = api_instance.get_ai_request_with_http_info(request_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <AIRequest>
rescue ParInfinity::ApiError => e
  puts "Error when calling AIApi->get_ai_request_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **request_id** | **String** | &#x60;request_id&#x60; from the answer of the request |  |

### Return type

[**AIRequest**](AIRequest.md)

### Authorization

[ApiKeyAuth](../README.md#ApiKeyAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

