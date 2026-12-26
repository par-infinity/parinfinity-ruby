# ParInfinity::MediaApi

All URIs are relative to *https://api.par-infinity.com/api/v1*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**client_media**](MediaApi.md#client_media) | **GET** /media/ | List media |


## client_media

> <ListMediaResponse> client_media

List media

Returns the files of your Media Center. Use `media_id` as an attachment in **Send an email**. The API key needs the **whatsapp** or the **mail** scope. 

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

api_instance = ParInfinity::MediaApi.new

begin
  # List media
  result = api_instance.client_media
  p result
rescue ParInfinity::ApiError => e
  puts "Error when calling MediaApi->client_media: #{e}"
end
```

#### Using the client_media_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ListMediaResponse>, Integer, Hash)> client_media_with_http_info

```ruby
begin
  # List media
  data, status_code, headers = api_instance.client_media_with_http_info
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ListMediaResponse>
rescue ParInfinity::ApiError => e
  puts "Error when calling MediaApi->client_media_with_http_info: #{e}"
end
```

### Parameters

This endpoint does not need any parameter.

### Return type

[**ListMediaResponse**](ListMediaResponse.md)

### Authorization

[ApiKeyAuth](../README.md#ApiKeyAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

