# Tax (E-Business Tax)

[← Home](../README.md) · [Türkçe](../../moduller/08-vergi.md) · 11 tables

| Table | Description |
|---|---|
| [`ZX_LINES`](#zx_lines) | Calculated tax lines |
| [`ZX_LINES_DET_FACTORS`](#zx_lines_det_factors) | Tax determining factors |
| [`ZX_RATES_B`](#zx_rates_b) | Tax rates |
| [`ZX_RATES_TL`](#zx_rates_tl) | Tax rate names |
| [`ZX_STATUS_B`](#zx_status_b) | Tax statuses |
| [`ZX_TAXES_B`](#zx_taxes_b) | Taxes |
| [`ZX_REGIMES_B`](#zx_regimes_b) | Tax regimes |
| [`ZX_RULES_B`](#zx_rules_b) | Tax rules |
| [`ZX_PARTY_TAX_PROFILE`](#zx_party_tax_profile) | Party tax profiles |
| [`ZX_REGISTRATIONS`](#zx_registrations) | Tax registrations |
| [`ZX_ACCOUNTS`](#zx_accounts) | Tax accounts |

## ZX_LINES

Calculated tax lines

**Primary key:** `TAX_LINE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `TAX_LINE_ID` | NUMBER |  | Tax line * |
| `APPLICATION_ID` | NUMBER |  | Application |
| `ENTITY_CODE` | VARCHAR2 |  | Document kind (such as AP_INVOICES, TRANSACTIONS, PURCHASE_ORDER) |
| `TAX_RATE` | NUMBER |  | Tax rate |
| `TRX_ID` | NUMBER |  | Transaction |
| `TAX_RATE_CODE` | VARCHAR2 |  | Tax rate code |
| `TRX_LEVEL_TYPE` | VARCHAR2 |  | Transaction level type |
| `TRX_LINE_ID` | NUMBER |  | Transaction line |
| `TAX` | VARCHAR2 |  | Tax |
| `EVENT_CLASS_CODE` | VARCHAR2 |  | Event class |
| `LINE_AMT` | NUMBER |  | Line amount (tax) |
| `TAX_AMT` | NUMBER |  | Calculated tax |
| `INTERNAL_ORGANIZATION_ID` | NUMBER |  | Internal organization * |
| `TAXABLE_AMT` | NUMBER |  | Taxable amount * |
| `TAX_AMT_FUNCL_CURR` | NUMBER |  | Calculated tax (ledger currency) * |
| `TAXABLE_AMT_FUNCL_CURR` | NUMBER |  | Taxable amount (ledger currency) * |
| `TRX_DATE` | DATE |  | Transaction date * |
| `CANCEL_FLAG` | VARCHAR2 |  | Cancel flag * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `APPLICATION_ID` | [`FND_APPLICATION`](22-sistem.md#fnd_application) | matches APPLICATION_ID |
| `INTERNAL_ORGANIZATION_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | matches ORGANIZATION_ID |

## ZX_LINES_DET_FACTORS

Tax determining factors

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `APPLICATION_ID` | NUMBER |  | Application * |
| `ENTITY_CODE` | VARCHAR2 |  | Entity code (kind of source document) * |
| `EVENT_CLASS_CODE` | VARCHAR2 |  | Event class * |
| `TRX_ID` | NUMBER |  | Transaction * |
| `TRX_LINE_ID` | NUMBER |  | Transaction line * |
| `TRX_LEVEL_TYPE` | VARCHAR2 |  | Transaction level type * |
| `INTERNAL_ORGANIZATION_ID` | NUMBER |  | Internal organization * |
| `TRX_NUMBER` | VARCHAR2 |  | Transaction number * |
| `TRX_DATE` | DATE |  | Transaction date * |
| `LINE_AMT` | NUMBER |  | Line amount (tax) * |
| `TRX_BUSINESS_CATEGORY` | VARCHAR2 |  | Transaction business category * |
| `PRODUCT_FISC_CLASSIFICATION` | VARCHAR2 |  | Product fiscal classification * |
| `PRODUCT_CATEGORY` | VARCHAR2 |  | Product category * |
| `PRODUCT_TYPE` | VARCHAR2 |  | Product type (goods, services) * |
| `LINE_INTENDED_USE` | VARCHAR2 |  | Intended use * |
| `DEFAULT_TAXATION_COUNTRY` | VARCHAR2 |  | Country of taxation * |
| `INPUT_TAX_CLASSIFICATION_CODE` | VARCHAR2 |  | Input tax classification * |
| `OUTPUT_TAX_CLASSIFICATION_CODE` | VARCHAR2 |  | Output tax classification * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `APPLICATION_ID` | [`FND_APPLICATION`](22-sistem.md#fnd_application) | matches APPLICATION_ID |

## ZX_RATES_B

Tax rates

> Fields seen in queries, without a description: `DEFAULT_REC_RATE_CODE`, `RATE_TYPE_CODE`

**Primary key:** `TAX_RATE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `TAX_RATE_ID` | NUMBER |  | Tax rate |
| `TAX_RATE_CODE` | VARCHAR2 |  | Tax rate code |
| `PERCENTAGE_RATE` | NUMBER |  | Tax rate (percent) |
| `EFFECTIVE_TO` | DATE |  | Effective to |
| `ACTIVE_FLAG` | VARCHAR2 |  | Active flag |
| `SOURCE_ID` | NUMBER |  | Source |
| `EFFECTIVE_FROM` | DATE |  | Effective from * |
| `RECOVERY_TYPE_CODE` | VARCHAR2 |  | Recovery type * |
| `TAX_REGIME_CODE` | VARCHAR2 |  | Tax regime code * |
| `CREATED_BY` | NUMBER |  | Created by |
| `CREATION_DATE` | DATE |  | Creation date |
| `LAST_UPDATED_BY` | NUMBER |  | Last updated by |
| `LAST_UPDATE_DATE` | DATE |  | Last update date |

## ZX_RATES_TL

Tax rate names

> There is one row per language: filter on `LANGUAGE = USERENV('LANG')`.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DESCRIPTION` | VARCHAR2 |  | Description * |
| `TAX_RATE_ID` | NUMBER |  | Tax rate * |
| `TAX_RATE_NAME` | VARCHAR2 |  | Tax rate name * |
| `LANGUAGE` | VARCHAR2 |  | Language * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `TAX_RATE_ID` | [`ZX_RATES_B`](#zx_rates_b) | matches TAX_RATE_ID |

## ZX_STATUS_B

Tax statuses

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `EFFECTIVE_FROM` | DATE |  | Effective from * |
| `EFFECTIVE_TO` | DATE |  | Effective to * |
| `TAX` | VARCHAR2 |  | Tax * |
| `TAX_REGIME_CODE` | VARCHAR2 |  | Tax regime code * |
| `TAX_STATUS_CODE` | VARCHAR2 |  | Tax status * |
| `TAX_STATUS_ID` | NUMBER |  | Tax status record * |
| `CREATED_BY` | NUMBER |  | Created by |
| `CREATION_DATE` | DATE |  | Creation date |

## ZX_TAXES_B

Taxes

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `TAX_ID` | NUMBER |  | Tax * |
| `TAX` | VARCHAR2 |  | Tax * |
| `TAX_REGIME_CODE` | VARCHAR2 |  | Tax regime code * |
| `TAX_TYPE_CODE` | VARCHAR2 |  | Tax type * |
| `CONTENT_OWNER_ID` | NUMBER |  | Party that owns the setup * |
| `TAX_CURRENCY_CODE` | VARCHAR2 |  | Tax currency * |
| `EFFECTIVE_FROM` | DATE |  | Effective from * |
| `EFFECTIVE_TO` | DATE |  | Effective to * |

## ZX_REGIMES_B

Tax regimes

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `TAX_REGIME_ID` | NUMBER |  | Tax regime record * |
| `TAX_REGIME_CODE` | VARCHAR2 |  | Tax regime code * |
| `COUNTRY_CODE` | VARCHAR2 |  | Country code * |
| `EFFECTIVE_FROM` | DATE |  | Effective from * |
| `EFFECTIVE_TO` | DATE |  | Effective to * |

## ZX_RULES_B

Tax rules

> Fields seen in queries, without a description: `TAX_EVENT_CLASS_CODE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `APPLICATION_ID` | NUMBER |  | Application * |
| `DET_FACTOR_TEMPL_CODE` | VARCHAR2 |  | Determining factor template * |
| `ENABLED_FLAG` | VARCHAR2 |  | Enabled flag * |
| `PRIORITY` | NUMBER |  | Priority * |
| `RECORD_TYPE_CODE` | VARCHAR2 |  | Record type * |
| `RECOVERY_TYPE_CODE` | VARCHAR2 |  | Recovery type * |
| `SERVICE_TYPE_CODE` | VARCHAR2 |  | Service type * |
| `TAX` | VARCHAR2 |  | Tax * |
| `TAX_REGIME_CODE` | VARCHAR2 |  | Tax regime code * |
| `TAX_RULE_CODE` | VARCHAR2 |  | Tax rule code * |
| `TAX_RULE_ID` | NUMBER |  | Tax rule * |
| `CREATION_DATE` | DATE |  | Creation date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `APPLICATION_ID` | [`FND_APPLICATION`](22-sistem.md#fnd_application) | matches APPLICATION_ID |

## ZX_PARTY_TAX_PROFILE

Party tax profiles

**Primary key:** `PARTY_TAX_PROFILE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PARTY_TAX_PROFILE_ID` | NUMBER |  | Party tax profile |
| `PARTY_ID` | NUMBER |  | Party |
| `PARTY_TYPE_CODE` | VARCHAR2 |  | Party type code (C customer, S supplier) |
| `REP_REGISTRATION_NUMBER` | VARCHAR2 |  | Reporting registration number |
| `TAX_CLASSIFICATION_CODE` | VARCHAR2 |  | Tax classification code |
| `ALLOW_OFFSET_TAX_FLAG` | VARCHAR2 |  | Allow offset tax flag |
| `COUNTRY_CODE` | VARCHAR2 |  | Country code |
| `INCLUSIVE_TAX_FLAG` | VARCHAR2 |  | Inclusive tax flag |
| `ROUNDING_RULE_CODE` | VARCHAR2 |  | Rounding rule code |
| `PROCESS_FOR_APPLICABILITY_FLAG` | VARCHAR2 |  | Process for applicability flag |
| `REGISTRATION_TYPE_CODE` | VARCHAR2 |  | Registration type |
| `ROUNDING_LEVEL_CODE` | VARCHAR2 |  | Rounding level code |
| `SELF_ASSESS_FLAG` | VARCHAR2 |  | Is it self-assessed tax? |
| `CREATION_DATE` | DATE |  | Creation date |
| `LAST_UPDATE_DATE` | DATE |  | Last update date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PARTY_ID` | [`HZ_PARTIES`](06-musteri.md#hz_parties) | matches PARTY_ID |

## ZX_REGISTRATIONS

Tax registrations

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `EFFECTIVE_FROM` | DATE |  | Effective from |
| `EFFECTIVE_TO` | DATE |  | Effective to |
| `REGISTRATION_NUMBER` | VARCHAR2 |  | Registration number |
| `TAX_REGIME_CODE` | VARCHAR2 |  | Tax regime code |
| `TAX` | VARCHAR2 |  | Tax |
| `DEFAULT_REGISTRATION_FLAG` | VARCHAR2 |  | Default registration flag |
| `PARTY_TAX_PROFILE_ID` | NUMBER |  | Party tax profile |
| `REGISTRATION_STATUS_CODE` | VARCHAR2 |  | Registration status |
| `TAX_AUTHORITY_ID` | NUMBER |  | Tax authority |
| `TAX_JURISDICTION_CODE` | VARCHAR2 |  | Tax jurisdiction code |
| `INCLUSIVE_TAX_FLAG` | VARCHAR2 |  | Inclusive tax flag |
| `LEGAL_LOCATION_ID` | NUMBER |  | Legal location |
| `REGISTRATION_ID` | NUMBER |  | Registration |
| `REGISTRATION_REASON_CODE` | VARCHAR2 |  | Registration reason |
| `REGISTRATION_SOURCE_CODE` | VARCHAR2 |  | Registration source code |
| `REGISTRATION_TYPE_CODE` | VARCHAR2 |  | Registration type |
| `REP_PARTY_TAX_NAME` | VARCHAR2 |  | Reporting party tax name |
| `ROUNDING_RULE_CODE` | VARCHAR2 |  | Rounding rule code |
| `SELF_ASSESS_FLAG` | VARCHAR2 |  | Is it self-assessed tax? |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PARTY_TAX_PROFILE_ID` | [`ZX_PARTY_TAX_PROFILE`](#zx_party_tax_profile) | matches PARTY_TAX_PROFILE_ID |

## ZX_ACCOUNTS

Tax accounts

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `TAX_ACCOUNT_ENTITY_CODE` | VARCHAR2 |  | Tax account entity code |
| `TAX_ACCOUNT_ENTITY_ID` | NUMBER |  | Tax account entity |
| `INTERNAL_ORGANIZATION_ID` | NUMBER |  | Internal organization |
| `INTERIM_TAX_CCID` | NUMBER |  | Interim tax account |
| `LEDGER_ID` | NUMBER |  | Ledger |
| `NON_REC_ACCOUNT_CCID` | NUMBER |  | Non-recoverable tax account |
| `TAX_ACCOUNT_CCID` | NUMBER |  | Tax account (recoverable or liability) |
| `TAX_LIAB_ACCT_CCID` | NUMBER |  | Tax liability account * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `LEDGER_ID` | [`GL_LEDGERS`](01-genel-muhasebe.md#gl_ledgers) | matches LEDGER_ID |
| `TAX_ACCOUNT_CCID` | [`GL_CODE_COMBINATIONS`](01-genel-muhasebe.md#gl_code_combinations) | matches CODE_COMBINATION_ID |
