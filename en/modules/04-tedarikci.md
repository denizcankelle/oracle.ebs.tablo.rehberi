# Suppliers and Payment Setup

[← Home](../README.md) · [Türkçe](../../moduller/04-tedarikci.md) · 14 tables

| Table | Description |
|---|---|
| [`AP_SUPPLIERS`](#ap_suppliers) | Suppliers (release 12 and later) |
| [`AP_SUPPLIER_SITES_ALL`](#ap_supplier_sites_all) | Supplier sites |
| [`AP_SUPPLIER_CONTACTS`](#ap_supplier_contacts) | Supplier contacts |
| [`PO_VENDORS`](#po_vendors) | Suppliers of release 11i (a view in release 12) |
| [`PO_VENDOR_SITES_ALL`](#po_vendor_sites_all) | Supplier sites of release 11i (a view in release 12) |
| [`PO_VENDOR_CONTACTS`](#po_vendor_contacts) | Supplier contacts of release 11i |
| [`IBY_EXTERNAL_PAYEES_ALL`](#iby_external_payees_all) | External payees |
| [`IBY_EXT_BANK_ACCOUNTS`](#iby_ext_bank_accounts) | Bank accounts of suppliers and customers |
| [`IBY_PMT_INSTR_USES_ALL`](#iby_pmt_instr_uses_all) | Assignment of bank accounts to payees |
| [`IBY_ACCOUNT_OWNERS`](#iby_account_owners) | Bank account owners |
| [`IBY_EXT_PARTY_PMT_MTHDS`](#iby_ext_party_pmt_mthds) | Payment methods of a payee |
| [`IBY_PAYMENTS_ALL`](#iby_payments_all) | Payments created (Payments module) |
| [`IBY_DOCS_PAYABLE_ALL`](#iby_docs_payable_all) | Documents payable |
| [`IBY_PAY_SERVICE_REQUESTS`](#iby_pay_service_requests) | Payment process requests |

## AP_SUPPLIERS

Suppliers (release 12 and later)

> Fields seen in queries, without a description: `ALLOW_SUBSTITUTE_RECEIPTS_FLAG`, `ALLOW_UNORDERED_RECEIPTS_FLAG`, `DAYS_EARLY_RECEIPT_ALLOWED`, `DAYS_LATE_RECEIPT_ALLOWED`, `ENFORCE_SHIP_TO_LOCATION_CODE`, `EXCLUDE_FREIGHT_FROM_DISCOUNT`, `INVOICE_AMOUNT_LIMIT`, `MIN_ORDER_AMOUNT`, `ORGANIZATION_TYPE_LOOKUP_CODE`, `PRICE_TOLERANCE`, `PURCHASING_HOLD_REASON`, `QTY_RCV_EXCEPTION_CODE`, `QTY_RCV_TOLERANCE`, `RECEIPT_DAYS_EXCEPTION_CODE`, `SMALL_BUSINESS_FLAG`, `TAX_REPORTING_NAME`, `TCA_SYNC_NUM_1099`, `TCA_SYNC_VAT_REG_NUM`, `TCA_SYNC_VENDOR_NAME`

**Primary key:** `VENDOR_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `VENDOR_ID` | NUMBER |  | Vendor |
| `VENDOR_NAME` | VARCHAR2 |  | Vendor name |
| `VAT_REGISTRATION_NUM` | VARCHAR2 |  | VAT registration number |
| `VENDOR_TYPE_LOOKUP_CODE` | VARCHAR2 |  | Vendor type |
| `PARTY_ID` | NUMBER |  | Party |
| `END_DATE_ACTIVE` | DATE |  | End date active |
| `NUM_1099` | VARCHAR2 |  | Taxpayer ID (1099) |
| `PAYMENT_CURRENCY_CODE` | VARCHAR2 |  | Payment currency |
| `ENABLED_FLAG` | VARCHAR2 |  | Enabled flag |
| `TERMS_ID` | NUMBER |  | Payment terms (payables) |
| `VENDOR_NAME_ALT` | VARCHAR2 |  | Vendor name (alternate) |
| `EMPLOYEE_ID` | NUMBER |  | Employee |
| `PAY_DATE_BASIS_LOOKUP_CODE` | VARCHAR2 |  | Pay date basis |
| `START_DATE_ACTIVE` | DATE |  | Start date active |
| `TERMS_DATE_BASIS` | VARCHAR2 |  | Terms date basis |
| `ALLOW_AWT_FLAG` | VARCHAR2 |  | Allow withholding tax flag |
| `FEDERAL_REPORTABLE_FLAG` | VARCHAR2 |  | Federal reportable flag |
| `INSPECTION_REQUIRED_FLAG` | VARCHAR2 |  | Inspection required flag |
| `INVOICE_CURRENCY_CODE` | VARCHAR2 |  | Invoice currency |
| `MATCH_OPTION` | VARCHAR2 |  | Invoice match option (order, receipt) |
| `RECEIPT_REQUIRED_FLAG` | VARCHAR2 |  | Receipt required flag |
| `RECEIVING_ROUTING_ID` | NUMBER |  | Receiving routing |
| `TYPE_1099` | VARCHAR2 |  | Tax reporting type (1099) |
| `VAT_CODE` | VARCHAR2 |  | Tax code (11i) |
| `BANK_ACCOUNT_NUM` | VARCHAR2 |  | Bank account number |
| `CUSTOMER_NUM` | VARCHAR2 |  | Customer number (statement) |
| `HOLD_ALL_PAYMENTS_FLAG` | VARCHAR2 |  | Hold all payments flag |
| `HOLD_FLAG` | VARCHAR2 |  | Hold flag |
| `INDIVIDUAL_1099` | VARCHAR2 |  | Taxpayer ID of an individual |
| `OFFSET_TAX_FLAG` | VARCHAR2 |  | Offset tax flag |
| `ONE_TIME_FLAG` | VARCHAR2 |  | One time flag |
| `STATE_REPORTABLE_FLAG` | VARCHAR2 |  | State reportable flag |
| `AUTO_TAX_CALC_FLAG` | VARCHAR2 |  | Auto tax calculation flag |
| `AWT_GROUP_ID` | NUMBER |  | Withholding tax group |
| `HOLD_UNMATCHED_INVOICES_FLAG` | VARCHAR2 |  | Hold unmatched invoices flag |
| `PARENT_VENDOR_ID` | NUMBER |  | Parent vendor |
| `PAY_AWT_GROUP_ID` | NUMBER |  | Payment withholding tax group |
| `PAY_GROUP_LOOKUP_CODE` | VARCHAR2 |  | Payment group |
| `SEGMENT1` | VARCHAR2 |  | Supplier number |
| `CREATED_BY` | NUMBER |  | Created by |
| `CREATION_DATE` | DATE |  | Creation date |
| `LAST_UPDATED_BY` | NUMBER |  | Last updated by |
| `LAST_UPDATE_DATE` | DATE |  | Last update date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PARTY_ID` | [`HZ_PARTIES`](06-musteri.md#hz_parties) | matches PARTY_ID |
| `PAYMENT_CURRENCY_CODE` | [`FND_CURRENCIES`](21-kurulus.md#fnd_currencies) | matches CURRENCY_CODE |
| `TERMS_ID` | [`AP_TERMS_TL`](03-borclar.md#ap_terms_tl) | matches TERM_ID |
| `EMPLOYEE_ID` | [`PER_ALL_PEOPLE_F`](20-insan-kaynaklari.md#per_all_people_f) | matches PERSON_ID |
| `INVOICE_CURRENCY_CODE` | [`FND_CURRENCIES`](21-kurulus.md#fnd_currencies) | matches CURRENCY_CODE |

## AP_SUPPLIER_SITES_ALL

Supplier sites

> Holds all operating units together: filter on `ORG_ID`.

> Fields seen in queries, without a description: `ALWAYS_TAKE_DISC_FLAG`, `AP_TAX_ROUNDING_RULE`, `CREATE_DEBIT_MEMO_FLAG`, `FOB_LOOKUP_CODE`, `FREIGHT_TERMS_LOOKUP_CODE`, `PAY_ON_RECEIPT_SUMMARY_CODE`, `PRIMARY_PAY_SITE_FLAG`, `SHIPPING_CONTROL`

**Primary key:** `VENDOR_SITE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `VENDOR_SITE_ID` | NUMBER |  | Vendor site |
| `VENDOR_SITE_CODE` | VARCHAR2 |  | Vendor site code |
| `VENDOR_ID` | NUMBER |  | Vendor |
| `ADDRESS_LINE1` | VARCHAR2 |  | Address, line 1 |
| `ADDRESS_LINE2` | VARCHAR2 |  | Address, line 2 |
| `ORG_ID` | NUMBER |  | Operating unit (org_id) |
| `COUNTRY` | VARCHAR2 |  | Country |
| `CITY` | VARCHAR2 |  | City |
| `ADDRESS_LINE3` | VARCHAR2 |  | Address, line 3 |
| `STATE` | VARCHAR2 |  | State |
| `ZIP` | VARCHAR2 |  | ZIP code |
| `INACTIVE_DATE` | DATE |  | Inactive date |
| `PAY_SITE_FLAG` | VARCHAR2 |  | Payment site flag |
| `PURCHASING_SITE_FLAG` | VARCHAR2 |  | Purchasing site flag |
| `VENDOR_SITE_CODE_ALT` | VARCHAR2 |  | Vendor site code (alternate) |
| `PAY_GROUP_LOOKUP_CODE` | VARCHAR2 |  | Payment group |
| `RFQ_ONLY_SITE_FLAG` | VARCHAR2 |  | RFQ only site flag |
| `TERMS_ID` | NUMBER |  | Payment terms (payables) |
| `ACCTS_PAY_CODE_COMBINATION_ID` | NUMBER |  | Payables liability account |
| `HOLD_ALL_PAYMENTS_FLAG` | VARCHAR2 |  | Hold all payments flag |
| `PREPAY_CODE_COMBINATION_ID` | NUMBER |  | Prepayment account |
| `VAT_REGISTRATION_NUM` | VARCHAR2 |  | VAT registration number |
| `ALLOW_AWT_FLAG` | VARCHAR2 |  | Allow withholding tax flag |
| `AREA_CODE` | VARCHAR2 |  | Phone area code |
| `AWT_GROUP_ID` | NUMBER |  | Withholding tax group |
| `COUNTY` | VARCHAR2 |  | County |
| `FAX` | VARCHAR2 |  | Fax |
| `FAX_AREA_CODE` | VARCHAR2 |  | Fax area code |
| `FUTURE_DATED_PAYMENT_CCID` | NUMBER |  | Future dated payment account |
| `PARTY_SITE_ID` | NUMBER |  | Party site |
| `PCARD_SITE_FLAG` | VARCHAR2 |  | Purchasing card site flag |
| `PHONE` | VARCHAR2 |  | Phone |
| `PROVINCE` | VARCHAR2 |  | Province |
| `BILL_TO_LOCATION_ID` | NUMBER |  | Bill-to location |
| `DISTRIBUTION_SET_ID` | NUMBER |  | Distribution set |
| `EMAIL_ADDRESS` | VARCHAR2 |  | Email address |
| `INVOICE_CURRENCY_CODE` | VARCHAR2 |  | Invoice currency |
| `PAYMENT_CURRENCY_CODE` | VARCHAR2 |  | Payment currency |
| `PAY_DATE_BASIS_LOOKUP_CODE` | VARCHAR2 |  | Pay date basis |
| `SHIP_TO_LOCATION_ID` | NUMBER |  | Ship to location |
| `SUPPLIER_NOTIF_METHOD` | VARCHAR2 |  | Supplier notif method |
| `TERMS_DATE_BASIS` | VARCHAR2 |  | Terms date basis |
| `ADDRESS_LINE4` | VARCHAR2 |  | Address, line 4 |
| `AUTO_TAX_CALC_FLAG` | VARCHAR2 |  | Auto tax calculation flag |
| `HOLD_FUTURE_PAYMENTS_FLAG` | VARCHAR2 |  | Hold future payments flag |
| `MATCH_OPTION` | VARCHAR2 |  | Invoice match option (order, receipt) |
| `PAY_ON_CODE` | VARCHAR2 |  | Automatic invoicing condition |
| `TAX_REPORTING_SITE_FLAG` | VARCHAR2 |  | Tax reporting site flag |
| `VAT_CODE` | VARCHAR2 |  | Tax code (11i) |
| `AMOUNT_INCLUDES_TAX_FLAG` | VARCHAR2 |  | Amount includes tax flag |
| `HOLD_UNMATCHED_INVOICES_FLAG` | VARCHAR2 |  | Hold unmatched invoices flag |
| `LOCATION_ID` | NUMBER |  | Location |
| `OFFSET_TAX_FLAG` | VARCHAR2 |  | Offset tax flag |
| `PAYMENT_PRIORITY` | NUMBER |  | Payment priority |
| `PAY_AWT_GROUP_ID` | NUMBER |  | Payment withholding tax group |
| `CREATED_BY` | NUMBER |  | Created by |
| `CREATION_DATE` | DATE |  | Creation date |
| `LAST_UPDATED_BY` | NUMBER |  | Last updated by |
| `LAST_UPDATE_DATE` | DATE |  | Last update date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `VENDOR_ID` | [`AP_SUPPLIERS`](#ap_suppliers) | matches VENDOR_ID |
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | matches ORGANIZATION_ID |
| `TERMS_ID` | [`AP_TERMS_TL`](03-borclar.md#ap_terms_tl) | matches TERM_ID |
| `ACCTS_PAY_CODE_COMBINATION_ID` | [`GL_CODE_COMBINATIONS`](01-genel-muhasebe.md#gl_code_combinations) | matches CODE_COMBINATION_ID |
| `PARTY_SITE_ID` | [`HZ_PARTY_SITES`](06-musteri.md#hz_party_sites) | matches PARTY_SITE_ID |
| `INVOICE_CURRENCY_CODE` | [`FND_CURRENCIES`](21-kurulus.md#fnd_currencies) | matches CURRENCY_CODE |
| `PAYMENT_CURRENCY_CODE` | [`FND_CURRENCIES`](21-kurulus.md#fnd_currencies) | matches CURRENCY_CODE |
| `SHIP_TO_LOCATION_ID` | [`HR_LOCATIONS_ALL`](21-kurulus.md#hr_locations_all) | matches LOCATION_ID |

## AP_SUPPLIER_CONTACTS

Supplier contacts

> Fields seen in queries, without a description: `PARTY`

**Primary key:** `VENDOR_CONTACT_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `VENDOR_CONTACT_ID` | NUMBER |  | Vendor contact * |
| `PER_PARTY_ID` | NUMBER |  | Party ID of the contact person |
| `RELATIONSHIP_ID` | NUMBER |  | Relationship |
| `VENDOR_SITE_ID` | NUMBER |  | Vendor site * |
| `ORG_PARTY_SITE_ID` | NUMBER |  | Party site of the supplier * |
| `INACTIVE_DATE` | DATE |  | Inactive date * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `VENDOR_SITE_ID` | [`AP_SUPPLIER_SITES_ALL`](#ap_supplier_sites_all) | matches VENDOR_SITE_ID |

## PO_VENDORS

Suppliers of release 11i (a view in release 12)

> In release 12 the records are in `AP_SUPPLIERS`; this name is kept for backward compatibility.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `VENDOR_NAME` | VARCHAR2 |  | Vendor name |
| `VENDOR_ID` | NUMBER |  | Vendor |
| `VENDOR_TYPE_LOOKUP_CODE` | VARCHAR2 |  | Vendor type |
| `PAY_GROUP_LOOKUP_CODE` | VARCHAR2 |  | Payment group |
| `CUSTOMER_NUM` | VARCHAR2 |  | Customer number (statement) |
| `EMPLOYEE_ID` | NUMBER |  | Employee |
| `END_DATE_ACTIVE` | DATE |  | End date active |
| `NUM_1099` | VARCHAR2 |  | Taxpayer ID (1099) |
| `PARENT_VENDOR_ID` | NUMBER |  | Parent vendor |
| `PARTY_ID` | NUMBER |  | Party |
| `TERMS_ID` | NUMBER |  | Payment terms (payables) |
| `TYPE_1099` | VARCHAR2 |  | Tax reporting type (1099) |
| `VAT_CODE` | VARCHAR2 |  | Tax code (11i) |
| `VAT_REGISTRATION_NUM` | VARCHAR2 |  | VAT registration number |
| `SEGMENT1` | VARCHAR2 |  | Supplier number |
| `CREATION_DATE` | DATE |  | Creation date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `VENDOR_ID` | [`AP_SUPPLIERS`](#ap_suppliers) | matches VENDOR_ID |
| `EMPLOYEE_ID` | [`PER_ALL_PEOPLE_F`](20-insan-kaynaklari.md#per_all_people_f) | matches PERSON_ID |
| `PARTY_ID` | [`HZ_PARTIES`](06-musteri.md#hz_parties) | matches PARTY_ID |
| `TERMS_ID` | [`AP_TERMS_TL`](03-borclar.md#ap_terms_tl) | matches TERM_ID |

## PO_VENDOR_SITES_ALL

Supplier sites of release 11i (a view in release 12)

> In release 12 the records are in `AP_SUPPLIER_SITES_ALL`; this name is kept for backward compatibility.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `VENDOR_SITE_CODE` | VARCHAR2 |  | Vendor site code |
| `VENDOR_SITE_ID` | NUMBER |  | Vendor site |
| `VENDOR_ID` | NUMBER |  | Vendor |
| `ADDRESS_LINE1` | VARCHAR2 |  | Address, line 1 |
| `CITY` | VARCHAR2 |  | City |
| `STATE` | VARCHAR2 |  | State |
| `ZIP` | VARCHAR2 |  | ZIP code |
| `ADDRESS_LINE2` | VARCHAR2 |  | Address, line 2 |
| `ADDRESS_LINE3` | VARCHAR2 |  | Address, line 3 |
| `ADDRESS_LINE4` | VARCHAR2 |  | Address, line 4 |
| `AREA_CODE` | VARCHAR2 |  | Phone area code |
| `COUNTRY` | VARCHAR2 |  | Country |
| `COUNTY` | VARCHAR2 |  | County |
| `EMAIL_ADDRESS` | VARCHAR2 |  | Email address |
| `FAX` | VARCHAR2 |  | Fax |
| `FAX_AREA_CODE` | VARCHAR2 |  | Fax area code |
| `PAY_SITE_FLAG` | VARCHAR2 |  | Payment site flag |
| `PHONE` | VARCHAR2 |  | Phone |
| `PROVINCE` | VARCHAR2 |  | Province |
| `PURCHASING_SITE_FLAG` | VARCHAR2 |  | Purchasing site flag |
| `SUPPLIER_NOTIF_METHOD` | VARCHAR2 |  | Supplier notif method |
| `CREATION_DATE` | DATE |  | Creation date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `VENDOR_SITE_ID` | [`AP_SUPPLIER_SITES_ALL`](#ap_supplier_sites_all) | matches VENDOR_SITE_ID |
| `VENDOR_ID` | [`AP_SUPPLIERS`](#ap_suppliers) | matches VENDOR_ID |

## PO_VENDOR_CONTACTS

Supplier contacts of release 11i

> In release 12 the records are in `AP_SUPPLIER_CONTACTS`; this name is kept for backward compatibility.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `FIRST_NAME` | VARCHAR2 |  | First name |
| `LAST_NAME` | VARCHAR2 |  | Last name |
| `EMAIL_ADDRESS` | VARCHAR2 |  | Email address |
| `PHONE` | VARCHAR2 |  | Phone |
| `VENDOR_SITE_ID` | NUMBER |  | Vendor site |
| `AREA_CODE` | VARCHAR2 |  | Phone area code |
| `INACTIVE_DATE` | DATE |  | Inactive date |
| `MIDDLE_NAME` | VARCHAR2 |  | Middle name |
| `VENDOR_CONTACT_ID` | NUMBER |  | Vendor contact |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `VENDOR_SITE_ID` | [`AP_SUPPLIER_SITES_ALL`](#ap_supplier_sites_all) | matches VENDOR_SITE_ID |
| `VENDOR_CONTACT_ID` | [`AP_SUPPLIER_CONTACTS`](#ap_supplier_contacts) | matches VENDOR_CONTACT_ID |

## IBY_EXTERNAL_PAYEES_ALL

External payees

> Holds all operating units together: filter on `ORG_ID`.

**Primary key:** `EXT_PAYEE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `EXT_PAYEE_ID` | NUMBER |  | External payee |
| `SUPPLIER_SITE_ID` | NUMBER |  | Supplier site |
| `PAYEE_PARTY_ID` | NUMBER |  | Payee party |
| `PARTY_SITE_ID` | NUMBER |  | Party site |
| `ORG_ID` | NUMBER |  | Operating unit (org_id) |
| `PAYMENT_FUNCTION` | VARCHAR2 |  | Payment function |
| `REMIT_ADVICE_DELIVERY_METHOD` | VARCHAR2 |  | Remit advice delivery method |
| `REMIT_ADVICE_EMAIL` | VARCHAR2 |  | Remit advice email |
| `LAST_UPDATE_DATE` | DATE |  | Last update date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PARTY_SITE_ID` | [`HZ_PARTY_SITES`](06-musteri.md#hz_party_sites) | matches PARTY_SITE_ID |
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | matches ORGANIZATION_ID |

## IBY_EXT_BANK_ACCOUNTS

Bank accounts of suppliers and customers

> Fields seen in queries, without a description: `BANK_ACCOUNT_NUM_ELECTRONIC`, `BA_MASK_SETTING`, `BA_UNMASK_LENGTH`

**Primary key:** `EXT_BANK_ACCOUNT_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `EXT_BANK_ACCOUNT_ID` | NUMBER |  | Bank account of the payee |
| `BRANCH_ID` | NUMBER |  | Branch |
| `BANK_ACCOUNT_NUM` | VARCHAR2 |  | Bank account number |
| `BANK_ACCOUNT_NAME` | VARCHAR2 |  | Bank account name |
| `BANK_ID` | NUMBER |  | Bank |
| `MASKED_BANK_ACCOUNT_NUM` | VARCHAR2 |  | Masked bank account number |
| `CURRENCY_CODE` | VARCHAR2 |  | Currency |
| `IBAN` | VARCHAR2 |  | IBAN |
| `MASKED_IBAN` | VARCHAR2 |  | Masked IBAN |
| `BANK_ACCOUNT_NAME_ALT` | VARCHAR2 |  | Bank account name (alternate) |
| `BANK_ACCOUNT_TYPE` | VARCHAR2 |  | Bank account type |
| `CHECK_DIGITS` | VARCHAR2 |  | Check digits |
| `ACCOUNT_SUFFIX` | VARCHAR2 |  | Account suffix |
| `CONTACT_EMAIL` | VARCHAR2 |  | Contact email |
| `CONTACT_FAX` | VARCHAR2 |  | Contact fax |
| `CONTACT_NAME` | VARCHAR2 |  | Contact name |
| `CONTACT_PHONE` | VARCHAR2 |  | Contact phone |
| `DESCRIPTION` | VARCHAR2 |  | Description |
| `END_DATE` | DATE |  | End date |
| `FOREIGN_PAYMENT_USE_FLAG` | VARCHAR2 |  | Foreign payment use flag |
| `SECONDARY_ACCOUNT_REFERENCE` | VARCHAR2 |  | Secondary account reference |
| `COUNTRY_CODE` | VARCHAR2 |  | Country code |
| `START_DATE` | DATE |  | Start date |
| `CREATED_BY` | NUMBER |  | Created by |
| `CREATION_DATE` | DATE |  | Creation date |
| `LAST_UPDATED_BY` | NUMBER |  | Last updated by |
| `LAST_UPDATE_DATE` | DATE |  | Last update date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CURRENCY_CODE` | [`FND_CURRENCIES`](21-kurulus.md#fnd_currencies) | matches CURRENCY_CODE |

## IBY_PMT_INSTR_USES_ALL

Assignment of bank accounts to payees

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `INSTRUMENT_ID` | NUMBER |  | Instrument |
| `EXT_PMT_PARTY_ID` | NUMBER |  | External payment party |
| `INSTRUMENT_TYPE` | VARCHAR2 |  | Instrument type |
| `END_DATE` | DATE |  | End date |
| `PAYMENT_FUNCTION` | VARCHAR2 |  | Payment function |
| `START_DATE` | DATE |  | Start date |
| `INSTRUMENT_PAYMENT_USE_ID` | NUMBER |  | Instrument payment use |
| `ORDER_OF_PREFERENCE` | NUMBER |  | Order of preference |
| `PAYMENT_FLOW` | VARCHAR2 |  | Payment flow |
| `CREATED_BY` | NUMBER |  | Created by |
| `CREATION_DATE` | DATE |  | Creation date |
| `LAST_UPDATE_DATE` | DATE |  | Last update date |

## IBY_ACCOUNT_OWNERS

Bank account owners

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ACCOUNT_OWNER_PARTY_ID` | NUMBER |  | Account owner party |
| `EXT_BANK_ACCOUNT_ID` | NUMBER |  | Bank account of the payee |
| `PRIMARY_FLAG` | VARCHAR2 |  | Primary flag |
| `CREATED_BY` | NUMBER |  | Created by |
| `CREATION_DATE` | DATE |  | Creation date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `EXT_BANK_ACCOUNT_ID` | [`IBY_EXT_BANK_ACCOUNTS`](#iby_ext_bank_accounts) | matches EXT_BANK_ACCOUNT_ID |

## IBY_EXT_PARTY_PMT_MTHDS

Payment methods of a payee

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PAYMENT_METHOD_CODE` | VARCHAR2 |  | Payment method |
| `EXT_PMT_PARTY_ID` | NUMBER |  | External payment party |
| `INACTIVE_DATE` | DATE |  | Inactive date |
| `PRIMARY_FLAG` | VARCHAR2 |  | Primary flag |
| `CREATED_BY` | NUMBER |  | Created by |
| `CREATION_DATE` | DATE |  | Creation date |
| `LAST_UPDATED_BY` | NUMBER |  | Last updated by |
| `LAST_UPDATE_DATE` | DATE |  | Last update date |

## IBY_PAYMENTS_ALL

Payments created (Payments module)

**Primary key:** `PAYMENT_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PAYMENT_ID` | NUMBER |  | Payment * |
| `PAYMENT_DATE` | DATE |  | Payment date |
| `PAYMENT_INSTRUCTION_ID` | NUMBER |  | Payment instruction |
| `PAYMENT_SERVICE_REQUEST_ID` | NUMBER |  | Payment service request * |
| `PAYMENT_STATUS` | VARCHAR2 |  | Payment status * |
| `PAYMENT_AMOUNT` | NUMBER |  | Payment amount * |
| `PAYMENT_CURRENCY_CODE` | VARCHAR2 |  | Payment currency * |
| `PAPER_DOCUMENT_NUMBER` | VARCHAR2 |  | Printed check number * |
| `PAYMENT_REFERENCE_NUMBER` | VARCHAR2 |  | Payment reference number * |
| `PAYEE_PARTY_NAME` | VARCHAR2 |  | Payee name * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PAYMENT_SERVICE_REQUEST_ID` | [`IBY_PAY_SERVICE_REQUESTS`](#iby_pay_service_requests) | matches PAYMENT_SERVICE_REQUEST_ID |
| `PAYMENT_CURRENCY_CODE` | [`FND_CURRENCIES`](21-kurulus.md#fnd_currencies) | matches CURRENCY_CODE |

## IBY_DOCS_PAYABLE_ALL

Documents payable

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CALLING_APP_DOC_REF_NUMBER` | VARCHAR2 |  | Source document number (invoice) |
| `CALLING_APP_DOC_UNIQUE_REF2` | VARCHAR2 |  | Source document ID 2 (invoice) |
| `DOCUMENT_AMOUNT` | NUMBER |  | Document amount |
| `DOCUMENT_CURRENCY_CODE` | VARCHAR2 |  | Document currency |
| `DOCUMENT_DATE` | DATE |  | Document date |
| `DOCUMENT_PAYABLE_ID` | NUMBER |  | Document payable |
| `DOCUMENT_STATUS` | VARCHAR2 |  | Document status |
| `DOCUMENT_TYPE` | VARCHAR2 |  | Document type |
| `PAYEE_PARTY_ID` | NUMBER |  | Payee party |
| `PAYMENT_AMOUNT` | NUMBER |  | Payment amount |
| `PAYMENT_CURRENCY_CODE` | VARCHAR2 |  | Payment currency |
| `PAYMENT_DATE` | DATE |  | Payment date |
| `PAYMENT_SERVICE_REQUEST_ID` | NUMBER |  | Payment service request |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PAYMENT_CURRENCY_CODE` | [`FND_CURRENCIES`](21-kurulus.md#fnd_currencies) | matches CURRENCY_CODE |
| `PAYMENT_SERVICE_REQUEST_ID` | [`IBY_PAY_SERVICE_REQUESTS`](#iby_pay_service_requests) | matches PAYMENT_SERVICE_REQUEST_ID |

## IBY_PAY_SERVICE_REQUESTS

Payment process requests

**Primary key:** `PAYMENT_SERVICE_REQUEST_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PAYMENT_SERVICE_REQUEST_ID` | NUMBER |  | Payment service request |
| `PAYMENT_SERVICE_REQUEST_STATUS` | VARCHAR2 |  | Payment service request status |
| `CALL_APP_PAY_SERVICE_REQ_CODE` | VARCHAR2 |  | Payment process request name |
| `CALLING_APP_ID` | NUMBER |  | Calling application * |
| `PROCESS_TYPE` | VARCHAR2 |  | Process type * |
| `INTERNAL_BANK_ACCOUNT_ID` | NUMBER |  | Internal bank account * |
