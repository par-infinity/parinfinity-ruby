# ParInfinity::ClientKYC

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | For both Business and Individual | [optional] |
| **kyc_type** | **String** | For both Business and Individual | [optional] |
| **date_submitted** | **String** | For both Business and Individual | [optional] |
| **expiry_date** | **String** | For both Business and Individual | [optional] |
| **first_name** | **String** | For both Business and Individual | [optional] |
| **last_name** | **String** | For both Business and Individual | [optional] |
| **phone_number** | **String** | For both Business and Individual | [optional] |
| **email_id** | **String** | For both Business and Individual | [optional] |
| **personal_tax_id** | **String** | For Individual | [optional] |
| **passport_number** | **String** | For Individual | [optional] |
| **country_residence** | **String** | For both Business and Individual | [optional] |
| **birth_place** | **String** | For both Business and Individual | [optional] |
| **date_of_birth** | **String** | For both Business and Individual | [optional] |
| **company_name** | **String** | For business | [optional] |
| **registration_number** | **String** | For business | [optional] |
| **tax_number** | **String** | For business | [optional] |
| **country_of_incorporation** | **String** | For business | [optional] |
| **company_website** | **String** | For business | [optional] |
| **company_address** | **String** | For business | [optional] |
| **description** | **String** | For business | [optional] |
| **national_id_number** | **String** | For business | [optional] |
| **status** | **String** | For both Business and Individual | [optional] |
| **tax_id** | **String** | Business only. | [optional] |
| **docs** | [**Array&lt;KYCDocument&gt;**](KYCDocument.md) | The uploaded documents. | [optional] |

## Example

```ruby
require 'parinfinity'

instance = ParInfinity::ClientKYC.new(
  id: 2d79c31a-a55c-5bb7-9ea3-eb0e2e26d3ba,
  kyc_type: null,
  date_submitted: 07-02-2025 04:28:59,
  expiry_date: 07-02-2026 04:28:59,
  first_name: first,
  last_name: last,
  phone_number: 123456789,
  email_id: test@test.com,
  personal_tax_id: 9999999,
  passport_number: 8snjnsd83,
  country_residence: USA,
  birth_place: USA,
  date_of_birth: 1998-01-31,
  company_name: Test Company,
  registration_number: APMXXXX,
  tax_number: APMXXXX,
  country_of_incorporation: USA,
  company_website: USA,
  company_address: Floor A Building B City C Country D 11111,
  description: Software Company,
  national_id_number: DASMOXXXX,
  status: Pending,
  tax_id: null,
  docs: null
)
```

