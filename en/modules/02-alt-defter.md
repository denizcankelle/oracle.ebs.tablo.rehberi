# Subledger Accounting (XLA)

[← Home](../README.md) · [Türkçe](../../moduller/02-alt-defter.md) · 9 tables

| Table | Description |
|---|---|
| [`XLA_TRANSACTION_ENTITIES`](#xla_transaction_entities) | Identity of a subledger transaction (invoice, payment, receipt) |
| [`XLA_EVENTS`](#xla_events) | Accounting events |
| [`XLA_AE_HEADERS`](#xla_ae_headers) | Subledger journal entry headers |
| [`XLA_AE_LINES`](#xla_ae_lines) | Subledger journal entry lines |
| [`XLA_DISTRIBUTION_LINKS`](#xla_distribution_links) | Links between subledger lines and transaction distributions |
| [`XLA_ACCOUNTING_ERRORS`](#xla_accounting_errors) | Accounting errors |
| [`XLA_ENTITY_ID_MAPPINGS`](#xla_entity_id_mappings) | Mapping of identifier columns to source fields |
| [`XLA_EVENT_TYPES_TL`](#xla_event_types_tl) | Accounting event types |
| [`XLA_TRIAL_BALANCES`](#xla_trial_balances) | Data of the open account trial balance (payables) |

## XLA_TRANSACTION_ENTITIES

Identity of a subledger transaction (invoice, payment, receipt)

**Primary key:** `ENTITY_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ENTITY_ID` | NUMBER |  | Source document entity |
| `APPLICATION_ID` | NUMBER |  | Application |
| `ENTITY_CODE` | VARCHAR2 |  | Document kind (such as AP_INVOICES, AP_PAYMENTS, TRANSACTIONS, RECEIPTS, ADJUSTMENTS) |
| `TRANSACTION_NUMBER` | VARCHAR2 |  | Transaction number |
| `LEDGER_ID` | NUMBER |  | Ledger |
| `SOURCE_ID_INT_2` | NUMBER |  | Source ID internal 2 |
| `SOURCE_ID_INT_3` | NUMBER |  | Source ID internal 3 |
| `SECURITY_ID_INT_2` | NUMBER |  | Security ID internal 2 |
| `SOURCE_ID_INT_1` | NUMBER |  | ID of the source document (invoice, payment or receipt) |
| `CREATION_DATE` | DATE |  | Creation date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `APPLICATION_ID` | [`FND_APPLICATION`](22-sistem.md#fnd_application) | matches APPLICATION_ID |
| `LEDGER_ID` | [`GL_LEDGERS`](01-genel-muhasebe.md#gl_ledgers) | matches LEDGER_ID |

## XLA_EVENTS

Accounting events

> Fields seen in queries, without a description: `BUDGETARY_CONTROL_FLAG`

**Primary key:** `EVENT_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `EVENT_ID` | NUMBER |  | Event |
| `APPLICATION_ID` | NUMBER |  | Application |
| `ENTITY_ID` | NUMBER |  | Source document entity |
| `EVENT_TYPE_CODE` | VARCHAR2 |  | Event type |
| `EVENT_STATUS_CODE` | VARCHAR2 |  | Event status (U unprocessed, P processed, I incomplete, N no action) |
| `EVENT_DATE` | DATE |  | Event date |
| `PROCESS_STATUS_CODE` | VARCHAR2 |  | Process status |
| `EVENT_NUMBER` | NUMBER |  | Event number |
| `TRANSACTION_DATE` | DATE |  | Transaction date |
| `CREATED_BY` | NUMBER |  | Created by |
| `CREATION_DATE` | DATE |  | Creation date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `APPLICATION_ID` | [`FND_APPLICATION`](22-sistem.md#fnd_application) | matches APPLICATION_ID |
| `ENTITY_ID` | [`XLA_TRANSACTION_ENTITIES`](#xla_transaction_entities) | matches ENTITY_ID |

## XLA_AE_HEADERS

Subledger journal entry headers

**Primary key:** `AE_HEADER_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AE_HEADER_ID` | NUMBER |  | Subledger journal entry header |
| `APPLICATION_ID` | NUMBER |  | Application |
| `ACCOUNTING_DATE` | DATE |  | Accounting date |
| `ENTITY_ID` | NUMBER |  | Source document entity |
| `GL_TRANSFER_STATUS_CODE` | VARCHAR2 |  | GL transfer status |
| `PERIOD_NAME` | VARCHAR2 |  | Period name |
| `JE_CATEGORY_NAME` | VARCHAR2 |  | Journal category (code) |
| `EVENT_ID` | NUMBER |  | Event |
| `GL_TRANSFER_DATE` | DATE |  | GL transfer date |
| `DOC_SEQUENCE_VALUE` | NUMBER |  | Document sequence number |
| `DESCRIPTION` | VARCHAR2 |  | Description |
| `PRODUCT_RULE_CODE` | VARCHAR2 |  | Product rule code |
| `ACCOUNTING_ENTRY_TYPE_CODE` | VARCHAR2 |  | Accounting entry type |
| `LEDGER_ID` | NUMBER |  | Ledger |
| `ACCOUNTING_ENTRY_STATUS_CODE` | VARCHAR2 |  | Accounting entry status (F final, D draft, I invalid) |
| `EVENT_TYPE_CODE` | VARCHAR2 |  | Event type |
| `BALANCE_TYPE_CODE` | VARCHAR2 |  | Balance type |
| `COMPLETED_DATE` | DATE |  | Completed date |
| `GROUP_ID` | NUMBER |  | Group |
| `REQUEST_ID` | NUMBER |  | Request |
| `UPG_BATCH_ID` | NUMBER |  | Upgrade batch |
| `CLOSE_ACCT_SEQ_VALUE` | VARCHAR2 |  | Close sequence value |
| `DOC_SEQUENCE_ID` | NUMBER |  | Document sequence |
| `PROGRAM_UPDATE_DATE` | DATE |  | Program update date |
| `CREATED_BY` | NUMBER |  | Created by |
| `CREATION_DATE` | DATE |  | Creation date |
| `LAST_UPDATE_DATE` | DATE |  | Last update date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `APPLICATION_ID` | [`FND_APPLICATION`](22-sistem.md#fnd_application) | matches APPLICATION_ID |
| `ENTITY_ID` | [`XLA_TRANSACTION_ENTITIES`](#xla_transaction_entities) | matches ENTITY_ID |
| `EVENT_ID` | [`XLA_EVENTS`](#xla_events) | matches EVENT_ID |
| `LEDGER_ID` | [`GL_LEDGERS`](01-genel-muhasebe.md#gl_ledgers) | matches LEDGER_ID |
| `DOC_SEQUENCE_ID` | [`FND_DOCUMENT_SEQUENCES`](22-sistem.md#fnd_document_sequences) | matches DOC_SEQUENCE_ID |

## XLA_AE_LINES

Subledger journal entry lines

> Fields seen in queries, without a description: `BUSINESS_CLASS_CODE`

**Primary key:** `AE_HEADER_ID, AE_LINE_NUM`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AE_HEADER_ID` | NUMBER |  | Subledger journal entry header |
| `AE_LINE_NUM` | NUMBER |  | Subledger journal entry line number |
| `CODE_COMBINATION_ID` | NUMBER |  | Account combination ID |
| `APPLICATION_ID` | NUMBER |  | Application |
| `ACCOUNTED_DR` | NUMBER |  | Debit (ledger currency) |
| `ENTERED_CR` | NUMBER |  | Credit (transaction currency) |
| `ENTERED_DR` | NUMBER |  | Debit (transaction currency) |
| `ACCOUNTED_CR` | NUMBER |  | Credit (ledger currency) |
| `GL_SL_LINK_ID` | NUMBER |  | Subledger link ID |
| `DESCRIPTION` | VARCHAR2 |  | Description |
| `ACCOUNTING_CLASS_CODE` | VARCHAR2 |  | Accounting class |
| `GL_SL_LINK_TABLE` | VARCHAR2 |  | Subledger link table |
| `CURRENCY_CODE` | VARCHAR2 |  | Currency |
| `CURRENCY_CONVERSION_DATE` | DATE |  | Currency conversion date |
| `CURRENCY_CONVERSION_RATE` | NUMBER |  | Currency conversion rate |
| `DISPLAYED_LINE_NUMBER` | NUMBER |  | Displayed line number |
| `LEDGER_ID` | NUMBER |  | Ledger |
| `PARTY_ID` | NUMBER |  | Party |
| `PARTY_TYPE_CODE` | VARCHAR2 |  | Party type code (C customer, S supplier) |
| `PARTY_SITE_ID` | NUMBER |  | Party site |
| `ACCOUNTING_DATE` | DATE |  | Accounting date |
| `CURRENCY_CONVERSION_TYPE` | VARCHAR2 |  | Currency conversion type |
| `JGZZ_RECON_REF` | VARCHAR2 |  | Reconciliation reference |
| `SOURCE_ID` | NUMBER |  | Source |
| `SOURCE_TABLE` | VARCHAR2 |  | Source table |
| `ENCUMBRANCE_TYPE_ID` | NUMBER |  | Encumbrance type * |
| `CREATION_DATE` | DATE |  | Creation date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AE_HEADER_ID` | [`XLA_AE_HEADERS`](#xla_ae_headers) | matches AE_HEADER_ID |
| `CODE_COMBINATION_ID` | [`GL_CODE_COMBINATIONS`](01-genel-muhasebe.md#gl_code_combinations) | matches CODE_COMBINATION_ID |
| `APPLICATION_ID` | [`FND_APPLICATION`](22-sistem.md#fnd_application) | matches APPLICATION_ID |
| `CURRENCY_CODE` | [`FND_CURRENCIES`](21-kurulus.md#fnd_currencies) | matches CURRENCY_CODE |
| `LEDGER_ID` | [`GL_LEDGERS`](01-genel-muhasebe.md#gl_ledgers) | matches LEDGER_ID |
| `PARTY_ID` | [`HZ_PARTIES`](06-musteri.md#hz_parties) | matches PARTY_ID |
| `PARTY_SITE_ID` | [`HZ_PARTY_SITES`](06-musteri.md#hz_party_sites) | matches PARTY_SITE_ID |
| `ENCUMBRANCE_TYPE_ID` | [`GL_ENCUMBRANCE_TYPES`](01-genel-muhasebe.md#gl_encumbrance_types) | matches ENCUMBRANCE_TYPE_ID |

## XLA_DISTRIBUTION_LINKS

Links between subledger lines and transaction distributions

> Fields seen in queries, without a description: `ACCOUNTING_LINE_TYPE_CODE`, `SOURCE_DISTRIBUTION_ID_CHAR_4`, `SOURCE_DISTRIBUTION_ID_NUM_5`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AE_HEADER_ID` | NUMBER |  | Subledger journal entry header |
| `AE_LINE_NUM` | NUMBER |  | Subledger journal entry line number |
| `SOURCE_DISTRIBUTION_TYPE` | VARCHAR2 |  | Source distribution type |
| `APPLICATION_ID` | NUMBER |  | Application |
| `ACCOUNTING_LINE_CODE` | VARCHAR2 |  | Accounting line code |
| `EVENT_ID` | NUMBER |  | Event |
| `EVENT_CLASS_CODE` | VARCHAR2 |  | Event class |
| `EVENT_TYPE_CODE` | VARCHAR2 |  | Event type |
| `LINE_DEFINITION_CODE` | VARCHAR2 |  | Line definition code |
| `ROUNDING_CLASS_CODE` | VARCHAR2 |  | Rounding class |
| `UNROUNDED_ACCOUNTED_CR` | NUMBER |  | Unrounded credit (ledger currency) |
| `UNROUNDED_ENTERED_CR` | NUMBER |  | Unrounded credit (transaction currency) |
| `UNROUNDED_ACCOUNTED_DR` | NUMBER |  | Unrounded debit (ledger currency) |
| `UNROUNDED_ENTERED_DR` | NUMBER |  | Unrounded debit (transaction currency) |
| `SOURCE_DISTRIBUTION_ID_NUM_2` | NUMBER |  | Source distribution ID number 2 |
| `APPLIED_TO_DISTRIBUTION_TYPE` | VARCHAR2 |  | Applied to distribution type |
| `APPLIED_TO_ENTITY_CODE` | VARCHAR2 |  | Applied to entity code |
| `REF_AE_HEADER_ID` | NUMBER |  | Reference subledger journal entry header |
| `TEMP_LINE_NUM` | NUMBER |  | Temporary line number |
| `SOURCE_DISTRIBUTION_ID_NUM_1` | NUMBER |  | ID of the source distribution |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AE_HEADER_ID` | [`XLA_AE_HEADERS`](#xla_ae_headers) | matches AE_HEADER_ID |
| `APPLICATION_ID` | [`FND_APPLICATION`](22-sistem.md#fnd_application) | matches APPLICATION_ID |
| `EVENT_ID` | [`XLA_EVENTS`](#xla_events) | matches EVENT_ID |

## XLA_ACCOUNTING_ERRORS

Accounting errors

> Fields seen in queries, without a description: `ACCOUNTING_BATCH_ID`, `ACCOUNTING_ERROR_ID`, `ERROR_SOURCE_CODE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `EVENT_ID` | NUMBER |  | Event |
| `AE_LINE_NUM` | NUMBER |  | Subledger journal entry line number |
| `APPLICATION_ID` | NUMBER |  | Application |
| `ENCODED_MSG` | VARCHAR2 |  | Encoded message |
| `MESSAGE_NUMBER` | NUMBER |  | Message number |
| `AE_HEADER_ID` | NUMBER |  | Subledger journal entry header |
| `ENTITY_ID` | NUMBER |  | Source document entity |
| `LEDGER_ID` | NUMBER |  | Ledger |
| `REQUEST_ID` | NUMBER |  | Request |
| `CREATED_BY` | NUMBER |  | Created by |
| `CREATION_DATE` | DATE |  | Creation date |
| `LAST_UPDATED_BY` | NUMBER |  | Last updated by |
| `LAST_UPDATE_DATE` | DATE |  | Last update date |
| `LAST_UPDATE_LOGIN` | NUMBER |  | Last update login |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `EVENT_ID` | [`XLA_EVENTS`](#xla_events) | matches EVENT_ID |
| `APPLICATION_ID` | [`FND_APPLICATION`](22-sistem.md#fnd_application) | matches APPLICATION_ID |
| `AE_HEADER_ID` | [`XLA_AE_HEADERS`](#xla_ae_headers) | matches AE_HEADER_ID |
| `ENTITY_ID` | [`XLA_TRANSACTION_ENTITIES`](#xla_transaction_entities) | matches ENTITY_ID |
| `LEDGER_ID` | [`GL_LEDGERS`](01-genel-muhasebe.md#gl_ledgers) | matches LEDGER_ID |

## XLA_ENTITY_ID_MAPPINGS

Mapping of identifier columns to source fields

> Fields seen in queries, without a description: `SOURCE_ID_COL_NAME_3`, `SOURCE_ID_COL_NAME_4`, `TRANSACTION_ID_COL_NAME_3`, `TRANSACTION_ID_COL_NAME_4`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `APPLICATION_ID` | NUMBER |  | Application |
| `ENTITY_CODE` | VARCHAR2 |  | Entity code (kind of source document) |
| `SOURCE_ID_COL_NAME_2` | VARCHAR2 |  | Column that holds source ID 2 |
| `TRANSACTION_ID_COL_NAME_2` | VARCHAR2 |  | ID column 2 in the source table |
| `SOURCE_ID_COL_NAME_1` | VARCHAR2 |  | Column that holds source ID 1 (such as SOURCE_ID_INT_1) |
| `TRANSACTION_ID_COL_NAME_1` | VARCHAR2 |  | ID column 1 in the source table (such as INVOICE_ID) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `APPLICATION_ID` | [`FND_APPLICATION`](22-sistem.md#fnd_application) | matches APPLICATION_ID |

## XLA_EVENT_TYPES_TL

Accounting event types

> There is one row per language: filter on `LANGUAGE = USERENV('LANG')`.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `EVENT_TYPE_CODE` | VARCHAR2 |  | Event type |
| `LANGUAGE` | VARCHAR2 |  | Language |
| `APPLICATION_ID` | NUMBER |  | Application |
| `NAME` | VARCHAR2 |  | Name |
| `ENTITY_CODE` | VARCHAR2 |  | Entity code (kind of source document) |
| `EVENT_CLASS_CODE` | VARCHAR2 |  | Event class * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `APPLICATION_ID` | [`FND_APPLICATION`](22-sistem.md#fnd_application) | matches APPLICATION_ID |

## XLA_TRIAL_BALANCES

Data of the open account trial balance (payables)

> Fields seen in queries, without a description: `DIFF`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ACCTD_ROUNDED_CR` | NUMBER |  | Credit (rounded, ledger currency) |
| `ACCTD_ROUNDED_DR` | NUMBER |  | Debit (rounded, ledger currency) |
| `APPLIED_TO_ENTITY_ID` | NUMBER |  | Entity it was applied to |
| `CODE_COMBINATION_ID` | NUMBER |  | Account combination ID |
| `DEFINITION_CODE` | VARCHAR2 |  | Report definition |
| `ENTITY_ID` | NUMBER |  | Source document entity |
| `PARTY_ID` | NUMBER |  | Party |
| `SOURCE_ENTITY_ID` | NUMBER |  | Source entity (trial balance) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CODE_COMBINATION_ID` | [`GL_CODE_COMBINATIONS`](01-genel-muhasebe.md#gl_code_combinations) | matches CODE_COMBINATION_ID |
| `ENTITY_ID` | [`XLA_TRANSACTION_ENTITIES`](#xla_transaction_entities) | matches ENTITY_ID |
| `PARTY_ID` | [`HZ_PARTIES`](06-musteri.md#hz_parties) | matches PARTY_ID |
