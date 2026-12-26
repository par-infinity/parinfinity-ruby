# ParInfinity::FlowApi

All URIs are relative to *https://api.par-infinity.com/api/v1*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**execute_flow**](FlowApi.md#execute_flow) | **POST** /flow/{flow_id}/ | Start a flow |


## execute_flow

> <ExecuteFlowResponse> execute_flow(flow_id, request_body)

Start a flow

Start one of your flows. The JSON object you send becomes the flow's variables. The flow runs in the background: the answer says that it was started, not that it finished. The API key needs the **flow_builder** scope, and your main KYC must be completed.  A flow that is switched off answers `200` with `status` `disabled` and is not started. 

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

api_instance = ParInfinity::FlowApi.new
flow_id = 'flow_id_example' # String | The flow's ID: the last part of the URL shown in the flow builder
request_body = { key: 3.56} # Hash<String, Object> | 

begin
  # Start a flow
  result = api_instance.execute_flow(flow_id, request_body)
  p result
rescue ParInfinity::ApiError => e
  puts "Error when calling FlowApi->execute_flow: #{e}"
end
```

#### Using the execute_flow_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ExecuteFlowResponse>, Integer, Hash)> execute_flow_with_http_info(flow_id, request_body)

```ruby
begin
  # Start a flow
  data, status_code, headers = api_instance.execute_flow_with_http_info(flow_id, request_body)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ExecuteFlowResponse>
rescue ParInfinity::ApiError => e
  puts "Error when calling FlowApi->execute_flow_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **flow_id** | **String** | The flow&#39;s ID: the last part of the URL shown in the flow builder |  |
| **request_body** | [**Hash&lt;String, Object&gt;**](Object.md) |  |  |

### Return type

[**ExecuteFlowResponse**](ExecuteFlowResponse.md)

### Authorization

[ApiKeyAuth](../README.md#ApiKeyAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

