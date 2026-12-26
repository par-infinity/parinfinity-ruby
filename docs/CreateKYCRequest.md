# ParInfinity::CreateKYCRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **kyc_type** | **String** |  |  |
| **first_name** | **String** |  |  |
| **last_name** | **String** |  |  |
| **phone_number** | **String** |  |  |
| **email_id** | **String** |  |  |
| **personal_tax_id** | **String** | Required for &#x60;individual&#x60;. | [optional] |
| **passport_number** | **String** | Required for &#x60;individual&#x60;. | [optional] |
| **country_residence** | **String** | Required for &#x60;individual&#x60;. Country name. | [optional] |
| **birth_place** | **String** | Country name. |  |
| **date_of_birth** | **String** | YYYY-MM-DD |  |
| **company_name** | **String** | Required for &#x60;business&#x60;. | [optional] |
| **registration_number** | **String** | Required for &#x60;business&#x60;. | [optional] |
| **tax_number** | **String** | Required for &#x60;business&#x60;. | [optional] |
| **country_of_incorporation** | **String** | Required for &#x60;business&#x60;. Country name. | [optional] |
| **company_website** | **String** | Optional, &#x60;business&#x60; only. | [optional] |
| **company_address** | **String** | Required for &#x60;business&#x60;. | [optional] |
| **description** | **String** | Optional, &#x60;business&#x60; only. | [optional] |
| **tax_id** | **String** | Required for &#x60;business&#x60;. | [optional] |
| **national_id_number** | **String** | Required for &#x60;business&#x60;. | [optional] |

## Example

```ruby
require 'parinfinity'

instance = ParInfinity::CreateKYCRequest.new(
  kyc_type: null,
  first_name: first,
  last_name: last,
  phone_number: 15553192312,
  email_id: test@test.com,
  personal_tax_id: ABCSXXXXX,
  passport_number: ABCSXXXXX,
  country_residence: USA,
  birth_place: USA,
  date_of_birth: 1990-12-31,
  company_name: Test company,
  registration_number: XNOAXXXXXX,
  tax_number: DNAPMXXXXX,
  country_of_incorporation: USA,
  company_website: www.test.com,
  company_address: Floor A Building B City C Country D 11111,
  description: Software Company,
  tax_id: SFFSDFXXX,
  national_id_number: VMAXXXX
)
```

