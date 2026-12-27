# ParInfinity::SendWhatsappMessageRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **message_type** | **String** |  |  |
| **from** | **String** | One of your WhatsApp numbers (&#x60;phone_number&#x60;). |  |
| **to** | **String** | The number to send to, with country code. |  |
| **message** | **String** | Text. Required for &#x60;text&#x60;. | [optional] |
| **preview_url** | **Boolean** | &#x60;text&#x60;: show a preview of a link in the text. | [optional][default to true] |
| **longitude** | **String** | &#x60;location&#x60;, or a template with a location header. | [optional] |
| **latitude** | **String** | &#x60;location&#x60;, or a template with a location header. | [optional] |
| **location_name** | **String** |  | [optional] |
| **location_address** | **String** |  | [optional] |
| **media_id** | **String** | ID of a WhatsApp media file saved in the portal. | [optional] |
| **link** | **String** | &#x60;https://&#x60; link to the file, when you do not use &#x60;media_id&#x60;. | [optional] |
| **filename** | **String** | File name shown for a document. | [optional] |
| **template_id** | **String** | Required for &#x60;template&#x60;. | [optional] |
| **header_variable** | **String** |  | [optional] |
| **body_variables** | **String** | Values of the template text, in order, separated by commas. For a template with named variables: in the order the names first appear in the text. | [optional] |
| **url_variable** | **String** |  | [optional] |
| **interactive_id** | **String** | Required for &#x60;interactive&#x60;. | [optional] |
| **replied_by** | **String** | Optional. A name to store with the message. | [optional] |

## Example

```ruby
require 'parinfinity'

instance = ParInfinity::SendWhatsappMessageRequest.new(
  message_type: text,
  from: 15551234567,
  to: 12025550123,
  message: Hello,
  preview_url: null,
  longitude: null,
  latitude: null,
  location_name: null,
  location_address: null,
  media_id: null,
  link: null,
  filename: null,
  template_id: null,
  header_variable: null,
  body_variables: null,
  url_variable: null,
  interactive_id: null,
  replied_by: null
)
```

