# Customers and Parties (TCA)

[← Home](../README.md) · [Türkçe](../../moduller/06-musteri.md) · 19 tables

| Table | Description |
|---|---|
| [`HZ_PARTIES`](#hz_parties) | Parties: organizations and people |
| [`HZ_CUST_ACCOUNTS`](#hz_cust_accounts) | Customer accounts |
| [`HZ_CUST_ACCT_SITES_ALL`](#hz_cust_acct_sites_all) | Sites of a customer account |
| [`HZ_CUST_SITE_USES_ALL`](#hz_cust_site_uses_all) | Purposes of a customer site (bill-to, ship-to) |
| [`HZ_PARTY_SITES`](#hz_party_sites) | Party sites |
| [`HZ_PARTY_SITE_USES`](#hz_party_site_uses) | Purposes of a party site |
| [`HZ_LOCATIONS`](#hz_locations) | Address data |
| [`HZ_CONTACT_POINTS`](#hz_contact_points) | Phone numbers, emails and URLs |
| [`HZ_RELATIONSHIPS`](#hz_relationships) | Relationships between parties |
| [`HZ_ORG_CONTACTS`](#hz_org_contacts) | Contacts of an organization |
| [`HZ_CUST_ACCOUNT_ROLES`](#hz_cust_account_roles) | Contacts of a customer account |
| [`HZ_CUSTOMER_PROFILES`](#hz_customer_profiles) | Customer profiles (credit, collection) |
| [`HZ_CUST_PROFILE_CLASSES`](#hz_cust_profile_classes) | Customer profile classes |
| [`HZ_CUST_PROFILE_AMTS`](#hz_cust_profile_amts) | Credit limits by currency |
| [`HZ_ORGANIZATION_PROFILES`](#hz_organization_profiles) | Organization profiles |
| [`HZ_PERSON_PROFILES`](#hz_person_profiles) | Person profiles |
| [`HZ_CUST_ACCT_RELATE_ALL`](#hz_cust_acct_relate_all) | Relationships between customer accounts |
| [`HZ_CODE_ASSIGNMENTS`](#hz_code_assignments) | Class codes of parties |
| [`AR_CUSTOMERS`](#ar_customers) | Customer summary view |

## HZ_PARTIES

Parties: organizations and people

> Fields seen in queries, without a description: `CATEGORY_CODE`, `CUSTOMER_KEY`, `PERSON_NAME_SUFFIX`, `PRIMARY_PHONE_CONTACT_PT_ID`, `PRIMARY_PHONE_COUNTRY_CODE`, `PRIMARY_PHONE_PURPOSE`, `SALUTATION`, `SIC_CODE`

**Primary key:** `PARTY_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PARTY_ID` | NUMBER |  | Party |
| `PARTY_NAME` | VARCHAR2 |  | Party name |
| `PARTY_NUMBER` | VARCHAR2 |  | Party number |
| `PARTY_TYPE` | VARCHAR2 |  | Party type |
| `ADDRESS1` | VARCHAR2 |  | Address 1 |
| `ADDRESS2` | VARCHAR2 |  | Address 2 |
| `JGZZ_FISCAL_CODE` | VARCHAR2 |  | Taxpayer ID |
| `PERSON_LAST_NAME` | VARCHAR2 |  | Person last name |
| `ADDRESS3` | VARCHAR2 |  | Address 3 |
| `PERSON_FIRST_NAME` | VARCHAR2 |  | Person first name |
| `CITY` | VARCHAR2 |  | City |
| `COUNTRY` | VARCHAR2 |  | Country |
| `PERSON_MIDDLE_NAME` | VARCHAR2 |  | Person middle name |
| `STATUS` | VARCHAR2 |  | Status (A active, I inactive) |
| `EMAIL_ADDRESS` | VARCHAR2 |  | Email address |
| `TAX_REFERENCE` | VARCHAR2 |  | Tax reference |
| `KNOWN_AS` | VARCHAR2 |  | Known as |
| `PRIMARY_PHONE_AREA_CODE` | VARCHAR2 |  | Primary phone area code |
| `PRIMARY_PHONE_NUMBER` | VARCHAR2 |  | Primary phone number |
| `URL` | VARCHAR2 |  | URL |
| `DUNS_NUMBER_C` | VARCHAR2 |  | DUNS number |
| `PERSON_PRE_NAME_ADJUNCT` | VARCHAR2 |  | Form of address |
| `PERSON_TITLE` | VARCHAR2 |  | Title of the person |
| `POSTAL_CODE` | VARCHAR2 |  | Postal code |
| `ADDRESS4` | VARCHAR2 |  | Address 4 |
| `ATTRIBUTE_CATEGORY` | VARCHAR2 |  | Attribute category |
| `ORGANIZATION_NAME_PHONETIC` | VARCHAR2 |  | Organization name phonetic |
| `PRIMARY_PHONE_EXTENSION` | VARCHAR2 |  | Primary phone extension |
| `PRIMARY_PHONE_LINE_TYPE` | VARCHAR2 |  | Primary phone line type |
| `PROVINCE` | VARCHAR2 |  | Province |
| `STATE` | VARCHAR2 |  | State |
| `ORIG_SYSTEM_REFERENCE` | VARCHAR2 |  | Original system reference * |
| `CREATED_BY` | NUMBER |  | Created by |
| `CREATION_DATE` | DATE |  | Creation date |
| `LAST_UPDATE_DATE` | DATE |  | Last update date |

## HZ_CUST_ACCOUNTS

Customer accounts

> Fields seen in queries, without a description: `CREATED_BY_MODULE`, `SALES_CHANNEL_CODE`

**Primary key:** `CUST_ACCOUNT_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CUST_ACCOUNT_ID` | NUMBER |  | Customer account |
| `PARTY_ID` | NUMBER |  | Party |
| `ACCOUNT_NUMBER` | VARCHAR2 |  | Account number |
| `ACCOUNT_NAME` | VARCHAR2 |  | Account name |
| `CUSTOMER_CLASS_CODE` | VARCHAR2 |  | Customer class |
| `STATUS` | VARCHAR2 |  | Status (A active, I inactive) |
| `PRICE_LIST_ID` | NUMBER |  | Price list |
| `TAX_HEADER_LEVEL_FLAG` | VARCHAR2 |  | Tax header level flag |
| `CREATED_BY` | NUMBER |  | Created by |
| `CREATION_DATE` | DATE |  | Creation date |
| `LAST_UPDATED_BY` | NUMBER |  | Last updated by |
| `LAST_UPDATE_DATE` | DATE |  | Last update date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PARTY_ID` | [`HZ_PARTIES`](#hz_parties) | matches PARTY_ID |
| `PRICE_LIST_ID` | [`QP_LIST_HEADERS_B`](11-siparis.md#qp_list_headers_b) | matches LIST_HEADER_ID |

## HZ_CUST_ACCT_SITES_ALL

Sites of a customer account

> Holds all operating units together: filter on `ORG_ID`.

> Fields seen in queries, without a description: `ECE_TP_LOCATION_CODE`

**Primary key:** `CUST_ACCT_SITE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CUST_ACCT_SITE_ID` | NUMBER |  | Customer account site |
| `PARTY_SITE_ID` | NUMBER |  | Party site |
| `CUST_ACCOUNT_ID` | NUMBER |  | Customer account |
| `ORG_ID` | NUMBER |  | Operating unit (org_id) |
| `STATUS` | VARCHAR2 |  | Status (A active, I inactive) |
| `ORIG_SYSTEM_REFERENCE` | VARCHAR2 |  | Original system reference |
| `BILL_TO_FLAG` | VARCHAR2 |  | Is it a bill-to address? |
| `SHIP_TO_FLAG` | VARCHAR2 |  | Ship to flag |
| `TERRITORY_ID` | NUMBER |  | Territory |
| `CREATION_DATE` | DATE |  | Creation date |
| `LAST_UPDATE_DATE` | DATE |  | Last update date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PARTY_SITE_ID` | [`HZ_PARTY_SITES`](#hz_party_sites) | matches PARTY_SITE_ID |
| `CUST_ACCOUNT_ID` | [`HZ_CUST_ACCOUNTS`](#hz_cust_accounts) | matches CUST_ACCOUNT_ID |
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | matches ORGANIZATION_ID |

## HZ_CUST_SITE_USES_ALL

Purposes of a customer site (bill-to, ship-to)

> Holds all operating units together: filter on `ORG_ID`.

> Fields seen in queries, without a description: `FREIGHT_TERM`, `SHIP_SETS_INCLUDE_LINES_FLAG`, `TAX_ROUNDING_RULE`

**Primary key:** `SITE_USE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `SITE_USE_ID` | NUMBER |  | Site use |
| `CUST_ACCT_SITE_ID` | NUMBER |  | Customer account site |
| `LOCATION` | VARCHAR2 |  | Location |
| `SITE_USE_CODE` | VARCHAR2 |  | Site purpose (BILL_TO, SHIP_TO) |
| `STATUS` | VARCHAR2 |  | Status (A active, I inactive) |
| `TAX_REFERENCE` | VARCHAR2 |  | Tax reference |
| `ORG_ID` | NUMBER |  | Operating unit (org_id) |
| `PRICE_LIST_ID` | NUMBER |  | Price list |
| `TERRITORY_ID` | NUMBER |  | Territory |
| `PRIMARY_FLAG` | VARCHAR2 |  | Primary flag |
| `GL_ID_REC` | NUMBER |  | Receivable account |
| `PAYMENT_TERM_ID` | NUMBER |  | Payment term |
| `PRIMARY_SALESREP_ID` | NUMBER |  | Primary salesperson |
| `TAX_CODE` | VARCHAR2 |  | Tax code |
| `BILL_TO_SITE_USE_ID` | NUMBER |  | Bill-to site use |
| `GL_ID_REV` | NUMBER |  | Revenue account |
| `ORDER_TYPE_ID` | NUMBER |  | Order type |
| `TAX_HEADER_LEVEL_FLAG` | VARCHAR2 |  | Tax header level flag |
| `WAREHOUSE_ID` | NUMBER |  | Warehouse (organization) |
| `DEMAND_CLASS_CODE` | VARCHAR2 |  | Demand class |
| `FOB_POINT` | VARCHAR2 |  | FOB point |
| `GL_ID_CLEARING` | NUMBER |  | Clearing account |
| `GL_ID_FREIGHT` | NUMBER |  | Freight account |
| `GL_ID_TAX` | NUMBER |  | Tax account |
| `GL_ID_UNBILLED` | NUMBER |  | Unbilled receivable account |
| `GL_ID_UNEARNED` | NUMBER |  | Unearned revenue account |
| `ORIG_SYSTEM_REFERENCE` | VARCHAR2 |  | Original system reference |
| `SHIP_VIA` | VARCHAR2 |  | Ship via |
| `REQUEST_ID` | NUMBER |  | Request * |
| `CREATED_BY` | NUMBER |  | Created by |
| `CREATION_DATE` | DATE |  | Creation date |
| `LAST_UPDATE_DATE` | DATE |  | Last update date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CUST_ACCT_SITE_ID` | [`HZ_CUST_ACCT_SITES_ALL`](#hz_cust_acct_sites_all) | matches CUST_ACCT_SITE_ID |
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | matches ORGANIZATION_ID |
| `PRICE_LIST_ID` | [`QP_LIST_HEADERS_B`](11-siparis.md#qp_list_headers_b) | matches LIST_HEADER_ID |
| `GL_ID_REC` | [`GL_CODE_COMBINATIONS`](01-genel-muhasebe.md#gl_code_combinations) | matches CODE_COMBINATION_ID |
| `PRIMARY_SALESREP_ID` | [`JTF_RS_SALESREPS`](11-siparis.md#jtf_rs_salesreps) | matches SALESREP_ID |
| `BILL_TO_SITE_USE_ID` | [`HZ_CUST_SITE_USES_ALL`](#hz_cust_site_uses_all) | matches SITE_USE_ID (same table) |
| `GL_ID_REV` | [`GL_CODE_COMBINATIONS`](01-genel-muhasebe.md#gl_code_combinations) | matches CODE_COMBINATION_ID |
| `ORDER_TYPE_ID` | [`OE_TRANSACTION_TYPES_ALL`](11-siparis.md#oe_transaction_types_all) | matches TRANSACTION_TYPE_ID |
| `WAREHOUSE_ID` | [`MTL_PARAMETERS`](13-stok-tanim.md#mtl_parameters) | matches ORGANIZATION_ID |

## HZ_PARTY_SITES

Party sites

> Fields seen in queries, without a description: `ADDRESSEE`, `IDENTIFYING_ADDRESS_FLAG`, `MAILSTOP`

**Primary key:** `PARTY_SITE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PARTY_SITE_ID` | NUMBER |  | Party site |
| `LOCATION_ID` | NUMBER |  | Location |
| `PARTY_ID` | NUMBER |  | Party |
| `PARTY_SITE_NAME` | VARCHAR2 |  | Party site name |
| `PARTY_SITE_NUMBER` | VARCHAR2 |  | Party site number |
| `STATUS` | VARCHAR2 |  | Status (A active, I inactive) |
| `ATTRIBUTE_CATEGORY` | VARCHAR2 |  | Attribute category |
| `END_DATE_ACTIVE` | DATE |  | End date active * |
| `START_DATE_ACTIVE` | DATE |  | Start date active * |
| `CREATION_DATE` | DATE |  | Creation date |
| `LAST_UPDATE_DATE` | DATE |  | Last update date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `LOCATION_ID` | [`HZ_LOCATIONS`](#hz_locations) | matches LOCATION_ID |
| `PARTY_ID` | [`HZ_PARTIES`](#hz_parties) | matches PARTY_ID |

## HZ_PARTY_SITE_USES

Purposes of a party site

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `SITE_USE_TYPE` | VARCHAR2 |  | Site use type |
| `PARTY_SITE_ID` | NUMBER |  | Party site |
| `PARTY_SITE_USE_ID` | NUMBER |  | Party site use |
| `STATUS` | VARCHAR2 |  | Status (A active, I inactive) |
| `CREATION_DATE` | DATE |  | Creation date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PARTY_SITE_ID` | [`HZ_PARTY_SITES`](#hz_party_sites) | matches PARTY_SITE_ID |

## HZ_LOCATIONS

Address data

> Fields seen in queries, without a description: `POSTAL_PLUS4_CODE`

**Primary key:** `LOCATION_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOCATION_ID` | NUMBER |  | Location |
| `ADDRESS1` | VARCHAR2 |  | Address 1 |
| `CITY` | VARCHAR2 |  | City |
| `ADDRESS2` | VARCHAR2 |  | Address 2 |
| `ADDRESS3` | VARCHAR2 |  | Address 3 |
| `ADDRESS4` | VARCHAR2 |  | Address 4 |
| `COUNTRY` | VARCHAR2 |  | Country |
| `POSTAL_CODE` | VARCHAR2 |  | Postal code |
| `STATE` | VARCHAR2 |  | State |
| `COUNTY` | VARCHAR2 |  | County |
| `PROVINCE` | VARCHAR2 |  | Province |
| `CREATION_DATE` | DATE |  | Creation date |
| `LAST_UPDATE_DATE` | DATE |  | Last update date |

## HZ_CONTACT_POINTS

Phone numbers, emails and URLs

> Fields seen in queries, without a description: `OBJECT_VERSION_NUMBER`, `PHONE_EXTENSION`, `PHONE_LINE_TYPE`

**Primary key:** `CONTACT_POINT_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CONTACT_POINT_ID` | NUMBER |  | Contact point |
| `EMAIL_ADDRESS` | VARCHAR2 |  | Email address |
| `PHONE_AREA_CODE` | VARCHAR2 |  | Phone area code |
| `PHONE_NUMBER` | VARCHAR2 |  | Phone number |
| `PRIMARY_FLAG` | VARCHAR2 |  | Primary flag |
| `CONTACT_POINT_TYPE` | VARCHAR2 |  | Contact point type |
| `OWNER_TABLE_ID` | NUMBER |  | Owner table |
| `OWNER_TABLE_NAME` | VARCHAR2 |  | Owner table name |
| `STATUS` | VARCHAR2 |  | Status (A active, I inactive) |

## HZ_RELATIONSHIPS

Relationships between parties

> Fields seen in queries, without a description: `RELATIONSHIP_CODE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PARTY_ID` | NUMBER |  | Party |
| `SUBJECT_ID` | NUMBER |  | Subject |
| `OBJECT_ID` | NUMBER |  | Object |
| `RELATIONSHIP_ID` | NUMBER |  | Relationship |
| `DIRECTIONAL_FLAG` | VARCHAR2 |  | Directional flag |
| `SUBJECT_TABLE_NAME` | VARCHAR2 |  | Subject table name |
| `SUBJECT_TYPE` | VARCHAR2 |  | Subject type |
| `OBJECT_TABLE_NAME` | VARCHAR2 |  | Object table name |
| `STATUS` | VARCHAR2 |  | Status (A active, I inactive) |
| `END_DATE` | DATE |  | End date |
| `OBJECT_TYPE` | VARCHAR2 |  | Object type |
| `RELATIONSHIP_TYPE` | VARCHAR2 |  | Relationship type |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PARTY_ID` | [`HZ_PARTIES`](#hz_parties) | matches PARTY_ID |

## HZ_ORG_CONTACTS

Contacts of an organization

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PARTY_RELATIONSHIP_ID` | NUMBER |  | Party relationship |
| `CONTACT_NUMBER` | VARCHAR2 |  | Contact number |
| `JOB_TITLE` | VARCHAR2 |  | Job title |
| `JOB_TITLE_CODE` | VARCHAR2 |  | Job title code |
| `ORG_CONTACT_ID` | NUMBER |  | Organization contact * |
| `DEPARTMENT` | VARCHAR2 |  | Department * |

## HZ_CUST_ACCOUNT_ROLES

Contacts of a customer account

**Primary key:** `CUST_ACCOUNT_ROLE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CUST_ACCOUNT_ROLE_ID` | NUMBER |  | Customer account role |
| `PARTY_ID` | NUMBER |  | Party |
| `CUST_ACCT_SITE_ID` | NUMBER |  | Customer account site |
| `ROLE_TYPE` | VARCHAR2 |  | Role type |
| `CUST_ACCOUNT_ID` | NUMBER |  | Customer account |
| `CURRENT_ROLE_STATE` | VARCHAR2 |  | Current role state |
| `STATUS` | VARCHAR2 |  | Status (A active, I inactive) |
| `LAST_UPDATE_DATE` | DATE |  | Last update date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PARTY_ID` | [`HZ_PARTIES`](#hz_parties) | matches PARTY_ID |
| `CUST_ACCT_SITE_ID` | [`HZ_CUST_ACCT_SITES_ALL`](#hz_cust_acct_sites_all) | matches CUST_ACCT_SITE_ID |
| `CUST_ACCOUNT_ID` | [`HZ_CUST_ACCOUNTS`](#hz_cust_accounts) | matches CUST_ACCOUNT_ID |

## HZ_CUSTOMER_PROFILES

Customer profiles (credit, collection)

> Fields seen in queries, without a description: `CREDIT_BALANCE_STATEMENTS`, `DISCOUNT_TERMS`, `DUNNING_LETTERS`, `SEND_STATEMENTS`

**Primary key:** `CUST_ACCOUNT_PROFILE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CUST_ACCOUNT_PROFILE_ID` | NUMBER |  | Customer account profile |
| `CUST_ACCOUNT_ID` | NUMBER |  | Customer account |
| `SITE_USE_ID` | NUMBER |  | Site use |
| `PROFILE_CLASS_ID` | NUMBER |  | Profile class |
| `COLLECTOR_ID` | NUMBER |  | Collector |
| `PARTY_ID` | NUMBER |  | Party |
| `CREDIT_HOLD` | VARCHAR2 |  | Credit hold |
| `CREDIT_CHECKING` | VARCHAR2 |  | Credit checking |
| `STANDARD_TERMS` | NUMBER |  | Standard terms |
| `STATEMENT_CYCLE_ID` | NUMBER |  | Statement cycle |
| `STATUS` | VARCHAR2 |  | Status (A active, I inactive) |
| `CREATED_BY` | NUMBER |  | Created by |
| `CREATION_DATE` | DATE |  | Creation date |
| `LAST_UPDATE_DATE` | DATE |  | Last update date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CUST_ACCOUNT_ID` | [`HZ_CUST_ACCOUNTS`](#hz_cust_accounts) | matches CUST_ACCOUNT_ID |
| `SITE_USE_ID` | [`HZ_CUST_SITE_USES_ALL`](#hz_cust_site_uses_all) | matches SITE_USE_ID |
| `PROFILE_CLASS_ID` | [`HZ_CUST_PROFILE_CLASSES`](#hz_cust_profile_classes) | matches PROFILE_CLASS_ID |
| `COLLECTOR_ID` | [`AR_COLLECTORS`](05-alacaklar.md#ar_collectors) | matches COLLECTOR_ID |
| `PARTY_ID` | [`HZ_PARTIES`](#hz_parties) | matches PARTY_ID |
| `STATEMENT_CYCLE_ID` | [`AR_STATEMENT_CYCLES`](05-alacaklar.md#ar_statement_cycles) | matches STATEMENT_CYCLE_ID |

## HZ_CUST_PROFILE_CLASSES

Customer profile classes

**Primary key:** `PROFILE_CLASS_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PROFILE_CLASS_ID` | NUMBER |  | Profile class |
| `NAME` | VARCHAR2 |  | Name |
| `DESCRIPTION` | VARCHAR2 |  | Description * |
| `STATUS` | VARCHAR2 |  | Status (A active, I inactive) * |
| `CREDIT_CHECKING` | VARCHAR2 |  | Credit checking * |
| `COLLECTOR_ID` | NUMBER |  | Collector * |
| `STANDARD_TERMS` | NUMBER |  | Standard terms * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `COLLECTOR_ID` | [`AR_COLLECTORS`](05-alacaklar.md#ar_collectors) | matches COLLECTOR_ID |

## HZ_CUST_PROFILE_AMTS

Credit limits by currency

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `OVERALL_CREDIT_LIMIT` | NUMBER |  | Overall credit limit |
| `TRX_CREDIT_LIMIT` | NUMBER |  | Transaction credit limit |
| `AUTO_REC_MIN_RECEIPT_AMOUNT` | NUMBER |  | Minimum automatic receipt amount |
| `CURRENCY_CODE` | VARCHAR2 |  | Currency |
| `CUST_ACCOUNT_PROFILE_ID` | NUMBER |  | Customer account profile |
| `MIN_DUNNING_AMOUNT` | NUMBER |  | Minimum dunning amount |
| `MIN_DUNNING_INVOICE_AMOUNT` | NUMBER |  | Minimum dunning invoice amount |
| `MIN_STATEMENT_AMOUNT` | NUMBER |  | Minimum statement amount |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CURRENCY_CODE` | [`FND_CURRENCIES`](21-kurulus.md#fnd_currencies) | matches CURRENCY_CODE |
| `CUST_ACCOUNT_PROFILE_ID` | [`HZ_CUSTOMER_PROFILES`](#hz_customer_profiles) | matches CUST_ACCOUNT_PROFILE_ID |

## HZ_ORGANIZATION_PROFILES

Organization profiles

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `EFFECTIVE_END_DATE` | DATE |  | Effective end date |
| `BANK_OR_BRANCH_NUMBER` | VARCHAR2 |  | Bank or branch number |
| `EFFECTIVE_START_DATE` | DATE |  | Effective start date |
| `PARTY_ID` | NUMBER |  | Party |
| `ORGANIZATION_PROFILE_ID` | NUMBER |  | Organization profile * |
| `ORGANIZATION_NAME` | VARCHAR2 |  | Organization name * |
| `JGZZ_FISCAL_CODE` | VARCHAR2 |  | Taxpayer ID * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PARTY_ID` | [`HZ_PARTIES`](#hz_parties) | matches PARTY_ID |

## HZ_PERSON_PROFILES

Person profiles

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PERSON_PROFILE_ID` | NUMBER |  | Person profile * |
| `PARTY_ID` | NUMBER |  | Party * |
| `PERSON_NAME` | VARCHAR2 |  | Full name of the person * |
| `PERSON_FIRST_NAME` | VARCHAR2 |  | Person first name * |
| `PERSON_LAST_NAME` | VARCHAR2 |  | Person last name * |
| `MARITAL_STATUS` | VARCHAR2 |  | Marital status * |
| `DATE_OF_BIRTH` | DATE |  | Date of birth * |
| `EFFECTIVE_START_DATE` | DATE |  | Effective start date * |
| `EFFECTIVE_END_DATE` | DATE |  | Effective end date * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PARTY_ID` | [`HZ_PARTIES`](#hz_parties) | matches PARTY_ID |

## HZ_CUST_ACCT_RELATE_ALL

Relationships between customer accounts

> Holds all operating units together: filter on `ORG_ID`.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CUST_ACCOUNT_ID` | NUMBER |  | Customer account |
| `RELATIONSHIP_TYPE` | VARCHAR2 |  | Relationship type |
| `CUST_ACCT_RELATE_ID` | NUMBER |  | Account relationship record * |
| `RELATED_CUST_ACCOUNT_ID` | NUMBER |  | Related customer account * |
| `CUSTOMER_RECIPROCAL_FLAG` | VARCHAR2 |  | Is the relationship reciprocal? * |
| `BILL_TO_FLAG` | VARCHAR2 |  | Is it a bill-to address? * |
| `SHIP_TO_FLAG` | VARCHAR2 |  | Ship to flag * |
| `STATUS` | VARCHAR2 |  | Status (A active, I inactive) * |
| `ORG_ID` | NUMBER |  | Operating unit (org_id) * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CUST_ACCOUNT_ID` | [`HZ_CUST_ACCOUNTS`](#hz_cust_accounts) | matches CUST_ACCOUNT_ID |
| `RELATED_CUST_ACCOUNT_ID` | [`HZ_CUST_ACCOUNTS`](#hz_cust_accounts) | matches CUST_ACCOUNT_ID |
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | matches ORGANIZATION_ID |

## HZ_CODE_ASSIGNMENTS

Class codes of parties

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CLASS_CATEGORY` | VARCHAR2 |  | Class category |
| `CLASS_CODE` | VARCHAR2 |  | Class |
| `OWNER_TABLE_ID` | NUMBER |  | Owner table |
| `END_DATE_ACTIVE` | DATE |  | End date active * |
| `START_DATE_ACTIVE` | DATE |  | Start date active * |
| `CREATION_DATE` | DATE |  | Creation date |

## AR_CUSTOMERS

Customer summary view

> In release 12 the records are in `HZ_CUST_ACCOUNTS`; this name is kept for backward compatibility.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CUSTOMER_ID` | NUMBER |  | Customer |
| `CUSTOMER_NAME` | VARCHAR2 |  | Customer name |
| `CUSTOMER_NUMBER` | VARCHAR2 |  | Customer number |
| `CUSTOMER_TYPE` | VARCHAR2 |  | Customer type (R external, I internal) * |
| `ORIG_SYSTEM_REFERENCE` | VARCHAR2 |  | Original system reference * |
| `TAX_REFERENCE` | VARCHAR2 |  | Tax reference * |
| `CREATION_DATE` | DATE |  | Creation date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CUSTOMER_ID` | [`HZ_CUST_ACCOUNTS`](#hz_cust_accounts) | matches CUST_ACCOUNT_ID |
