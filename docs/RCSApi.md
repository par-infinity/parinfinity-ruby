# ParInfinity::RCSApi

All URIs are relative to *https://api.par-infinity.com/api/v1*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**list_rcs_agents**](RCSApi.md#list_rcs_agents) | **GET** /rcs/agents/ | List your RCS agents |
| [**list_rcs_templates**](RCSApi.md#list_rcs_templates) | **GET** /rcs/templates/ | List your RCS templates |
| [**rcs_capabilities**](RCSApi.md#rcs_capabilities) | **GET** /rcs/capabilities/ | Check if a number can receive RCS |
| [**rcs_message_status**](RCSApi.md#rcs_message_status) | **GET** /rcs/status/ | Get the status of an RCS message |
| [**revoke_rcs_message**](RCSApi.md#revoke_rcs_message) | **POST** /rcs/revoke/ | Take back an RCS message |
| [**send_rcs_message**](RCSApi.md#send_rcs_message) | **POST** /rcs/send/ | Send an RCS message |


## list_rcs_agents

> <ListRcsAgentsResponse> list_rcs_agents

List your RCS agents

The API key needs the **rcs** scope and RCS must be active on your account. 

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

api_instance = ParInfinity::RCSApi.new

begin
  # List your RCS agents
  result = api_instance.list_rcs_agents
  p result
rescue ParInfinity::ApiError => e
  puts "Error when calling RCSApi->list_rcs_agents: #{e}"
end
```

#### Using the list_rcs_agents_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ListRcsAgentsResponse>, Integer, Hash)> list_rcs_agents_with_http_info

```ruby
begin
  # List your RCS agents
  data, status_code, headers = api_instance.list_rcs_agents_with_http_info
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ListRcsAgentsResponse>
rescue ParInfinity::ApiError => e
  puts "Error when calling RCSApi->list_rcs_agents_with_http_info: #{e}"
end
```

### Parameters

This endpoint does not need any parameter.

### Return type

[**ListRcsAgentsResponse**](ListRcsAgentsResponse.md)

### Authorization

[ApiKeyAuth](../README.md#ApiKeyAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## list_rcs_templates

> <ListRcsTemplatesResponse> list_rcs_templates

List your RCS templates

The API key needs the **rcs** scope and RCS must be active on your account. 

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

api_instance = ParInfinity::RCSApi.new

begin
  # List your RCS templates
  result = api_instance.list_rcs_templates
  p result
rescue ParInfinity::ApiError => e
  puts "Error when calling RCSApi->list_rcs_templates: #{e}"
end
```

#### Using the list_rcs_templates_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ListRcsTemplatesResponse>, Integer, Hash)> list_rcs_templates_with_http_info

```ruby
begin
  # List your RCS templates
  data, status_code, headers = api_instance.list_rcs_templates_with_http_info
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ListRcsTemplatesResponse>
rescue ParInfinity::ApiError => e
  puts "Error when calling RCSApi->list_rcs_templates_with_http_info: #{e}"
end
```

### Parameters

This endpoint does not need any parameter.

### Return type

[**ListRcsTemplatesResponse**](ListRcsTemplatesResponse.md)

### Authorization

[ApiKeyAuth](../README.md#ApiKeyAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## rcs_capabilities

> <RcsCapabilitiesResponse> rcs_capabilities(from, to)

Check if a number can receive RCS

The API key needs the **rcs** scope and RCS must be active on your account.  `reachable` is `false` when the phone has no RCS, or when your agent is not launched on its network. `features` lists what the phone supports. 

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

api_instance = ParInfinity::RCSApi.new
from = 'my-agent' # String | Agent ID
to = '12025550123' # String | Number in international format

begin
  # Check if a number can receive RCS
  result = api_instance.rcs_capabilities(from, to)
  p result
rescue ParInfinity::ApiError => e
  puts "Error when calling RCSApi->rcs_capabilities: #{e}"
end
```

#### Using the rcs_capabilities_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<RcsCapabilitiesResponse>, Integer, Hash)> rcs_capabilities_with_http_info(from, to)

```ruby
begin
  # Check if a number can receive RCS
  data, status_code, headers = api_instance.rcs_capabilities_with_http_info(from, to)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <RcsCapabilitiesResponse>
rescue ParInfinity::ApiError => e
  puts "Error when calling RCSApi->rcs_capabilities_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **from** | **String** | Agent ID |  |
| **to** | **String** | Number in international format |  |

### Return type

[**RcsCapabilitiesResponse**](RcsCapabilitiesResponse.md)

### Authorization

[ApiKeyAuth](../README.md#ApiKeyAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## rcs_message_status

> <RcsMessageStatusResponse> rcs_message_status(message_id)

Get the status of an RCS message

The API key needs the **rcs** scope and RCS must be active on your account.  `status` is `queued`, `sent`, `delivered`, `read`, `failed`, `revoked`, or `expired` (its `ttl` ended before it was delivered). 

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

api_instance = ParInfinity::RCSApi.new
message_id = '0b7f2c3e-6a41-4c2d-9d55-2f1e8a7b9c10' # String | `id` from **Send an RCS message**

begin
  # Get the status of an RCS message
  result = api_instance.rcs_message_status(message_id)
  p result
rescue ParInfinity::ApiError => e
  puts "Error when calling RCSApi->rcs_message_status: #{e}"
end
```

#### Using the rcs_message_status_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<RcsMessageStatusResponse>, Integer, Hash)> rcs_message_status_with_http_info(message_id)

```ruby
begin
  # Get the status of an RCS message
  data, status_code, headers = api_instance.rcs_message_status_with_http_info(message_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <RcsMessageStatusResponse>
rescue ParInfinity::ApiError => e
  puts "Error when calling RCSApi->rcs_message_status_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **message_id** | **String** | &#x60;id&#x60; from **Send an RCS message** |  |

### Return type

[**RcsMessageStatusResponse**](RcsMessageStatusResponse.md)

### Authorization

[ApiKeyAuth](../README.md#ApiKeyAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## revoke_rcs_message

> <RevokeRcsMessageResponse> revoke_rcs_message(revoke_rcs_message_request)

Take back an RCS message

The API key needs the **rcs** scope and RCS must be active on your account.  Works while the message is `sent` and not delivered yet. `revoked` is `false` when it was too late. 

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

api_instance = ParInfinity::RCSApi.new
revoke_rcs_message_request = ParInfinity::RevokeRcsMessageRequest.new({message_id: 'message_id_example'}) # RevokeRcsMessageRequest | 

begin
  # Take back an RCS message
  result = api_instance.revoke_rcs_message(revoke_rcs_message_request)
  p result
rescue ParInfinity::ApiError => e
  puts "Error when calling RCSApi->revoke_rcs_message: #{e}"
end
```

#### Using the revoke_rcs_message_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<RevokeRcsMessageResponse>, Integer, Hash)> revoke_rcs_message_with_http_info(revoke_rcs_message_request)

```ruby
begin
  # Take back an RCS message
  data, status_code, headers = api_instance.revoke_rcs_message_with_http_info(revoke_rcs_message_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <RevokeRcsMessageResponse>
rescue ParInfinity::ApiError => e
  puts "Error when calling RCSApi->revoke_rcs_message_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **revoke_rcs_message_request** | [**RevokeRcsMessageRequest**](RevokeRcsMessageRequest.md) |  |  |

### Return type

[**RevokeRcsMessageResponse**](RevokeRcsMessageResponse.md)

### Authorization

[ApiKeyAuth](../README.md#ApiKeyAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## send_rcs_message

> <SendRcsMessageResponse> send_rcs_message(send_rcs_message_request)

Send an RCS message

The API key needs the **rcs** scope and RCS must be active on your account. Your main KYC must be completed.  What to send depends on `message_type`:  - `text`: `message` (up to 3072 characters). - `file`: `media_id` (from **Media**) or `link`, and optionally `thumbnail`. Links must be public and must not redirect. - `card`: `card`, one rich card. - `carousel`: `cards`, 2 to 10 rich cards, and optionally `card_width`. - `template`: `template_id` and its `variables`. Templates are made on **RCS → Templates**.  `suggestions` adds up to 11 buttons below the message (reply, open a link, call, show or share a location, calendar event, copy text). A card has up to 4 of its own.  The answer is `200` also when Google refused the message: check `status` (`sent` or `failed`). `error_code` `404` means that the number cannot be reached by RCS with this agent: send it another way, for example by SMS. `503` in `error_code` means Google was busy and did not take the message.  A message is charged when it is delivered: the text rate of your RCS rate plan for `text`, the rich rate for everything else. If RCS is blocked in your rate plan, the answer is `403`.  A number on your opt-out list for RCS answers `403`. After a user taps **Unsubscribe** in Google Messages, only messages with `traffic_type` `authentication`, `service_request` or `acknowledgement` can be sent to them. 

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

api_instance = ParInfinity::RCSApi.new
send_rcs_message_request = ParInfinity::SendRcsMessageRequest.new({from: 'my-agent', to: '12025550123', message_type: 'text'}) # SendRcsMessageRequest | 

begin
  # Send an RCS message
  result = api_instance.send_rcs_message(send_rcs_message_request)
  p result
rescue ParInfinity::ApiError => e
  puts "Error when calling RCSApi->send_rcs_message: #{e}"
end
```

#### Using the send_rcs_message_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<SendRcsMessageResponse>, Integer, Hash)> send_rcs_message_with_http_info(send_rcs_message_request)

```ruby
begin
  # Send an RCS message
  data, status_code, headers = api_instance.send_rcs_message_with_http_info(send_rcs_message_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <SendRcsMessageResponse>
rescue ParInfinity::ApiError => e
  puts "Error when calling RCSApi->send_rcs_message_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **send_rcs_message_request** | [**SendRcsMessageRequest**](SendRcsMessageRequest.md) |  |  |

### Return type

[**SendRcsMessageResponse**](SendRcsMessageResponse.md)

### Authorization

[ApiKeyAuth](../README.md#ApiKeyAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

