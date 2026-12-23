# Cash Management (CE)

[← Home](../README.md) · [Türkçe](../../moduller/07-banka.md) · 11 tables

| Table | Description |
|---|---|
| [`CE_BANK_ACCOUNTS`](#ce_bank_accounts) | Internal bank accounts |
| [`CE_BANK_ACCT_USES_ALL`](#ce_bank_acct_uses_all) | Use of bank accounts by operating unit |
| [`CE_BANK_BRANCHES_V`](#ce_bank_branches_v) | Bank and branch view |
| [`CE_GL_ACCOUNTS_CCID`](#ce_gl_accounts_ccid) | Accounting accounts of a bank account |
| [`CE_STATEMENT_HEADERS`](#ce_statement_headers) | Bank statement headers |
| [`CE_STATEMENT_LINES`](#ce_statement_lines) | Bank statement lines |
| [`CE_STATEMENT_RECONCILS_ALL`](#ce_statement_reconcils_all) | Reconciliation of statement lines |
| [`CE_STATEMENT_HEADERS_INT`](#ce_statement_headers_int) | Statement import headers |
| [`CE_STATEMENT_LINES_INTERFACE`](#ce_statement_lines_interface) | Statement import lines |
| [`CE_PAYMENT_DOCUMENTS`](#ce_payment_documents) | Payment documents (check stocks) |
| [`CE_CASHFLOWS`](#ce_cashflows) | Cash flow records |

## CE_BANK_ACCOUNTS

Internal bank accounts

> Fields seen in queries, without a description: `ACCOUNT_CLASSIFICATION`, `ACCOUNT_OWNER_ORG_ID`, `AP_USE_ALLOWED_FLAG`, `AR_USE_ALLOWED_FLAG`, `FX_CHARGE_CCID`, `IBAN_NUMBER`, `MULTI_CURRENCY_ALLOWED_FLAG`, `SHORT_ACCOUNT_NAME`

**Primary key:** `BANK_ACCOUNT_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BANK_ACCOUNT_ID` | NUMBER |  | Bank account |
| `BANK_ACCOUNT_NAME` | VARCHAR2 |  | Bank account name |
| `BANK_BRANCH_ID` | NUMBER |  | Bank branch |
| `BANK_ACCOUNT_NUM` | VARCHAR2 |  | Bank account number |
| `CURRENCY_CODE` | VARCHAR2 |  | Currency |
| `BANK_ID` | NUMBER |  | Bank |
| `MASKED_ACCOUNT_NUM` | VARCHAR2 |  | Masked account number |
| `ASSET_CODE_COMBINATION_ID` | NUMBER |  | Asset account |
| `BANK_ACCOUNT_NAME_ALT` | VARCHAR2 |  | Bank account name (alternate) |
| `MASKED_IBAN` | VARCHAR2 |  | Masked IBAN |
| `ACCOUNT_OWNER_PARTY_ID` | NUMBER |  | Account owner party * |
| `CREATED_BY` | NUMBER |  | Created by |
| `CREATION_DATE` | DATE |  | Creation date |
| `LAST_UPDATED_BY` | NUMBER |  | Last updated by |
| `LAST_UPDATE_DATE` | DATE |  | Last update date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CURRENCY_CODE` | [`FND_CURRENCIES`](21-kurulus.md#fnd_currencies) | matches CURRENCY_CODE |
| `ASSET_CODE_COMBINATION_ID` | [`GL_CODE_COMBINATIONS`](01-genel-muhasebe.md#gl_code_combinations) | matches CODE_COMBINATION_ID |

## CE_BANK_ACCT_USES_ALL

Use of bank accounts by operating unit

> Holds all operating units together: filter on `ORG_ID`.

**Primary key:** `BANK_ACCT_USE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BANK_ACCT_USE_ID` | NUMBER |  | Bank account use |
| `BANK_ACCOUNT_ID` | NUMBER |  | Bank account |
| `ORG_ID` | NUMBER |  | Operating unit (org_id) |
| `AP_USE_ENABLE_FLAG` | VARCHAR2 |  | Payables use enable flag |
| `AR_USE_ENABLE_FLAG` | VARCHAR2 |  | Can it be used in receivables? |
| `LEGAL_ENTITY_ID` | NUMBER |  | Legal entity * |
| `PAY_USE_ENABLE_FLAG` | VARCHAR2 |  | Can it be used in payroll? * |
| `XTR_USE_ENABLE_FLAG` | VARCHAR2 |  | Can it be used in treasury? * |
| `END_DATE` | DATE |  | End date * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BANK_ACCOUNT_ID` | [`CE_BANK_ACCOUNTS`](#ce_bank_accounts) | matches BANK_ACCOUNT_ID |
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | matches ORGANIZATION_ID |
| `LEGAL_ENTITY_ID` | [`XLE_ENTITY_PROFILES`](21-kurulus.md#xle_entity_profiles) | matches LEGAL_ENTITY_ID |

## CE_BANK_BRANCHES_V

Bank and branch view

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BANK_NAME` | VARCHAR2 |  | Bank name |
| `BRANCH_PARTY_ID` | NUMBER |  | Branch party |
| `BANK_BRANCH_NAME` | VARCHAR2 |  | Bank branch name |
| `BRANCH_NUMBER` | VARCHAR2 |  | Branch number |
| `EFT_SWIFT_CODE` | VARCHAR2 |  | EFT SWIFT code |
| `BANK_NUMBER` | VARCHAR2 |  | Bank number |
| `BANK_BRANCH_TYPE` | VARCHAR2 |  | Bank branch type |
| `BANK_PARTY_ID` | NUMBER |  | Bank party |
| `BANK_BRANCH_NAME_ALT` | VARCHAR2 |  | Bank branch name (alternate) |
| `BANK_HOME_COUNTRY` | VARCHAR2 |  | Bank home country |
| `BANK_NAME_ALT` | VARCHAR2 |  | Bank name (alternate) |
| `COUNTRY` | VARCHAR2 |  | Country |

## CE_GL_ACCOUNTS_CCID

Accounting accounts of a bank account

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BANK_ACCT_USE_ID` | NUMBER |  | Bank account use |
| `AP_ASSET_CCID` | NUMBER |  | Payables asset account |
| `AR_ASSET_CCID` | NUMBER |  | Receivables asset account |
| `ASSET_CODE_COMBINATION_ID` | NUMBER |  | Asset account |
| `BANK_CHARGES_CCID` | NUMBER |  | Bank charges account |
| `ON_ACCOUNT_CCID` | NUMBER |  | On-account receipts account |
| `REMITTANCE_CCID` | NUMBER |  | Remittance account |
| `UNAPPLIED_CCID` | NUMBER |  | Unapplied receipts account |
| `UNIDENTIFIED_CCID` | NUMBER |  | Unidentified receipts account |
| `XTR_ASSET_CCID` | NUMBER |  | Treasury asset account |
| `BANK_ERRORS_CCID` | NUMBER |  | Bank errors account * |
| `CASH_CLEARING_CCID` | NUMBER |  | Cash clearing account * |
| `FUTURE_DATED_PAYMENT_CCID` | NUMBER |  | Future dated payment account * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BANK_ACCT_USE_ID` | [`CE_BANK_ACCT_USES_ALL`](#ce_bank_acct_uses_all) | matches BANK_ACCT_USE_ID |
| `ASSET_CODE_COMBINATION_ID` | [`GL_CODE_COMBINATIONS`](01-genel-muhasebe.md#gl_code_combinations) | matches CODE_COMBINATION_ID |

## CE_STATEMENT_HEADERS

Bank statement headers

**Primary key:** `STATEMENT_HEADER_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `STATEMENT_HEADER_ID` | NUMBER |  | Statement header |
| `STATEMENT_NUMBER` | VARCHAR2 |  | Statement number |
| `STATEMENT_DATE` | DATE |  | Statement date |
| `BANK_ACCOUNT_ID` | NUMBER |  | Bank account |
| `CONTROL_BEGIN_BALANCE` | NUMBER |  | Statement opening balance |
| `CONTROL_END_BALANCE` | NUMBER |  | Statement closing balance |
| `GL_DATE` | DATE |  | Accounting (GL) date |
| `CREATED_BY` | NUMBER |  | Created by |
| `CREATION_DATE` | DATE |  | Creation date |
| `LAST_UPDATED_BY` | NUMBER |  | Last updated by |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BANK_ACCOUNT_ID` | [`CE_BANK_ACCOUNTS`](#ce_bank_accounts) | matches BANK_ACCOUNT_ID |

## CE_STATEMENT_LINES

Bank statement lines

**Primary key:** `STATEMENT_LINE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `STATEMENT_LINE_ID` | NUMBER |  | Statement line |
| `BANK_TRX_NUMBER` | VARCHAR2 |  | Bank transaction reference |
| `LINE_NUMBER` | NUMBER |  | Line no. |
| `STATEMENT_HEADER_ID` | NUMBER |  | Statement header |
| `STATUS` | VARCHAR2 |  | Status |
| `AMOUNT` | NUMBER |  | Amount |
| `TRX_CODE` | VARCHAR2 |  | Transaction code |
| `TRX_DATE` | DATE |  | Transaction date |
| `TRX_TYPE` | VARCHAR2 |  | Transaction type |
| `CURRENCY_CODE` | VARCHAR2 |  | Currency |
| `ORIGINAL_AMOUNT` | NUMBER |  | Original amount |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `STATEMENT_HEADER_ID` | [`CE_STATEMENT_HEADERS`](#ce_statement_headers) | matches STATEMENT_HEADER_ID |
| `CURRENCY_CODE` | [`FND_CURRENCIES`](21-kurulus.md#fnd_currencies) | matches CURRENCY_CODE |

## CE_STATEMENT_RECONCILS_ALL

Reconciliation of statement lines

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `STATEMENT_LINE_ID` | NUMBER |  | Statement line |
| `REFERENCE_ID` | NUMBER |  | Reference |
| `REFERENCE_TYPE` | VARCHAR2 |  | Reference type |
| `CURRENT_RECORD_FLAG` | VARCHAR2 |  | Is it the latest status record? |
| `STATUS_FLAG` | VARCHAR2 |  | Status flag |
| `AUTO_RECONCILED_FLAG` | VARCHAR2 |  | Matched automatically? * |
| `REQUEST_ID` | NUMBER |  | Request * |
| `CREATION_DATE` | DATE |  | Creation date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `STATEMENT_LINE_ID` | [`CE_STATEMENT_LINES`](#ce_statement_lines) | matches STATEMENT_LINE_ID |

## CE_STATEMENT_HEADERS_INT

Statement import headers

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BANK_ACCOUNT_NUM` | VARCHAR2 |  | Bank account number |
| `CURRENCY_CODE` | VARCHAR2 |  | Currency |
| `STATEMENT_NUMBER` | VARCHAR2 |  | Statement number |
| `STATEMENT_DATE` | DATE |  | Statement date * |
| `CONTROL_BEGIN_BALANCE` | NUMBER |  | Statement opening balance * |
| `CONTROL_END_BALANCE` | NUMBER |  | Statement closing balance * |
| `RECORD_STATUS_FLAG` | VARCHAR2 |  | Import status * |
| `ORG_ID` | NUMBER |  | Operating unit (org_id) * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CURRENCY_CODE` | [`FND_CURRENCIES`](21-kurulus.md#fnd_currencies) | matches CURRENCY_CODE |
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | matches ORGANIZATION_ID |

## CE_STATEMENT_LINES_INTERFACE

Statement import lines

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BANK_ACCOUNT_NUM` | VARCHAR2 |  | Bank account number * |
| `STATEMENT_NUMBER` | VARCHAR2 |  | Statement number * |
| `LINE_NUMBER` | NUMBER |  | Line no. * |
| `TRX_DATE` | DATE |  | Transaction date * |
| `TRX_CODE` | VARCHAR2 |  | Transaction code * |
| `EFFECTIVE_DATE` | DATE |  | Effective date * |
| `TRX_TEXT` | VARCHAR2 |  | Transaction description * |
| `INVOICE_TEXT` | VARCHAR2 |  | Invoice number given by the bank * |
| `CUSTOMER_TEXT` | VARCHAR2 |  | Customer name given by the bank * |
| `AMOUNT` | NUMBER |  | Amount * |
| `CURRENCY_CODE` | VARCHAR2 |  | Currency * |
| `BANK_TRX_NUMBER` | VARCHAR2 |  | Bank transaction reference * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CURRENCY_CODE` | [`FND_CURRENCIES`](21-kurulus.md#fnd_currencies) | matches CURRENCY_CODE |

## CE_PAYMENT_DOCUMENTS

Payment documents (check stocks)

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PAYMENT_DOCUMENT_ID` | NUMBER |  | Payment document |
| `PAYMENT_DOCUMENT_NAME` | VARCHAR2 |  | Payment document name |
| `ATTRIBUTE_CATEGORY` | VARCHAR2 |  | Attribute category * |
| `FORMAT_CODE` | VARCHAR2 |  | Format code * |
| `INTERNAL_BANK_ACCOUNT_ID` | NUMBER |  | Internal bank account * |
| `FIRST_AVAILABLE_DOCUMENT_NUM` | NUMBER |  | First available check number * |
| `LAST_AVAILABLE_DOCUMENT_NUMBER` | NUMBER |  | Last available check number * |
| `INACTIVE_DATE` | DATE |  | Inactive date * |

## CE_CASHFLOWS

Cash flow records

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CASHFLOW_AMOUNT` | NUMBER |  | Cash flow amount |
| `CASHFLOW_CURRENCY_CODE` | VARCHAR2 |  | Cash flow currency |
| `CASHFLOW_ID` | NUMBER |  | Cash flow |
| `BANK_TRXN_NUMBER` | VARCHAR2 |  | Bank transaction number |
| `BASE_AMOUNT` | NUMBER |  | Amount (ledger currency) |
| `CASHFLOW_BANK_ACCOUNT_ID` | NUMBER |  | Bank account of the cash flow |
| `CASHFLOW_DATE` | DATE |  | Cash flow date |
| `CASHFLOW_DIRECTION` | VARCHAR2 |  | Cash flow direction |
| `CASHFLOW_LEGAL_ENTITY_ID` | NUMBER |  | Legal entity of the cash flow |
| `CASHFLOW_STATUS_CODE` | VARCHAR2 |  | Cash flow status |
