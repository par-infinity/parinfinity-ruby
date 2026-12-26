# ParInfinity::NumbersApi

All URIs are relative to *https://api.par-infinity.com/api/v1*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**inbound_categories**](NumbersApi.md#inbound_categories) | **GET** /inbound/categories/ | Get Categories |
| [**inbound_countries**](NumbersApi.md#inbound_countries) | **GET** /inbound/countries/ | Get Countries |
| [**inbound_country**](NumbersApi.md#inbound_country) | **GET** /inbound/countries/{country_id}/ | Get Country |
| [**inbound_destination**](NumbersApi.md#inbound_destination) | **GET** /inbound/destinations/{destination_id}/ | Get Destination |
| [**inbound_destinations**](NumbersApi.md#inbound_destinations) | **GET** /inbound/destinations/ | Get Destinations |
| [**inbound_number**](NumbersApi.md#inbound_number) | **GET** /inbound/numbers/{number_id}/ | Get Number |
| [**inbound_number_patch**](NumbersApi.md#inbound_number_patch) | **PATCH** /inbound/numbers/{number_id}/ | Update Number |
| [**inbound_number_release**](NumbersApi.md#inbound_number_release) | **DELETE** /inbound/numbers/{number_id}/ | Release Number |
| [**inbound_numbers**](NumbersApi.md#inbound_numbers) | **GET** /inbound/numbers/ | Get Numbers |
| [**inbound_order**](NumbersApi.md#inbound_order) | **GET** /inbound/orders/{order_id}/ | Get Order |
| [**inbound_orders**](NumbersApi.md#inbound_orders) | **GET** /inbound/orders/ | Get Orders |
| [**inbound_package**](NumbersApi.md#inbound_package) | **GET** /inbound/packages/{package_id}/ | Get Package |
| [**inbound_packages**](NumbersApi.md#inbound_packages) | **GET** /inbound/packages/ | Get Packages |
| [**inbound_trunk_create**](NumbersApi.md#inbound_trunk_create) | **POST** /inbound/trunks/ | Create Inbound Trunk |
| [**inbound_trunk_delete**](NumbersApi.md#inbound_trunk_delete) | **DELETE** /inbound/trunks/{trunk_id}/ | Delete Inbound Trunk |
| [**inbound_trunk_get**](NumbersApi.md#inbound_trunk_get) | **GET** /inbound/trunks/{trunk_id}/ | Get Inbound Trunk |
| [**inbound_trunk_update**](NumbersApi.md#inbound_trunk_update) | **PATCH** /inbound/trunks/{trunk_id}/ | Update Inbound Trunk |
| [**inbound_trunks_list**](NumbersApi.md#inbound_trunks_list) | **GET** /inbound/trunks/ | List Inbound Trunks |
| [**inbound_types**](NumbersApi.md#inbound_types) | **GET** /inbound/types/ | Get Types |
| [**post_inbound_orders**](NumbersApi.md#post_inbound_orders) | **POST** /inbound/orders/ | Create Order |


## inbound_categories

> <GetInboundCategories> inbound_categories

Get Categories

Returns Categories available for Numbers. 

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

api_instance = ParInfinity::NumbersApi.new

begin
  # Get Categories
  result = api_instance.inbound_categories
  p result
rescue ParInfinity::ApiError => e
  puts "Error when calling NumbersApi->inbound_categories: #{e}"
end
```

#### Using the inbound_categories_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<GetInboundCategories>, Integer, Hash)> inbound_categories_with_http_info

```ruby
begin
  # Get Categories
  data, status_code, headers = api_instance.inbound_categories_with_http_info
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <GetInboundCategories>
rescue ParInfinity::ApiError => e
  puts "Error when calling NumbersApi->inbound_categories_with_http_info: #{e}"
end
```

### Parameters

This endpoint does not need any parameter.

### Return type

[**GetInboundCategories**](GetInboundCategories.md)

### Authorization

[ApiKeyAuth](../README.md#ApiKeyAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## inbound_countries

> <GetInboundCountriesResponse> inbound_countries

Get Countries

Returns a list of countries where virtual numbers are available. 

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

api_instance = ParInfinity::NumbersApi.new

begin
  # Get Countries
  result = api_instance.inbound_countries
  p result
rescue ParInfinity::ApiError => e
  puts "Error when calling NumbersApi->inbound_countries: #{e}"
end
```

#### Using the inbound_countries_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<GetInboundCountriesResponse>, Integer, Hash)> inbound_countries_with_http_info

```ruby
begin
  # Get Countries
  data, status_code, headers = api_instance.inbound_countries_with_http_info
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <GetInboundCountriesResponse>
rescue ParInfinity::ApiError => e
  puts "Error when calling NumbersApi->inbound_countries_with_http_info: #{e}"
end
```

### Parameters

This endpoint does not need any parameter.

### Return type

[**GetInboundCountriesResponse**](GetInboundCountriesResponse.md)

### Authorization

[ApiKeyAuth](../README.md#ApiKeyAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## inbound_country

> <GetInboundCountryResponse> inbound_country(country_id)

Get Country

Returns country information for the specified country id. An unknown ID answers `200` with an empty `data` object. 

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

api_instance = ParInfinity::NumbersApi.new
country_id = 'country_id_example' # String | Unique ID of the country

begin
  # Get Country
  result = api_instance.inbound_country(country_id)
  p result
rescue ParInfinity::ApiError => e
  puts "Error when calling NumbersApi->inbound_country: #{e}"
end
```

#### Using the inbound_country_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<GetInboundCountryResponse>, Integer, Hash)> inbound_country_with_http_info(country_id)

```ruby
begin
  # Get Country
  data, status_code, headers = api_instance.inbound_country_with_http_info(country_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <GetInboundCountryResponse>
rescue ParInfinity::ApiError => e
  puts "Error when calling NumbersApi->inbound_country_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **country_id** | **String** | Unique ID of the country |  |

### Return type

[**GetInboundCountryResponse**](GetInboundCountryResponse.md)

### Authorization

[ApiKeyAuth](../README.md#ApiKeyAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## inbound_destination

> <GetInboundDestination> inbound_destination(destination_id)

Get Destination

Returns destination information for the specified destination id. An unknown ID answers `200` with an empty `data` object. 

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

api_instance = ParInfinity::NumbersApi.new
destination_id = 'destination_id_example' # String | Unique ID of the destination

begin
  # Get Destination
  result = api_instance.inbound_destination(destination_id)
  p result
rescue ParInfinity::ApiError => e
  puts "Error when calling NumbersApi->inbound_destination: #{e}"
end
```

#### Using the inbound_destination_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<GetInboundDestination>, Integer, Hash)> inbound_destination_with_http_info(destination_id)

```ruby
begin
  # Get Destination
  data, status_code, headers = api_instance.inbound_destination_with_http_info(destination_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <GetInboundDestination>
rescue ParInfinity::ApiError => e
  puts "Error when calling NumbersApi->inbound_destination_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **destination_id** | **String** | Unique ID of the destination |  |

### Return type

[**GetInboundDestination**](GetInboundDestination.md)

### Authorization

[ApiKeyAuth](../README.md#ApiKeyAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## inbound_destinations

> <GetInboundDestinations> inbound_destinations(opts)

Get Destinations

Returns Destinations for Numbers. 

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

api_instance = ParInfinity::NumbersApi.new
opts = {
  page_number: 56, # Integer | Page number, starting at 1
  page_size: 56, # Integer | Items per page
  name: 'Aachen', # String | Filter by destination name
  destination_type: 'toll_free', # String | Filter by destination type
  country_id: '98c0e625-a96a-495e-a4eb-da26d5e75a2c' # String | Filter by country id
}

begin
  # Get Destinations
  result = api_instance.inbound_destinations(opts)
  p result
rescue ParInfinity::ApiError => e
  puts "Error when calling NumbersApi->inbound_destinations: #{e}"
end
```

#### Using the inbound_destinations_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<GetInboundDestinations>, Integer, Hash)> inbound_destinations_with_http_info(opts)

```ruby
begin
  # Get Destinations
  data, status_code, headers = api_instance.inbound_destinations_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <GetInboundDestinations>
rescue ParInfinity::ApiError => e
  puts "Error when calling NumbersApi->inbound_destinations_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **page_number** | **Integer** | Page number, starting at 1 | [optional][default to 1] |
| **page_size** | **Integer** | Items per page | [optional][default to 10] |
| **name** | **String** | Filter by destination name | [optional] |
| **destination_type** | **String** | Filter by destination type | [optional] |
| **country_id** | **String** | Filter by country id | [optional] |

### Return type

[**GetInboundDestinations**](GetInboundDestinations.md)

### Authorization

[ApiKeyAuth](../README.md#ApiKeyAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## inbound_number

> <GetInboundNumber> inbound_number(number_id)

Get Number

Get details of specific number. An unknown ID answers `200` with an empty `data` object. 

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

api_instance = ParInfinity::NumbersApi.new
number_id = 'number_id_example' # String | Unique ID of the Number

begin
  # Get Number
  result = api_instance.inbound_number(number_id)
  p result
rescue ParInfinity::ApiError => e
  puts "Error when calling NumbersApi->inbound_number: #{e}"
end
```

#### Using the inbound_number_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<GetInboundNumber>, Integer, Hash)> inbound_number_with_http_info(number_id)

```ruby
begin
  # Get Number
  data, status_code, headers = api_instance.inbound_number_with_http_info(number_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <GetInboundNumber>
rescue ParInfinity::ApiError => e
  puts "Error when calling NumbersApi->inbound_number_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **number_id** | **String** | Unique ID of the Number |  |

### Return type

[**GetInboundNumber**](GetInboundNumber.md)

### Authorization

[ApiKeyAuth](../README.md#ApiKeyAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## inbound_number_patch

> <UpdateNumberResponse> inbound_number_patch(number_id, update_number_request)

Update Number

Update where the number's incoming calls go. The change is applied to the call routing straight away, the same as saving the number on the Numbers page (office hours set on the page are kept; SMS routing and status are not changed).  - `extension`, `ring_group`, `ivr`: your PBX's extension number, ring group ID or IVR menu ID. - `number`: the number to forward calls to (digits only). - `inbound_trunk`: the `trunk_id` of one of your inbound trunks (`GET /inbound/trunks/`). - `ip`: the `trunk_id` of an inbound trunk, or (older form) an IPv4 address: an equivalent inbound trunk is then   created for it.  `flow` and an empty type are not accepted (`422`): calls must go to a destination. A number with office hours can only forward to `extension`, `ring_group`, `ivr` or `number`; turn the office hours off on the Numbers page first. A destination that cannot be used answers `422` with the reason. 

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

api_instance = ParInfinity::NumbersApi.new
number_id = 'number_id_example' # String | Unique ID of the Number
update_number_request = ParInfinity::UpdateNumberRequest.new({voice_forward_type: 'extension', voice_forward_destination: '1000'}) # UpdateNumberRequest | 

begin
  # Update Number
  result = api_instance.inbound_number_patch(number_id, update_number_request)
  p result
rescue ParInfinity::ApiError => e
  puts "Error when calling NumbersApi->inbound_number_patch: #{e}"
end
```

#### Using the inbound_number_patch_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<UpdateNumberResponse>, Integer, Hash)> inbound_number_patch_with_http_info(number_id, update_number_request)

```ruby
begin
  # Update Number
  data, status_code, headers = api_instance.inbound_number_patch_with_http_info(number_id, update_number_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <UpdateNumberResponse>
rescue ParInfinity::ApiError => e
  puts "Error when calling NumbersApi->inbound_number_patch_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **number_id** | **String** | Unique ID of the Number |  |
| **update_number_request** | [**UpdateNumberRequest**](UpdateNumberRequest.md) |  |  |

### Return type

[**UpdateNumberResponse**](UpdateNumberResponse.md)

### Authorization

[ApiKeyAuth](../README.md#ApiKeyAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## inbound_number_release

> <ReleaseNumberResponse> inbound_number_release(number_id)

Release Number

Release a number from your account, the same as **Delete** on the portal's Numbers page: calls and SMS to it stop straight away, it is removed from your PBX and returned to stock, and a cancellation charge applies by your account's number policy (bundle numbers: none). This cannot be undone. 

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

api_instance = ParInfinity::NumbersApi.new
number_id = 'number_id_example' # String | Unique ID of the Number

begin
  # Release Number
  result = api_instance.inbound_number_release(number_id)
  p result
rescue ParInfinity::ApiError => e
  puts "Error when calling NumbersApi->inbound_number_release: #{e}"
end
```

#### Using the inbound_number_release_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ReleaseNumberResponse>, Integer, Hash)> inbound_number_release_with_http_info(number_id)

```ruby
begin
  # Release Number
  data, status_code, headers = api_instance.inbound_number_release_with_http_info(number_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ReleaseNumberResponse>
rescue ParInfinity::ApiError => e
  puts "Error when calling NumbersApi->inbound_number_release_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **number_id** | **String** | Unique ID of the Number |  |

### Return type

[**ReleaseNumberResponse**](ReleaseNumberResponse.md)

### Authorization

[ApiKeyAuth](../README.md#ApiKeyAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## inbound_numbers

> <GetInboundNumbers> inbound_numbers(opts)

Get Numbers

Get List of Numbers 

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

api_instance = ParInfinity::NumbersApi.new
opts = {
  page_number: 56, # Integer | Page number, starting at 1
  page_size: 56, # Integer | Items per page
  destination_id: 'destination_id_example' # String | Filter by destination id
}

begin
  # Get Numbers
  result = api_instance.inbound_numbers(opts)
  p result
rescue ParInfinity::ApiError => e
  puts "Error when calling NumbersApi->inbound_numbers: #{e}"
end
```

#### Using the inbound_numbers_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<GetInboundNumbers>, Integer, Hash)> inbound_numbers_with_http_info(opts)

```ruby
begin
  # Get Numbers
  data, status_code, headers = api_instance.inbound_numbers_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <GetInboundNumbers>
rescue ParInfinity::ApiError => e
  puts "Error when calling NumbersApi->inbound_numbers_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **page_number** | **Integer** | Page number, starting at 1 | [optional][default to 1] |
| **page_size** | **Integer** | Items per page | [optional][default to 10] |
| **destination_id** | **String** | Filter by destination id | [optional] |

### Return type

[**GetInboundNumbers**](GetInboundNumbers.md)

### Authorization

[ApiKeyAuth](../README.md#ApiKeyAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## inbound_order

> <GetInboundOrder> inbound_order(order_id)

Get Order

Get details of specific order. An unknown ID answers `200` with an empty `data` object. 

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

api_instance = ParInfinity::NumbersApi.new
order_id = 'order_id_example' # String | Unique ID of the Order

begin
  # Get Order
  result = api_instance.inbound_order(order_id)
  p result
rescue ParInfinity::ApiError => e
  puts "Error when calling NumbersApi->inbound_order: #{e}"
end
```

#### Using the inbound_order_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<GetInboundOrder>, Integer, Hash)> inbound_order_with_http_info(order_id)

```ruby
begin
  # Get Order
  data, status_code, headers = api_instance.inbound_order_with_http_info(order_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <GetInboundOrder>
rescue ParInfinity::ApiError => e
  puts "Error when calling NumbersApi->inbound_order_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **order_id** | **String** | Unique ID of the Order |  |

### Return type

[**GetInboundOrder**](GetInboundOrder.md)

### Authorization

[ApiKeyAuth](../README.md#ApiKeyAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## inbound_orders

> <GetInboundOrders> inbound_orders(opts)

Get Orders

Get List of Orders 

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

api_instance = ParInfinity::NumbersApi.new
opts = {
  page_number: 56, # Integer | Page number, starting at 1
  page_size: 56 # Integer | Items per page
}

begin
  # Get Orders
  result = api_instance.inbound_orders(opts)
  p result
rescue ParInfinity::ApiError => e
  puts "Error when calling NumbersApi->inbound_orders: #{e}"
end
```

#### Using the inbound_orders_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<GetInboundOrders>, Integer, Hash)> inbound_orders_with_http_info(opts)

```ruby
begin
  # Get Orders
  data, status_code, headers = api_instance.inbound_orders_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <GetInboundOrders>
rescue ParInfinity::ApiError => e
  puts "Error when calling NumbersApi->inbound_orders_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **page_number** | **Integer** | Page number, starting at 1 | [optional][default to 1] |
| **page_size** | **Integer** | Items per page | [optional][default to 10] |

### Return type

[**GetInboundOrders**](GetInboundOrders.md)

### Authorization

[ApiKeyAuth](../README.md#ApiKeyAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## inbound_package

> <GetInboundPackage> inbound_package(package_id)

Get Package

Returns package information for the specified package id. An unknown ID answers `200` with an empty `data` object. 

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

api_instance = ParInfinity::NumbersApi.new
package_id = 'package_id_example' # String | Unique ID of the package

begin
  # Get Package
  result = api_instance.inbound_package(package_id)
  p result
rescue ParInfinity::ApiError => e
  puts "Error when calling NumbersApi->inbound_package: #{e}"
end
```

#### Using the inbound_package_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<GetInboundPackage>, Integer, Hash)> inbound_package_with_http_info(package_id)

```ruby
begin
  # Get Package
  data, status_code, headers = api_instance.inbound_package_with_http_info(package_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <GetInboundPackage>
rescue ParInfinity::ApiError => e
  puts "Error when calling NumbersApi->inbound_package_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **package_id** | **String** | Unique ID of the package |  |

### Return type

[**GetInboundPackage**](GetInboundPackage.md)

### Authorization

[ApiKeyAuth](../README.md#ApiKeyAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## inbound_packages

> <GetInboundPackages> inbound_packages(opts)

Get Packages

Get List of Inbound Number Packages 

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

api_instance = ParInfinity::NumbersApi.new
opts = {
  page_number: 56, # Integer | Page number, starting at 1
  page_size: 56, # Integer | Items per page
  destination_id: 'b48a8a9d-0c76-46f1-9348-c988953e51d8', # String | Filter by destination id
  category_id: '235cd147-0cd7-454a-aff5-a5ce93196c38', # String | Filter by category ID (a UUID from `GET /inbound/categories/`) or, when your account buys bundles, by one bundle: \"<category id>__<plan>\", as returned in `category_id`.
  country_id: '98c0e625-a96a-495e-a4eb-da26d5e75a2c' # String | Filter by country id
}

begin
  # Get Packages
  result = api_instance.inbound_packages(opts)
  p result
rescue ParInfinity::ApiError => e
  puts "Error when calling NumbersApi->inbound_packages: #{e}"
end
```

#### Using the inbound_packages_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<GetInboundPackages>, Integer, Hash)> inbound_packages_with_http_info(opts)

```ruby
begin
  # Get Packages
  data, status_code, headers = api_instance.inbound_packages_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <GetInboundPackages>
rescue ParInfinity::ApiError => e
  puts "Error when calling NumbersApi->inbound_packages_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **page_number** | **Integer** | Page number, starting at 1 | [optional][default to 1] |
| **page_size** | **Integer** | Items per page | [optional][default to 10] |
| **destination_id** | **String** | Filter by destination id | [optional] |
| **category_id** | **String** | Filter by category ID (a UUID from &#x60;GET /inbound/categories/&#x60;) or, when your account buys bundles, by one bundle: \&quot;&lt;category id&gt;__&lt;plan&gt;\&quot;, as returned in &#x60;category_id&#x60;. | [optional] |
| **country_id** | **String** | Filter by country id | [optional] |

### Return type

[**GetInboundPackages**](GetInboundPackages.md)

### Authorization

[ApiKeyAuth](../README.md#ApiKeyAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## inbound_trunk_create

> <CreateInboundTrunkResponse> inbound_trunk_create(create_inbound_trunk_request)

Create Inbound Trunk

Create an inbound trunk. Then point numbers at it with `PATCH /inbound/numbers/{number_id}/` (`voice_forward_type`: `inbound_trunk`, `voice_forward_destination`: the `trunk_id`) or when ordering numbers. 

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

api_instance = ParInfinity::NumbersApi.new
create_inbound_trunk_request = ParInfinity::CreateInboundTrunkRequest.new({label: 'Main PBX', destinations: ["203.0.113.10: 5060", "198.51.100.7"]}) # CreateInboundTrunkRequest | 

begin
  # Create Inbound Trunk
  result = api_instance.inbound_trunk_create(create_inbound_trunk_request)
  p result
rescue ParInfinity::ApiError => e
  puts "Error when calling NumbersApi->inbound_trunk_create: #{e}"
end
```

#### Using the inbound_trunk_create_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<CreateInboundTrunkResponse>, Integer, Hash)> inbound_trunk_create_with_http_info(create_inbound_trunk_request)

```ruby
begin
  # Create Inbound Trunk
  data, status_code, headers = api_instance.inbound_trunk_create_with_http_info(create_inbound_trunk_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <CreateInboundTrunkResponse>
rescue ParInfinity::ApiError => e
  puts "Error when calling NumbersApi->inbound_trunk_create_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **create_inbound_trunk_request** | [**CreateInboundTrunkRequest**](CreateInboundTrunkRequest.md) |  |  |

### Return type

[**CreateInboundTrunkResponse**](CreateInboundTrunkResponse.md)

### Authorization

[ApiKeyAuth](../README.md#ApiKeyAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## inbound_trunk_delete

> <DeleteInboundTrunkResponse> inbound_trunk_delete(trunk_id)

Delete Inbound Trunk

Delete a trunk. Refused (`422`, with the numbers) while numbers forward to it: change their forwarding first. 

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

api_instance = ParInfinity::NumbersApi.new
trunk_id = 'trunk_id_example' # String | 

begin
  # Delete Inbound Trunk
  result = api_instance.inbound_trunk_delete(trunk_id)
  p result
rescue ParInfinity::ApiError => e
  puts "Error when calling NumbersApi->inbound_trunk_delete: #{e}"
end
```

#### Using the inbound_trunk_delete_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<DeleteInboundTrunkResponse>, Integer, Hash)> inbound_trunk_delete_with_http_info(trunk_id)

```ruby
begin
  # Delete Inbound Trunk
  data, status_code, headers = api_instance.inbound_trunk_delete_with_http_info(trunk_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <DeleteInboundTrunkResponse>
rescue ParInfinity::ApiError => e
  puts "Error when calling NumbersApi->inbound_trunk_delete_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **trunk_id** | **String** |  |  |

### Return type

[**DeleteInboundTrunkResponse**](DeleteInboundTrunkResponse.md)

### Authorization

[ApiKeyAuth](../README.md#ApiKeyAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## inbound_trunk_get

> <GetInboundTrunkResponse> inbound_trunk_get(trunk_id)

Get Inbound Trunk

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

api_instance = ParInfinity::NumbersApi.new
trunk_id = 'trunk_id_example' # String | 

begin
  # Get Inbound Trunk
  result = api_instance.inbound_trunk_get(trunk_id)
  p result
rescue ParInfinity::ApiError => e
  puts "Error when calling NumbersApi->inbound_trunk_get: #{e}"
end
```

#### Using the inbound_trunk_get_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<GetInboundTrunkResponse>, Integer, Hash)> inbound_trunk_get_with_http_info(trunk_id)

```ruby
begin
  # Get Inbound Trunk
  data, status_code, headers = api_instance.inbound_trunk_get_with_http_info(trunk_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <GetInboundTrunkResponse>
rescue ParInfinity::ApiError => e
  puts "Error when calling NumbersApi->inbound_trunk_get_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **trunk_id** | **String** |  |  |

### Return type

[**GetInboundTrunkResponse**](GetInboundTrunkResponse.md)

### Authorization

[ApiKeyAuth](../README.md#ApiKeyAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## inbound_trunk_update

> <UpdateInboundTrunkResponse> inbound_trunk_update(trunk_id, update_inbound_trunk_request)

Update Inbound Trunk

Change a trunk. Send only the fields to change; the others are kept. Every number forwarding to the trunk is re-routed straight away (`numbers_updated`). 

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

api_instance = ParInfinity::NumbersApi.new
trunk_id = 'trunk_id_example' # String | 
update_inbound_trunk_request = ParInfinity::UpdateInboundTrunkRequest.new # UpdateInboundTrunkRequest | 

begin
  # Update Inbound Trunk
  result = api_instance.inbound_trunk_update(trunk_id, update_inbound_trunk_request)
  p result
rescue ParInfinity::ApiError => e
  puts "Error when calling NumbersApi->inbound_trunk_update: #{e}"
end
```

#### Using the inbound_trunk_update_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<UpdateInboundTrunkResponse>, Integer, Hash)> inbound_trunk_update_with_http_info(trunk_id, update_inbound_trunk_request)

```ruby
begin
  # Update Inbound Trunk
  data, status_code, headers = api_instance.inbound_trunk_update_with_http_info(trunk_id, update_inbound_trunk_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <UpdateInboundTrunkResponse>
rescue ParInfinity::ApiError => e
  puts "Error when calling NumbersApi->inbound_trunk_update_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **trunk_id** | **String** |  |  |
| **update_inbound_trunk_request** | [**UpdateInboundTrunkRequest**](UpdateInboundTrunkRequest.md) |  |  |

### Return type

[**UpdateInboundTrunkResponse**](UpdateInboundTrunkResponse.md)

### Authorization

[ApiKeyAuth](../README.md#ApiKeyAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## inbound_trunks_list

> <ListInboundTrunksResponse> inbound_trunks_list

List Inbound Trunks

Your inbound trunks: where we deliver calls to your numbers (your server's IPs, the transport and how the called number is rewritten). A number uses one when its `voice_forward_type` is `inbound_trunk` (or `ip`) and its `voice_forward_destination` is the `trunk_id`. The same trunks are on the portal under **Numbers → Inbound trunks**. Enterprise and Wholesale accounts; needs the *numbers* scope. 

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

api_instance = ParInfinity::NumbersApi.new

begin
  # List Inbound Trunks
  result = api_instance.inbound_trunks_list
  p result
rescue ParInfinity::ApiError => e
  puts "Error when calling NumbersApi->inbound_trunks_list: #{e}"
end
```

#### Using the inbound_trunks_list_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ListInboundTrunksResponse>, Integer, Hash)> inbound_trunks_list_with_http_info

```ruby
begin
  # List Inbound Trunks
  data, status_code, headers = api_instance.inbound_trunks_list_with_http_info
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ListInboundTrunksResponse>
rescue ParInfinity::ApiError => e
  puts "Error when calling NumbersApi->inbound_trunks_list_with_http_info: #{e}"
end
```

### Parameters

This endpoint does not need any parameter.

### Return type

[**ListInboundTrunksResponse**](ListInboundTrunksResponse.md)

### Authorization

[ApiKeyAuth](../README.md#ApiKeyAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## inbound_types

> <GetInboundTypes> inbound_types

Get Types

Returns Types available for Numbers. 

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

api_instance = ParInfinity::NumbersApi.new

begin
  # Get Types
  result = api_instance.inbound_types
  p result
rescue ParInfinity::ApiError => e
  puts "Error when calling NumbersApi->inbound_types: #{e}"
end
```

#### Using the inbound_types_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<GetInboundTypes>, Integer, Hash)> inbound_types_with_http_info

```ruby
begin
  # Get Types
  data, status_code, headers = api_instance.inbound_types_with_http_info
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <GetInboundTypes>
rescue ParInfinity::ApiError => e
  puts "Error when calling NumbersApi->inbound_types_with_http_info: #{e}"
end
```

### Parameters

This endpoint does not need any parameter.

### Return type

[**GetInboundTypes**](GetInboundTypes.md)

### Authorization

[ApiKeyAuth](../README.md#ApiKeyAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## post_inbound_orders

> <PostInboundOrder> post_inbound_orders(create_number_order_request)

Create Order

Create an Order 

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

api_instance = ParInfinity::NumbersApi.new
create_number_order_request = ParInfinity::CreateNumberOrderRequest.new({package_id: '12345dabuasdni23ndas', category_id: 'fc817204-79ee-4af1-b69c-1eccd8ec3935', kyc_id: '2nbiu298das34'}) # CreateNumberOrderRequest | 

begin
  # Create Order
  result = api_instance.post_inbound_orders(create_number_order_request)
  p result
rescue ParInfinity::ApiError => e
  puts "Error when calling NumbersApi->post_inbound_orders: #{e}"
end
```

#### Using the post_inbound_orders_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<PostInboundOrder>, Integer, Hash)> post_inbound_orders_with_http_info(create_number_order_request)

```ruby
begin
  # Create Order
  data, status_code, headers = api_instance.post_inbound_orders_with_http_info(create_number_order_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <PostInboundOrder>
rescue ParInfinity::ApiError => e
  puts "Error when calling NumbersApi->post_inbound_orders_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **create_number_order_request** | [**CreateNumberOrderRequest**](CreateNumberOrderRequest.md) |  |  |

### Return type

[**PostInboundOrder**](PostInboundOrder.md)

### Authorization

[ApiKeyAuth](../README.md#ApiKeyAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

