# ParInfinity::AccountApi

All URIs are relative to *https://api.par-infinity.com/api/v1*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**client_balance**](AccountApi.md#client_balance) | **GET** /balance/ | Get Balance |
| [**client_kyc**](AccountApi.md#client_kyc) | **GET** /kyc/{kyc_id}/ | Get KYC |
| [**client_kyc_documents**](AccountApi.md#client_kyc_documents) | **POST** /kyc/documents/ | Attach Document |
| [**client_kycs**](AccountApi.md#client_kycs) | **GET** /kyc/ | Get KYC&#39;s |
| [**client_kycs_post**](AccountApi.md#client_kycs_post) | **POST** /kyc/ | Create KYC |
| [**kyc_types**](AccountApi.md#kyc_types) | **GET** /kyc/types/ | Get KYC Types |
| [**sms_reports**](AccountApi.md#sms_reports) | **GET** /reports/sms/ | Get SMS Reports |
| [**voice_reports**](AccountApi.md#voice_reports) | **GET** /reports/voice/ | Get Voice Reports |


## client_balance

> <Balance> client_balance

Get Balance

Get your current balance 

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

api_instance = ParInfinity::AccountApi.new

begin
  # Get Balance
  result = api_instance.client_balance
  p result
rescue ParInfinity::ApiError => e
  puts "Error when calling AccountApi->client_balance: #{e}"
end
```

#### Using the client_balance_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Balance>, Integer, Hash)> client_balance_with_http_info

```ruby
begin
  # Get Balance
  data, status_code, headers = api_instance.client_balance_with_http_info
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Balance>
rescue ParInfinity::ApiError => e
  puts "Error when calling AccountApi->client_balance_with_http_info: #{e}"
end
```

### Parameters

This endpoint does not need any parameter.

### Return type

[**Balance**](Balance.md)

### Authorization

[ApiKeyAuth](../README.md#ApiKeyAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## client_kyc

> <GetClientKYC> client_kyc(kyc_id)

Get KYC

Returns KYC information for particular KYC. An unknown ID answers `200` with an empty `data` object. 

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

api_instance = ParInfinity::AccountApi.new
kyc_id = 'kyc_id_example' # String | Unique ID of the KYC

begin
  # Get KYC
  result = api_instance.client_kyc(kyc_id)
  p result
rescue ParInfinity::ApiError => e
  puts "Error when calling AccountApi->client_kyc: #{e}"
end
```

#### Using the client_kyc_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<GetClientKYC>, Integer, Hash)> client_kyc_with_http_info(kyc_id)

```ruby
begin
  # Get KYC
  data, status_code, headers = api_instance.client_kyc_with_http_info(kyc_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <GetClientKYC>
rescue ParInfinity::ApiError => e
  puts "Error when calling AccountApi->client_kyc_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **kyc_id** | **String** | Unique ID of the KYC |  |

### Return type

[**GetClientKYC**](GetClientKYC.md)

### Authorization

[ApiKeyAuth](../README.md#ApiKeyAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## client_kyc_documents

> <UploadKYCDocumentResponse> client_kyc_documents(media_file, media_name, kyc_id, kyc_doc_type)

Attach Document

Attach KYC documents to the KYC record 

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

api_instance = ParInfinity::AccountApi.new
media_file = File.new('/path/to/some/file') # File | 
media_name = 'media_name_example' # String | 
kyc_id = 'kyc_id_example' # String | 
kyc_doc_type = 'kyc_doc_type_example' # String | 

begin
  # Attach Document
  result = api_instance.client_kyc_documents(media_file, media_name, kyc_id, kyc_doc_type)
  p result
rescue ParInfinity::ApiError => e
  puts "Error when calling AccountApi->client_kyc_documents: #{e}"
end
```

#### Using the client_kyc_documents_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<UploadKYCDocumentResponse>, Integer, Hash)> client_kyc_documents_with_http_info(media_file, media_name, kyc_id, kyc_doc_type)

```ruby
begin
  # Attach Document
  data, status_code, headers = api_instance.client_kyc_documents_with_http_info(media_file, media_name, kyc_id, kyc_doc_type)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <UploadKYCDocumentResponse>
rescue ParInfinity::ApiError => e
  puts "Error when calling AccountApi->client_kyc_documents_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **media_file** | **File** |  |  |
| **media_name** | **String** |  |  |
| **kyc_id** | **String** |  |  |
| **kyc_doc_type** | **String** |  |  |

### Return type

[**UploadKYCDocumentResponse**](UploadKYCDocumentResponse.md)

### Authorization

[ApiKeyAuth](../README.md#ApiKeyAuth)

### HTTP request headers

- **Content-Type**: multipart/form-data
- **Accept**: application/json


## client_kycs

> <GetClientKYCs> client_kycs(opts)

Get KYC's

Returns a list of KYC's 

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

api_instance = ParInfinity::AccountApi.new
opts = {
  page_number: 56, # Integer | Page number, starting at 1
  page_size: 56 # Integer | Items per page
}

begin
  # Get KYC's
  result = api_instance.client_kycs(opts)
  p result
rescue ParInfinity::ApiError => e
  puts "Error when calling AccountApi->client_kycs: #{e}"
end
```

#### Using the client_kycs_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<GetClientKYCs>, Integer, Hash)> client_kycs_with_http_info(opts)

```ruby
begin
  # Get KYC's
  data, status_code, headers = api_instance.client_kycs_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <GetClientKYCs>
rescue ParInfinity::ApiError => e
  puts "Error when calling AccountApi->client_kycs_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **page_number** | **Integer** | Page number, starting at 1 | [optional][default to 1] |
| **page_size** | **Integer** | Items per page | [optional][default to 10] |

### Return type

[**GetClientKYCs**](GetClientKYCs.md)

### Authorization

[ApiKeyAuth](../README.md#ApiKeyAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## client_kycs_post

> <CreateKYCResponse> client_kycs_post(create_kyc_request)

Create KYC

Create a new KYC. The fields needed depend on `kyc_type`. Countries are country names, as in the portal's lists. A missing or wrong field answers `403` with the reason. 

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

api_instance = ParInfinity::AccountApi.new
create_kyc_request = ParInfinity::CreateKYCRequest.new({kyc_type: 'business', first_name: 'first', last_name: 'last', phone_number: '15553192312', email_id: 'test@test.com', birth_place: 'USA', date_of_birth: '1990-12-31'}) # CreateKYCRequest | 

begin
  # Create KYC
  result = api_instance.client_kycs_post(create_kyc_request)
  p result
rescue ParInfinity::ApiError => e
  puts "Error when calling AccountApi->client_kycs_post: #{e}"
end
```

#### Using the client_kycs_post_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<CreateKYCResponse>, Integer, Hash)> client_kycs_post_with_http_info(create_kyc_request)

```ruby
begin
  # Create KYC
  data, status_code, headers = api_instance.client_kycs_post_with_http_info(create_kyc_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <CreateKYCResponse>
rescue ParInfinity::ApiError => e
  puts "Error when calling AccountApi->client_kycs_post_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **create_kyc_request** | [**CreateKYCRequest**](CreateKYCRequest.md) |  |  |

### Return type

[**CreateKYCResponse**](CreateKYCResponse.md)

### Authorization

[ApiKeyAuth](../README.md#ApiKeyAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## kyc_types

> <GetKycTypes> kyc_types

Get KYC Types

Returns list of KYC Types Available 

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

api_instance = ParInfinity::AccountApi.new

begin
  # Get KYC Types
  result = api_instance.kyc_types
  p result
rescue ParInfinity::ApiError => e
  puts "Error when calling AccountApi->kyc_types: #{e}"
end
```

#### Using the kyc_types_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<GetKycTypes>, Integer, Hash)> kyc_types_with_http_info

```ruby
begin
  # Get KYC Types
  data, status_code, headers = api_instance.kyc_types_with_http_info
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <GetKycTypes>
rescue ParInfinity::ApiError => e
  puts "Error when calling AccountApi->kyc_types_with_http_info: #{e}"
end
```

### Parameters

This endpoint does not need any parameter.

### Return type

[**GetKycTypes**](GetKycTypes.md)

### Authorization

[ApiKeyAuth](../README.md#ApiKeyAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## sms_reports

> <GetSMSReports> sms_reports(opts)

Get SMS Reports

Get SMS EDR 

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

api_instance = ParInfinity::AccountApi.new
opts = {
  page_number: 56, # Integer | Page number, starting at 1
  page_size: 56, # Integer | Items per page
  sort: 'country_code,destination', # String | One or more of `country_code`, `source`, `destination` and `direction`, separated by commas. A `-` before a field sorts descending.
  start_date: '01-01-2026', # String | First UTC day, DD-MM-YYYY. Default: 30 days before `end_date`.
  end_date: '01-01-2026', # String | Last UTC day, DD-MM-YYYY. Default: today.
  country_code: '1', # String | Filter by Country Code
  source: 'Test', # String | Filter by Source Address
  destination: '15559281231', # String | Filter by Destination
  direction: 'IN' # String | Filter by Direction
}

begin
  # Get SMS Reports
  result = api_instance.sms_reports(opts)
  p result
rescue ParInfinity::ApiError => e
  puts "Error when calling AccountApi->sms_reports: #{e}"
end
```

#### Using the sms_reports_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<GetSMSReports>, Integer, Hash)> sms_reports_with_http_info(opts)

```ruby
begin
  # Get SMS Reports
  data, status_code, headers = api_instance.sms_reports_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <GetSMSReports>
rescue ParInfinity::ApiError => e
  puts "Error when calling AccountApi->sms_reports_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **page_number** | **Integer** | Page number, starting at 1 | [optional][default to 1] |
| **page_size** | **Integer** | Items per page | [optional][default to 10] |
| **sort** | **String** | One or more of &#x60;country_code&#x60;, &#x60;source&#x60;, &#x60;destination&#x60; and &#x60;direction&#x60;, separated by commas. A &#x60;-&#x60; before a field sorts descending. | [optional] |
| **start_date** | **String** | First UTC day, DD-MM-YYYY. Default: 30 days before &#x60;end_date&#x60;. | [optional] |
| **end_date** | **String** | Last UTC day, DD-MM-YYYY. Default: today. | [optional] |
| **country_code** | **String** | Filter by Country Code | [optional] |
| **source** | **String** | Filter by Source Address | [optional] |
| **destination** | **String** | Filter by Destination | [optional] |
| **direction** | **String** | Filter by Direction | [optional] |

### Return type

[**GetSMSReports**](GetSMSReports.md)

### Authorization

[ApiKeyAuth](../README.md#ApiKeyAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## voice_reports

> <GetVoiceReports> voice_reports(start_date, end_date, opts)

Get Voice Reports

Get a newest-first page of voice CDRs from the current or legacy report backend. `start_date` and `end_date` are inclusive and may span at most 31 days. A response contains at most 100 entries. Legacy parameter aliases remain accepted for backward compatibility.  Each call has `call_id` and `recording` (`true` if the call was recorded); download a recording with `GET /call/recording/{call_id}/`. 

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

api_instance = ParInfinity::AccountApi.new
start_date = '01-01-2026' # String | Inclusive UTC start date.
end_date = '31-01-2026' # String | Inclusive UTC end date; the range cannot exceed 31 days.
opts = {
  page_number: 56, # Integer | Page number, starting at 1
  page_size: 56, # Integer | Items per page
  page: 56, # Integer | Backward-compatible alias of `page_number`.
  limit: 56, # Integer | Backward-compatible alias of `page_size`.
  start: 'start_example', # String | Backward-compatible alias of `start_date`.
  _end: '_end_example', # String | Backward-compatible alias of `end_date`.
  country_code: '1', # String | Filter by called-number country or area code.
  source: '441111111111', # String | Filter by caller number. Current reports use an exact match; legacy reports use a contains match.
  destination: '15559281231', # String | Filter by called number. Current reports use an exact match; legacy reports use a contains match.
  direction: 'IN', # String | Filter by Direction
  source_ip: '192.0.2.10', # String | Filter by caller IP. This filter applies to legacy reports only.
  caller: 'caller_example', # String | Backward-compatible alias of `source`.
  callee: 'callee_example', # String | Backward-compatible alias of `destination`.
  call_direction: 'IN' # String | Backward-compatible alias of `direction`.
}

begin
  # Get Voice Reports
  result = api_instance.voice_reports(start_date, end_date, opts)
  p result
rescue ParInfinity::ApiError => e
  puts "Error when calling AccountApi->voice_reports: #{e}"
end
```

#### Using the voice_reports_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<GetVoiceReports>, Integer, Hash)> voice_reports_with_http_info(start_date, end_date, opts)

```ruby
begin
  # Get Voice Reports
  data, status_code, headers = api_instance.voice_reports_with_http_info(start_date, end_date, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <GetVoiceReports>
rescue ParInfinity::ApiError => e
  puts "Error when calling AccountApi->voice_reports_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **start_date** | **String** | Inclusive UTC start date. |  |
| **end_date** | **String** | Inclusive UTC end date; the range cannot exceed 31 days. |  |
| **page_number** | **Integer** | Page number, starting at 1 | [optional][default to 1] |
| **page_size** | **Integer** | Items per page | [optional][default to 10] |
| **page** | **Integer** | Backward-compatible alias of &#x60;page_number&#x60;. | [optional] |
| **limit** | **Integer** | Backward-compatible alias of &#x60;page_size&#x60;. | [optional] |
| **start** | **String** | Backward-compatible alias of &#x60;start_date&#x60;. | [optional] |
| **_end** | **String** | Backward-compatible alias of &#x60;end_date&#x60;. | [optional] |
| **country_code** | **String** | Filter by called-number country or area code. | [optional] |
| **source** | **String** | Filter by caller number. Current reports use an exact match; legacy reports use a contains match. | [optional] |
| **destination** | **String** | Filter by called number. Current reports use an exact match; legacy reports use a contains match. | [optional] |
| **direction** | **String** | Filter by Direction | [optional] |
| **source_ip** | **String** | Filter by caller IP. This filter applies to legacy reports only. | [optional] |
| **caller** | **String** | Backward-compatible alias of &#x60;source&#x60;. | [optional] |
| **callee** | **String** | Backward-compatible alias of &#x60;destination&#x60;. | [optional] |
| **call_direction** | **String** | Backward-compatible alias of &#x60;direction&#x60;. | [optional] |

### Return type

[**GetVoiceReports**](GetVoiceReports.md)

### Authorization

[ApiKeyAuth](../README.md#ApiKeyAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

