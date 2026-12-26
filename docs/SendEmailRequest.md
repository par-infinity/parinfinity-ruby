# ParInfinity::SendEmailRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **from** | **String** | A mailbox of your account. |  |
| **to** | **Array&lt;String&gt;** | Main recipients. &#x60;to&#x60;, &#x60;cc&#x60; and &#x60;bcc&#x60; together may have at most 20 addresses. |  |
| **cc** | **Array&lt;String&gt;** | Optional. Copy recipients, visible to everyone who gets the email. | [optional] |
| **bcc** | **Array&lt;String&gt;** | Optional. Copy recipients the others do not see. | [optional] |
| **subject** | **String** |  | [optional][default to &#39;No Subject&#39;] |
| **message** | **String** | The body of the email, as plain text or HTML (see &#x60;message_type&#x60;). |  |
| **message_type** | **String** | &#x60;text&#x60;: &#x60;message&#x60; is sent as plain text. &#x60;html&#x60;: &#x60;message&#x60; is sent as HTML. |  |
| **attachments** | **Array&lt;String&gt;** | Media Center IDs or &#x60;https://&#x60; links. | [optional] |
| **file_names** | **Array&lt;String&gt;** | Optional. One name for each attachment, in the same order. | [optional] |

## Example

```ruby
require 'parinfinity'

instance = ParInfinity::SendEmailRequest.new(
  from: null,
  to: null,
  cc: null,
  bcc: null,
  subject: null,
  message: null,
  message_type: null,
  attachments: null,
  file_names: null
)
```

