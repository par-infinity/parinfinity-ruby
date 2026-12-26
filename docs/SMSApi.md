# ParInfinity::SMSApi

All URIs are relative to *https://api.par-infinity.com/api/v1*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**send3_cx**](SMSApi.md#send3_cx) | **POST** /sms/3cx/ | 3CX SMS provider |
| [**send_sms**](SMSApi.md#send_sms) | **POST** /sms/send/ | Send a SMS |
| [**send_sms_batch**](SMSApi.md#send_sms_batch) | **POST** /sms/send/batch/ | Send Bulk SMS |
| [**sms_status**](SMSApi.md#sms_status) | **GET** /sms/status/ | SMS Status |


## send3_cx

> <Send3CXResponse> send3_cx(send3_cx_request)

3CX SMS provider

The SMS provider URL for 3CX. In 3CX add an SMS provider of type \"generic\" with the URL `https://api.par-infinity.com/api/v1/sms/3cx/` and your API key as the Bearer token. 3CX then sends your users' outgoing SMS here. To send SMS from your own systems, use **Send a SMS** (`/sms/send`).  - `from` must be one of your numbers whose SMS forwarding is **Webhook → 3CX webhook URL**. That number's   incoming SMS go to the same 3CX URL. - The message goes out through your account's **2-way SMS account**; billing is that SMS account's. - Long text is sent as one concatenated SMS with one `id`: up to 765 GSM characters, or 335 when any character   is Unicode (UCS-2). Longer text is refused. MMS (`media_urls`, `subject`) is not supported. - Delivery reports (`message.sent`, `message.finalized`) are sent to the number's 3CX webhook URL.  **Setup** 1. In 3CX add an SMS provider of type \"generic\": URL `https://api.par-infinity.com/api/v1/sms/3cx/`, your API    key (with the `sms` scope) as the Bearer token. Copy the **webhook URL** 3CX shows for it. 2. In the portal open **Numbers**, edit the number's settings: **Send SMS to** = Webhook, target **3CX webhook    URL**, and paste that 3CX webhook URL (https). 3. In 3CX assign the number (E.164 with `+`, e.g. `+12025550100`) to the users or queues that send and receive SMS.  Numbers are always sent to 3CX as E.164 with `+`. 3CX keeps a separate chat per number format, so type destinations in 3CX with `+` (e.g. `+12025550123`) to keep replies in the same chat.  **Events POSTed to the 3CX webhook URL** (JSON, `User-Agent: telcos-webhook-sender/1`). `data.id` is stable, so a retried event has the same id. - `message.received`: an SMS received on the number (long SMS joined; `payload.parts` = number of parts). - `message.sent`: the operator accepted your message (`payload.to[0].status` = `sent`). - `message.finalized`: the final result, `payload.to[0].status` = `delivered`, `delivery_failed` (receipt   UNDELIV, EXPIRED, REJECTD, DELETED or UNKNOWN) or `sending_failed` (refused when it was submitted).   Intermediate receipts (ENROUTE, ACCEPTD) are not sent.  ```json {\"data\": {\"event_type\": \"message.received\", \"id\": \"5f0c…\", \"occurred_at\": \"2026-12-18T10:15:02.000Z\",   \"record_type\": \"event\",   \"payload\": {\"id\": \"0dedc2c0-…\", \"direction\": \"inbound\", \"type\": \"SMS\",     \"from\": {\"phone_number\": \"+12025550123\"}, \"to\": [{\"phone_number\": \"+12025550100\"}],     \"text\": \"Hello\", \"received_at\": \"2026-12-18T10:15:01.000Z\", \"parts\": 1}},  \"meta\": {}} ``` 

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

api_instance = ParInfinity::SMSApi.new
send3_cx_request = ParInfinity::Send3CXRequest.new({from: '+12025550100', to: nil, text: 'Hello from our team'}) # Send3CXRequest | 

begin
  # 3CX SMS provider
  result = api_instance.send3_cx(send3_cx_request)
  p result
rescue ParInfinity::ApiError => e
  puts "Error when calling SMSApi->send3_cx: #{e}"
end
```

#### Using the send3_cx_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Send3CXResponse>, Integer, Hash)> send3_cx_with_http_info(send3_cx_request)

```ruby
begin
  # 3CX SMS provider
  data, status_code, headers = api_instance.send3_cx_with_http_info(send3_cx_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Send3CXResponse>
rescue ParInfinity::ApiError => e
  puts "Error when calling SMSApi->send3_cx_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **send3_cx_request** | [**Send3CXRequest**](Send3CXRequest.md) |  |  |

### Return type

[**Send3CXResponse**](Send3CXResponse.md)

### Authorization

[ApiKeyAuth](../README.md#ApiKeyAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## send_sms

> <SmsSendResponse> send_sms(sms_send)

Send a SMS

Send an SMS to any number in the world.  **Encoding:** GSM 03.38 text is sent as is. Any other character (for example Arabic, Hindi or emoji) sends the whole message as Unicode (UCS-2), so a part holds fewer characters.  **Sender ID by country:** you can save a sender ID per country in the portal (**SMS → Sender IDs**). It is used when `from` is left out; if none is saved for the country of the number, the answer is `422`.  **Long messages:** a long message is delivered as one joined SMS and charged per part: over 160 GSM characters, each part holds 153; over 70 Unicode characters, each part holds 67. For a message longer than 159 characters `origination_message_id` is a list with one ID per joined SMS (each has up to 5 parts). If only some of them could be sent, the answer is an error with the IDs already sent in `origination_message_id`.  `pe_id` and `template_id` are optional. Send them together; they are passed to the operator with the message. PAR Infinity does not offer domestic SMS service in India.  **Delivery reports:** if the SMS account (`bind_name`) has an **HTTP DLR URL**, an `sms_status` event is POSTed there for this message: `sent` when the operator accepts it, then `delivered` or `failed`. `message_id` in the event is the `origination_message_id` of this response. Set the URL and its auth token on the SMS account (**HTTP DLR URL**, **HTTP DLR auth**). See **Webhooks → sms_status**. 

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

api_instance = ParInfinity::SMSApi.new
sms_send = ParInfinity::SmsSend.new({to: '123456789', message: 'This is a test message', bind_name: 'bind1'}) # SmsSend | 

begin
  # Send a SMS
  result = api_instance.send_sms(sms_send)
  p result
rescue ParInfinity::ApiError => e
  puts "Error when calling SMSApi->send_sms: #{e}"
end
```

#### Using the send_sms_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<SmsSendResponse>, Integer, Hash)> send_sms_with_http_info(sms_send)

```ruby
begin
  # Send a SMS
  data, status_code, headers = api_instance.send_sms_with_http_info(sms_send)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <SmsSendResponse>
rescue ParInfinity::ApiError => e
  puts "Error when calling SMSApi->send_sms_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **sms_send** | [**SmsSend**](SmsSend.md) |  |  |

### Return type

[**SmsSendResponse**](SmsSendResponse.md)

### Authorization

[ApiKeyAuth](../README.md#ApiKeyAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## send_sms_batch

> <SmsSendResponseBatch> send_sms_batch(sms_send_batch)

Send Bulk SMS

Send an SMS to multiple numbers. The messages are queued and sent at the SMS account's throughput; the response returns a `batch_id`.  **Sender ID by country:** you can save a sender ID per country in the portal (**SMS → Sender IDs**). Send `sender_by_country: true` to use them, with `from` for the other countries. Without `from`, every number needs a saved sender ID, else the answer is `422` and nothing is sent.  `pe_id` and `template_id` are optional. Send them together; they are sent with every message. PAR Infinity does not offer domestic SMS service in India.  **Delivery reports:** if the SMS account (`bind_name`) has an **HTTP DLR URL**, `sms_status` events are POSTed there with this `batch_id`, `campaign_name` and the number (`to`): one `sent` or `failed` per number when it is submitted, then `delivered` or `failed` for each message part (`part` of `parts`; a long message has one event per part). See **Webhooks → sms_status**. 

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

api_instance = ParInfinity::SMSApi.new
sms_send_batch = ParInfinity::SmsSendBatch.new({phone_numbers: ["15551231241", "155512846124", "15551246192"], message: 'This is a test message', bind_name: 'bind1', campaign_name: 'Test Campaign'}) # SmsSendBatch | 

begin
  # Send Bulk SMS
  result = api_instance.send_sms_batch(sms_send_batch)
  p result
rescue ParInfinity::ApiError => e
  puts "Error when calling SMSApi->send_sms_batch: #{e}"
end
```

#### Using the send_sms_batch_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<SmsSendResponseBatch>, Integer, Hash)> send_sms_batch_with_http_info(sms_send_batch)

```ruby
begin
  # Send Bulk SMS
  data, status_code, headers = api_instance.send_sms_batch_with_http_info(sms_send_batch)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <SmsSendResponseBatch>
rescue ParInfinity::ApiError => e
  puts "Error when calling SMSApi->send_sms_batch_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **sms_send_batch** | [**SmsSendBatch**](SmsSendBatch.md) |  |  |

### Return type

[**SmsSendResponseBatch**](SmsSendResponseBatch.md)

### Authorization

[ApiKeyAuth](../README.md#ApiKeyAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## sms_status

> <SmsStatusResponse> sms_status(message_id, date)

SMS Status

The delivery status of messages you sent, by the `origination_message_id` that `POST /sms/send` returned (a long message returns a list, one ID per joined SMS of up to 5 parts). Up to 10 IDs per request, all sent on the same UTC day given in `date`. IDs not found for your account on that day are listed in `not_found` (a message can take a few seconds to appear). 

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

api_instance = ParInfinity::SMSApi.new
message_id = 'a1b2c3d4-e5f6-7890-abcd-ef1234567890' # String | One message ID, or up to 10 separated by commas.
date = '06-12-2026' # String | The UTC day the message was sent, DD-MM-YYYY.

begin
  # SMS Status
  result = api_instance.sms_status(message_id, date)
  p result
rescue ParInfinity::ApiError => e
  puts "Error when calling SMSApi->sms_status: #{e}"
end
```

#### Using the sms_status_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<SmsStatusResponse>, Integer, Hash)> sms_status_with_http_info(message_id, date)

```ruby
begin
  # SMS Status
  data, status_code, headers = api_instance.sms_status_with_http_info(message_id, date)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <SmsStatusResponse>
rescue ParInfinity::ApiError => e
  puts "Error when calling SMSApi->sms_status_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **message_id** | **String** | One message ID, or up to 10 separated by commas. |  |
| **date** | **String** | The UTC day the message was sent, DD-MM-YYYY. |  |

### Return type

[**SmsStatusResponse**](SmsStatusResponse.md)

### Authorization

[ApiKeyAuth](../README.md#ApiKeyAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

