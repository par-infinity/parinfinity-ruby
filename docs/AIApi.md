# ParInfinity::AIApi

All URIs are relative to *https://api.par-infinity.com/api/v1*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**create_chat_completion**](AIApi.md#create_chat_completion) | **POST** /ai/chat/completions/ | Chat completion |
| [**create_open_ai_chat_completion**](AIApi.md#create_open_ai_chat_completion) | **POST** /ai/openai/chat/completions/ | Chat completion (OpenAI format) |
| [**create_open_ai_transcription**](AIApi.md#create_open_ai_transcription) | **POST** /ai/openai/audio/transcriptions/ | Transcribe audio (OpenAI format) |
| [**create_transcription**](AIApi.md#create_transcription) | **POST** /ai/audio/transcriptions/ | Transcribe audio |
| [**get_ai_model**](AIApi.md#get_ai_model) | **GET** /ai/openai/models/{model_id}/ | Get a model (OpenAI format) |
| [**get_ai_request**](AIApi.md#get_ai_request) | **GET** /ai/requests/{request_id}/ | Get an AI request |
| [**list_ai_models**](AIApi.md#list_ai_models) | **GET** /ai/openai/models/ | List models (OpenAI format) |


## create_chat_completion

> <AIRequest> create_chat_completion(chat_completion_request, opts)

Chat completion

Send a conversation to a model and get its answer. The answer is in `result`.  Tools are never run by us: when the model wants one, `result` has the tool call for you to run.  With `stream` = `true` the answer is a list of server-sent events: `data:` with a part of the answer, at the end `event: settlement` and `data: [DONE]`; `event: error` if it fails.  For a library made for OpenAI, use **Chat completion (OpenAI format)**. 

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
chat_completion_request = ParInfinity::ChatCompletionRequest.new({model: 'your-model', messages: [{"role": "user", "content": "Hello"}]}) # ChatCompletionRequest | 
opts = {
  idempotency_key: 'order-1042-summary' # String | Optional, 8 to 128 characters, different for each new request. A repeat with the same key gets the first answer and is charged once.
}

begin
  # Chat completion
  result = api_instance.create_chat_completion(chat_completion_request, opts)
  p result
rescue ParInfinity::ApiError => e
  puts "Error when calling AIApi->create_chat_completion: #{e}"
end
```

#### Using the create_chat_completion_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<AIRequest>, Integer, Hash)> create_chat_completion_with_http_info(chat_completion_request, opts)

```ruby
begin
  # Chat completion
  data, status_code, headers = api_instance.create_chat_completion_with_http_info(chat_completion_request, opts)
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
| **chat_completion_request** | [**ChatCompletionRequest**](ChatCompletionRequest.md) |  |  |
| **idempotency_key** | **String** | Optional, 8 to 128 characters, different for each new request. A repeat with the same key gets the first answer and is charged once. | [optional] |

### Return type

[**AIRequest**](AIRequest.md)

### Authorization

[ApiKeyAuth](../README.md#ApiKeyAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## create_open_ai_chat_completion

> <OpenAIChatResponse> create_open_ai_chat_completion(open_ai_chat_request, opts)

Chat completion (OpenAI format)

The same service as **Chat completion**, with the request and answer of OpenAI, so that libraries and tools made for OpenAI work: set the base URL to `https://api.par-infinity.com/api/v1/ai/openai` and use your API key.  With `stream` = `true` the answer is a list of `data:` events with `chat.completion.chunk` objects, then `data: [DONE]`. Tools are never run by us: the answer has the tool call for you to run. 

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
open_ai_chat_request = ParInfinity::OpenAIChatRequest.new({model: 'your-model', messages: [{"role": "user", "content": "Hello"}]}) # OpenAIChatRequest | 
opts = {
  idempotency_key: 'order-1042-summary' # String | Optional, 8 to 128 characters, different for each new request. A repeat with the same key gets the first answer and is charged once.
}

begin
  # Chat completion (OpenAI format)
  result = api_instance.create_open_ai_chat_completion(open_ai_chat_request, opts)
  p result
rescue ParInfinity::ApiError => e
  puts "Error when calling AIApi->create_open_ai_chat_completion: #{e}"
end
```

#### Using the create_open_ai_chat_completion_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<OpenAIChatResponse>, Integer, Hash)> create_open_ai_chat_completion_with_http_info(open_ai_chat_request, opts)

```ruby
begin
  # Chat completion (OpenAI format)
  data, status_code, headers = api_instance.create_open_ai_chat_completion_with_http_info(open_ai_chat_request, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <OpenAIChatResponse>
rescue ParInfinity::ApiError => e
  puts "Error when calling AIApi->create_open_ai_chat_completion_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **open_ai_chat_request** | [**OpenAIChatRequest**](OpenAIChatRequest.md) |  |  |
| **idempotency_key** | **String** | Optional, 8 to 128 characters, different for each new request. A repeat with the same key gets the first answer and is charged once. | [optional] |

### Return type

[**OpenAIChatResponse**](OpenAIChatResponse.md)

### Authorization

[ApiKeyAuth](../README.md#ApiKeyAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json, text/event-stream


## create_open_ai_transcription

> <OpenAITranscription> create_open_ai_transcription(file, model, opts)

Transcribe audio (OpenAI format)

Turn an audio file into text; the answer has the text. For long files, **Transcribe audio** can work in the background. 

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
file = File.new('/path/to/some/file') # File | The audio file. Size and length are limited by your account.
model = 'model_example' # String | 
opts = {
  idempotency_key: 'order-1042-summary', # String | Optional, 8 to 128 characters, different for each new request. A repeat with the same key gets the first answer and is charged once.
  language: 'language_example', # String | 
  prompt: 'prompt_example', # String | 
  temperature: 8.14, # Float | 
  response_format: 'json' # String | 
}

begin
  # Transcribe audio (OpenAI format)
  result = api_instance.create_open_ai_transcription(file, model, opts)
  p result
rescue ParInfinity::ApiError => e
  puts "Error when calling AIApi->create_open_ai_transcription: #{e}"
end
```

#### Using the create_open_ai_transcription_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<OpenAITranscription>, Integer, Hash)> create_open_ai_transcription_with_http_info(file, model, opts)

```ruby
begin
  # Transcribe audio (OpenAI format)
  data, status_code, headers = api_instance.create_open_ai_transcription_with_http_info(file, model, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <OpenAITranscription>
rescue ParInfinity::ApiError => e
  puts "Error when calling AIApi->create_open_ai_transcription_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **file** | **File** | The audio file. Size and length are limited by your account. |  |
| **model** | **String** |  |  |
| **idempotency_key** | **String** | Optional, 8 to 128 characters, different for each new request. A repeat with the same key gets the first answer and is charged once. | [optional] |
| **language** | **String** |  | [optional] |
| **prompt** | **String** |  | [optional] |
| **temperature** | **Float** |  | [optional] |
| **response_format** | **String** |  | [optional][default to &#39;json&#39;] |

### Return type

[**OpenAITranscription**](OpenAITranscription.md)

### Authorization

[ApiKeyAuth](../README.md#ApiKeyAuth)

### HTTP request headers

- **Content-Type**: multipart/form-data
- **Accept**: application/json, text/plain


## create_transcription

> <AIRequest> create_transcription(file, model, opts)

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
file = File.new('/path/to/some/file') # File | The audio file. Size and length are limited by your account.
model = 'model_example' # String | A model enabled for your account.
opts = {
  idempotency_key: 'order-1042-summary', # String | Optional, 8 to 128 characters, different for each new request. A repeat with the same key gets the first answer and is charged once.
  extra_args: 'extra_args_example', # String | Optional JSON text with `language`, `prompt` or `temperature`.
  async: 'true' # String | `false`: wait for the result.
}

begin
  # Transcribe audio
  result = api_instance.create_transcription(file, model, opts)
  p result
rescue ParInfinity::ApiError => e
  puts "Error when calling AIApi->create_transcription: #{e}"
end
```

#### Using the create_transcription_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<AIRequest>, Integer, Hash)> create_transcription_with_http_info(file, model, opts)

```ruby
begin
  # Transcribe audio
  data, status_code, headers = api_instance.create_transcription_with_http_info(file, model, opts)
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
| **file** | **File** | The audio file. Size and length are limited by your account. |  |
| **model** | **String** | A model enabled for your account. |  |
| **idempotency_key** | **String** | Optional, 8 to 128 characters, different for each new request. A repeat with the same key gets the first answer and is charged once. | [optional] |
| **extra_args** | **String** | Optional JSON text with &#x60;language&#x60;, &#x60;prompt&#x60; or &#x60;temperature&#x60;. | [optional] |
| **async** | **String** | &#x60;false&#x60;: wait for the result. | [optional][default to &#39;true&#39;] |

### Return type

[**AIRequest**](AIRequest.md)

### Authorization

[ApiKeyAuth](../README.md#ApiKeyAuth)

### HTTP request headers

- **Content-Type**: multipart/form-data
- **Accept**: application/json


## get_ai_model

> <AIModel> get_ai_model(model_id)

Get a model (OpenAI format)

One model your account can use. 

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
model_id = 'model_id_example' # String | 

begin
  # Get a model (OpenAI format)
  result = api_instance.get_ai_model(model_id)
  p result
rescue ParInfinity::ApiError => e
  puts "Error when calling AIApi->get_ai_model: #{e}"
end
```

#### Using the get_ai_model_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<AIModel>, Integer, Hash)> get_ai_model_with_http_info(model_id)

```ruby
begin
  # Get a model (OpenAI format)
  data, status_code, headers = api_instance.get_ai_model_with_http_info(model_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <AIModel>
rescue ParInfinity::ApiError => e
  puts "Error when calling AIApi->get_ai_model_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **model_id** | **String** |  |  |

### Return type

[**AIModel**](AIModel.md)

### Authorization

[ApiKeyAuth](../README.md#ApiKeyAuth)

### HTTP request headers

- **Content-Type**: Not defined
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


## list_ai_models

> <AIModelList> list_ai_models

List models (OpenAI format)

The models your account can use now. 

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

begin
  # List models (OpenAI format)
  result = api_instance.list_ai_models
  p result
rescue ParInfinity::ApiError => e
  puts "Error when calling AIApi->list_ai_models: #{e}"
end
```

#### Using the list_ai_models_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<AIModelList>, Integer, Hash)> list_ai_models_with_http_info

```ruby
begin
  # List models (OpenAI format)
  data, status_code, headers = api_instance.list_ai_models_with_http_info
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <AIModelList>
rescue ParInfinity::ApiError => e
  puts "Error when calling AIApi->list_ai_models_with_http_info: #{e}"
end
```

### Parameters

This endpoint does not need any parameter.

### Return type

[**AIModelList**](AIModelList.md)

### Authorization

[ApiKeyAuth](../README.md#ApiKeyAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

