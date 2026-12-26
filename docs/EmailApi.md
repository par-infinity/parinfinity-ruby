# ParInfinity::EmailApi

All URIs are relative to *https://api.par-infinity.com/api/v1*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**send_email**](EmailApi.md#send_email) | **POST** /mail/send/ | Send an email |


## send_email

> <SendEmailResponse> send_email(send_email_request)

Send an email

Send one email from a mailbox of your account. The API key needs the **mail** scope, and your main KYC must be completed.  - `from` is a mailbox saved under **Mail → Settings**. - Up to 20 recipients in total (`to`, `cc` and `bcc`), and 200 emails per account per day (UTC). - Addresses that opted out of your emails are left out. If every `to` address opted out, nothing is sent. - Attachments: up to 10 files, 20 MB together. Give a Media Center ID, or an `https://` link on a public   address and the standard port. Redirects are not followed. - `server_id` is the ID of the email in your mail logs. \"Email Sent\" means the mail server accepted the email,   not that it was delivered. 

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

api_instance = ParInfinity::EmailApi.new
send_email_request = ParInfinity::SendEmailRequest.new({from: 'from_example', to: ['to_example'], message: 'message_example', message_type: 'text'}) # SendEmailRequest | 

begin
  # Send an email
  result = api_instance.send_email(send_email_request)
  p result
rescue ParInfinity::ApiError => e
  puts "Error when calling EmailApi->send_email: #{e}"
end
```

#### Using the send_email_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<SendEmailResponse>, Integer, Hash)> send_email_with_http_info(send_email_request)

```ruby
begin
  # Send an email
  data, status_code, headers = api_instance.send_email_with_http_info(send_email_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <SendEmailResponse>
rescue ParInfinity::ApiError => e
  puts "Error when calling EmailApi->send_email_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **send_email_request** | [**SendEmailRequest**](SendEmailRequest.md) |  |  |

### Return type

[**SendEmailResponse**](SendEmailResponse.md)

### Authorization

[ApiKeyAuth](../README.md#ApiKeyAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

