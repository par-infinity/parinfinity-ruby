# ParInfinity::WhatsAppApi

All URIs are relative to *https://api.par-infinity.com/api/v1*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**send_whatsapp_message**](WhatsAppApi.md#send_whatsapp_message) | **POST** /whatsapp/send/ | Send a WhatsApp message |
| [**whatsapp_business**](WhatsAppApi.md#whatsapp_business) | **GET** /whatsapp/business/{business_id}/ | Get a WhatsApp business |
| [**whatsapp_businesses**](WhatsAppApi.md#whatsapp_businesses) | **GET** /whatsapp/business/ | List WhatsApp businesses |
| [**whatsapp_interactive**](WhatsAppApi.md#whatsapp_interactive) | **GET** /whatsapp/interactive/{interactive_id}/ | Get an interactive message |
| [**whatsapp_interactives**](WhatsAppApi.md#whatsapp_interactives) | **GET** /whatsapp/interactives/ | List interactive messages |
| [**whatsapp_message_status**](WhatsAppApi.md#whatsapp_message_status) | **GET** /whatsapp/status/ | Get the status of a WhatsApp message |
| [**whatsapp_number**](WhatsAppApi.md#whatsapp_number) | **GET** /whatsapp/number/{number_id}/ | Get a WhatsApp number |
| [**whatsapp_numbers**](WhatsAppApi.md#whatsapp_numbers) | **GET** /whatsapp/numbers/ | List WhatsApp numbers |
| [**whatsapp_template**](WhatsAppApi.md#whatsapp_template) | **GET** /whatsapp/template/{template_id}/ | Get a WhatsApp template |
| [**whatsapp_templates**](WhatsAppApi.md#whatsapp_templates) | **GET** /whatsapp/templates/ | List WhatsApp templates |


## send_whatsapp_message

> <SendWhatsappMessageResponse> send_whatsapp_message(send_whatsapp_message_request)

Send a WhatsApp message

Send one WhatsApp message from one of your WhatsApp numbers. The API key needs the **whatsapp** scope, and your main KYC must be completed.  What to send depends on `message_type`:  - `text`: `message`, and optionally `preview_url`. - `location`: `longitude` and `latitude`, and optionally `location_name` and `location_address`. - `image`, `video`, `document`, `audio`, `sticker`: `media_id` or `link`, and for a document optionally `filename`. - `template`: `template_id`, and what the template needs: `header_variable` (text header with a variable), `media_id` or `link` (image, video or document header) and optionally `filename` (document), `longitude` and `latitude` and optionally `location_name` and `location_address` (location header), `body_variables`, `url_variable` (button link with a variable). - `interactive`: `interactive_id`.  The answer is `200` also when WhatsApp refused the message: check `status` (`sent` or `failed`). A number that opted out of your WhatsApp messages, a country blocked in your WhatsApp rates, an account without active WhatsApp and a reached spending limit answer `403`. An unknown `from` number answers `405`. 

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

api_instance = ParInfinity::WhatsAppApi.new
send_whatsapp_message_request = ParInfinity::SendWhatsappMessageRequest.new({message_type: 'text', from: '15551234567', to: '12025550123'}) # SendWhatsappMessageRequest | 

begin
  # Send a WhatsApp message
  result = api_instance.send_whatsapp_message(send_whatsapp_message_request)
  p result
rescue ParInfinity::ApiError => e
  puts "Error when calling WhatsAppApi->send_whatsapp_message: #{e}"
end
```

#### Using the send_whatsapp_message_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<SendWhatsappMessageResponse>, Integer, Hash)> send_whatsapp_message_with_http_info(send_whatsapp_message_request)

```ruby
begin
  # Send a WhatsApp message
  data, status_code, headers = api_instance.send_whatsapp_message_with_http_info(send_whatsapp_message_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <SendWhatsappMessageResponse>
rescue ParInfinity::ApiError => e
  puts "Error when calling WhatsAppApi->send_whatsapp_message_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **send_whatsapp_message_request** | [**SendWhatsappMessageRequest**](SendWhatsappMessageRequest.md) |  |  |

### Return type

[**SendWhatsappMessageResponse**](SendWhatsappMessageResponse.md)

### Authorization

[ApiKeyAuth](../README.md#ApiKeyAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## whatsapp_business

> <ListWhatsappBusinessesResponse> whatsapp_business(business_id)

Get a WhatsApp business

Returns one WhatsApp Business account, as a list with one entry. An unknown ID answers `200` with an empty `data` list. 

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

api_instance = ParInfinity::WhatsAppApi.new
business_id = 'business_id_example' # String | `business_id` from **List WhatsApp businesses**

begin
  # Get a WhatsApp business
  result = api_instance.whatsapp_business(business_id)
  p result
rescue ParInfinity::ApiError => e
  puts "Error when calling WhatsAppApi->whatsapp_business: #{e}"
end
```

#### Using the whatsapp_business_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ListWhatsappBusinessesResponse>, Integer, Hash)> whatsapp_business_with_http_info(business_id)

```ruby
begin
  # Get a WhatsApp business
  data, status_code, headers = api_instance.whatsapp_business_with_http_info(business_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ListWhatsappBusinessesResponse>
rescue ParInfinity::ApiError => e
  puts "Error when calling WhatsAppApi->whatsapp_business_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **business_id** | **String** | &#x60;business_id&#x60; from **List WhatsApp businesses** |  |

### Return type

[**ListWhatsappBusinessesResponse**](ListWhatsappBusinessesResponse.md)

### Authorization

[ApiKeyAuth](../README.md#ApiKeyAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## whatsapp_businesses

> <ListWhatsappBusinessesResponse> whatsapp_businesses

List WhatsApp businesses

Returns your WhatsApp Business accounts. The API key needs the **whatsapp** scope. 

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

api_instance = ParInfinity::WhatsAppApi.new

begin
  # List WhatsApp businesses
  result = api_instance.whatsapp_businesses
  p result
rescue ParInfinity::ApiError => e
  puts "Error when calling WhatsAppApi->whatsapp_businesses: #{e}"
end
```

#### Using the whatsapp_businesses_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ListWhatsappBusinessesResponse>, Integer, Hash)> whatsapp_businesses_with_http_info

```ruby
begin
  # List WhatsApp businesses
  data, status_code, headers = api_instance.whatsapp_businesses_with_http_info
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ListWhatsappBusinessesResponse>
rescue ParInfinity::ApiError => e
  puts "Error when calling WhatsAppApi->whatsapp_businesses_with_http_info: #{e}"
end
```

### Parameters

This endpoint does not need any parameter.

### Return type

[**ListWhatsappBusinessesResponse**](ListWhatsappBusinessesResponse.md)

### Authorization

[ApiKeyAuth](../README.md#ApiKeyAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## whatsapp_interactive

> <GetWhatsappInteractiveResponse> whatsapp_interactive(interactive_id)

Get an interactive message

Returns one interactive message with its content (`interactive`), as a list with one entry. An unknown ID answers `200` with an empty `data` list. 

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

api_instance = ParInfinity::WhatsAppApi.new
interactive_id = 'interactive_id_example' # String | `interactive_id` from **List interactive messages**

begin
  # Get an interactive message
  result = api_instance.whatsapp_interactive(interactive_id)
  p result
rescue ParInfinity::ApiError => e
  puts "Error when calling WhatsAppApi->whatsapp_interactive: #{e}"
end
```

#### Using the whatsapp_interactive_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<GetWhatsappInteractiveResponse>, Integer, Hash)> whatsapp_interactive_with_http_info(interactive_id)

```ruby
begin
  # Get an interactive message
  data, status_code, headers = api_instance.whatsapp_interactive_with_http_info(interactive_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <GetWhatsappInteractiveResponse>
rescue ParInfinity::ApiError => e
  puts "Error when calling WhatsAppApi->whatsapp_interactive_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **interactive_id** | **String** | &#x60;interactive_id&#x60; from **List interactive messages** |  |

### Return type

[**GetWhatsappInteractiveResponse**](GetWhatsappInteractiveResponse.md)

### Authorization

[ApiKeyAuth](../README.md#ApiKeyAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## whatsapp_interactives

> <ListWhatsappInteractivesResponse> whatsapp_interactives

List interactive messages

Returns your saved interactive messages, without their content. The API key needs the **whatsapp** scope. 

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

api_instance = ParInfinity::WhatsAppApi.new

begin
  # List interactive messages
  result = api_instance.whatsapp_interactives
  p result
rescue ParInfinity::ApiError => e
  puts "Error when calling WhatsAppApi->whatsapp_interactives: #{e}"
end
```

#### Using the whatsapp_interactives_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ListWhatsappInteractivesResponse>, Integer, Hash)> whatsapp_interactives_with_http_info

```ruby
begin
  # List interactive messages
  data, status_code, headers = api_instance.whatsapp_interactives_with_http_info
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ListWhatsappInteractivesResponse>
rescue ParInfinity::ApiError => e
  puts "Error when calling WhatsAppApi->whatsapp_interactives_with_http_info: #{e}"
end
```

### Parameters

This endpoint does not need any parameter.

### Return type

[**ListWhatsappInteractivesResponse**](ListWhatsappInteractivesResponse.md)

### Authorization

[ApiKeyAuth](../README.md#ApiKeyAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## whatsapp_message_status

> <GetWhatsappMessageStatusResponse> whatsapp_message_status(message_id)

Get the status of a WhatsApp message

Returns one message, as a list with one entry. The API key needs the **whatsapp** or the **sms** scope. 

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

api_instance = ParInfinity::WhatsAppApi.new
message_id = '0b7f2c3e-6a41-4c2d-9d55-2f1e8a7b9c10' # String | `id` or `wa_id` from **Send a WhatsApp message**

begin
  # Get the status of a WhatsApp message
  result = api_instance.whatsapp_message_status(message_id)
  p result
rescue ParInfinity::ApiError => e
  puts "Error when calling WhatsAppApi->whatsapp_message_status: #{e}"
end
```

#### Using the whatsapp_message_status_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<GetWhatsappMessageStatusResponse>, Integer, Hash)> whatsapp_message_status_with_http_info(message_id)

```ruby
begin
  # Get the status of a WhatsApp message
  data, status_code, headers = api_instance.whatsapp_message_status_with_http_info(message_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <GetWhatsappMessageStatusResponse>
rescue ParInfinity::ApiError => e
  puts "Error when calling WhatsAppApi->whatsapp_message_status_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **message_id** | **String** | &#x60;id&#x60; or &#x60;wa_id&#x60; from **Send a WhatsApp message** |  |

### Return type

[**GetWhatsappMessageStatusResponse**](GetWhatsappMessageStatusResponse.md)

### Authorization

[ApiKeyAuth](../README.md#ApiKeyAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## whatsapp_number

> <ListWhatsappNumbersResponse> whatsapp_number(number_id)

Get a WhatsApp number

Returns one WhatsApp number, as a list with one entry. An unknown ID answers `200` with an empty `data` list. 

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

api_instance = ParInfinity::WhatsAppApi.new
number_id = 'number_id_example' # String | `phone_number_id` from **List WhatsApp numbers**

begin
  # Get a WhatsApp number
  result = api_instance.whatsapp_number(number_id)
  p result
rescue ParInfinity::ApiError => e
  puts "Error when calling WhatsAppApi->whatsapp_number: #{e}"
end
```

#### Using the whatsapp_number_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ListWhatsappNumbersResponse>, Integer, Hash)> whatsapp_number_with_http_info(number_id)

```ruby
begin
  # Get a WhatsApp number
  data, status_code, headers = api_instance.whatsapp_number_with_http_info(number_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ListWhatsappNumbersResponse>
rescue ParInfinity::ApiError => e
  puts "Error when calling WhatsAppApi->whatsapp_number_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **number_id** | **String** | &#x60;phone_number_id&#x60; from **List WhatsApp numbers** |  |

### Return type

[**ListWhatsappNumbersResponse**](ListWhatsappNumbersResponse.md)

### Authorization

[ApiKeyAuth](../README.md#ApiKeyAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## whatsapp_numbers

> <ListWhatsappNumbersResponse> whatsapp_numbers

List WhatsApp numbers

Returns your WhatsApp numbers. The API key needs the **whatsapp** scope. 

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

api_instance = ParInfinity::WhatsAppApi.new

begin
  # List WhatsApp numbers
  result = api_instance.whatsapp_numbers
  p result
rescue ParInfinity::ApiError => e
  puts "Error when calling WhatsAppApi->whatsapp_numbers: #{e}"
end
```

#### Using the whatsapp_numbers_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ListWhatsappNumbersResponse>, Integer, Hash)> whatsapp_numbers_with_http_info

```ruby
begin
  # List WhatsApp numbers
  data, status_code, headers = api_instance.whatsapp_numbers_with_http_info
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ListWhatsappNumbersResponse>
rescue ParInfinity::ApiError => e
  puts "Error when calling WhatsAppApi->whatsapp_numbers_with_http_info: #{e}"
end
```

### Parameters

This endpoint does not need any parameter.

### Return type

[**ListWhatsappNumbersResponse**](ListWhatsappNumbersResponse.md)

### Authorization

[ApiKeyAuth](../README.md#ApiKeyAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## whatsapp_template

> <GetWhatsappTemplateResponse> whatsapp_template(template_id)

Get a WhatsApp template

Returns one template with its content (`components`), as a list with one entry. An unknown ID answers `200` with an empty `data` list. 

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

api_instance = ParInfinity::WhatsAppApi.new
template_id = 'template_id_example' # String | `template_id` from **List WhatsApp templates**

begin
  # Get a WhatsApp template
  result = api_instance.whatsapp_template(template_id)
  p result
rescue ParInfinity::ApiError => e
  puts "Error when calling WhatsAppApi->whatsapp_template: #{e}"
end
```

#### Using the whatsapp_template_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<GetWhatsappTemplateResponse>, Integer, Hash)> whatsapp_template_with_http_info(template_id)

```ruby
begin
  # Get a WhatsApp template
  data, status_code, headers = api_instance.whatsapp_template_with_http_info(template_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <GetWhatsappTemplateResponse>
rescue ParInfinity::ApiError => e
  puts "Error when calling WhatsAppApi->whatsapp_template_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **template_id** | **String** | &#x60;template_id&#x60; from **List WhatsApp templates** |  |

### Return type

[**GetWhatsappTemplateResponse**](GetWhatsappTemplateResponse.md)

### Authorization

[ApiKeyAuth](../README.md#ApiKeyAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## whatsapp_templates

> <ListWhatsappTemplatesResponse> whatsapp_templates

List WhatsApp templates

Returns your WhatsApp message templates, without their content. The API key needs the **whatsapp** scope. 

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

api_instance = ParInfinity::WhatsAppApi.new

begin
  # List WhatsApp templates
  result = api_instance.whatsapp_templates
  p result
rescue ParInfinity::ApiError => e
  puts "Error when calling WhatsAppApi->whatsapp_templates: #{e}"
end
```

#### Using the whatsapp_templates_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ListWhatsappTemplatesResponse>, Integer, Hash)> whatsapp_templates_with_http_info

```ruby
begin
  # List WhatsApp templates
  data, status_code, headers = api_instance.whatsapp_templates_with_http_info
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ListWhatsappTemplatesResponse>
rescue ParInfinity::ApiError => e
  puts "Error when calling WhatsAppApi->whatsapp_templates_with_http_info: #{e}"
end
```

### Parameters

This endpoint does not need any parameter.

### Return type

[**ListWhatsappTemplatesResponse**](ListWhatsappTemplatesResponse.md)

### Authorization

[ApiKeyAuth](../README.md#ApiKeyAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

