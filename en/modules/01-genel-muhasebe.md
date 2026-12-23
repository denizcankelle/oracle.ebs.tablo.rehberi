# General Ledger (GL)

[← Home](../README.md) · [Türkçe](../../moduller/01-genel-muhasebe.md) · 32 tables

| Table | Description |
|---|---|
| [`GL_LEDGERS`](#gl_ledgers) | Ledgers: chart of accounts, calendar, currency |
| [`GL_SETS_OF_BOOKS`](#gl_sets_of_books) | Sets of books of release 11i (a view in release 12) |
| [`GL_LEDGER_SET_NORM_ASSIGN`](#gl_ledger_set_norm_assign) | Ledgers assigned to ledger sets |
| [`GL_CODE_COMBINATIONS`](#gl_code_combinations) | Accounts (segment combinations) |
| [`GL_CODE_COMBINATIONS_KFV`](#gl_code_combinations_kfv) | View with concatenated account segments |
| [`GL_JE_BATCHES`](#gl_je_batches) | Journal batches |
| [`GL_JE_HEADERS`](#gl_je_headers) | Journal entry headers |
| [`GL_JE_LINES`](#gl_je_lines) | Journal entry lines |
| [`GL_JE_SOURCES_TL`](#gl_je_sources_tl) | Journal sources (such as Payables, Receivables) |
| [`GL_JE_CATEGORIES_TL`](#gl_je_categories_tl) | Journal categories |
| [`GL_BALANCES`](#gl_balances) | Account balances by period |
| [`GL_DAILY_BALANCES`](#gl_daily_balances) | Daily and average account balances |
| [`GL_PERIODS`](#gl_periods) | Periods of the accounting calendar |
| [`GL_PERIOD_SETS`](#gl_period_sets) | Accounting calendars |
| [`GL_PERIOD_TYPES`](#gl_period_types) | Period types |
| [`GL_PERIOD_STATUSES`](#gl_period_statuses) | Open or closed status of periods by application |
| [`GL_IMPORT_REFERENCES`](#gl_import_references) | Link from a journal line to the subledger |
| [`GL_INTERFACE`](#gl_interface) | Journal import interface |
| [`GL_DAILY_RATES`](#gl_daily_rates) | Daily exchange rates |
| [`GL_DAILY_CONVERSION_TYPES`](#gl_daily_conversion_types) | Conversion rate types |
| [`GL_TRANSLATION_RATES`](#gl_translation_rates) | Translation rates by period |
| [`GL_BUDGETS`](#gl_budgets) | Budgets |
| [`GL_BUDGET_VERSIONS`](#gl_budget_versions) | Budget versions |
| [`GL_BUDGET_ENTITIES`](#gl_budget_entities) | Budget organizations |
| [`GL_BUDGET_ASSIGNMENTS`](#gl_budget_assignments) | Accounts assigned to budget organizations |
| [`GL_ENCUMBRANCE_TYPES`](#gl_encumbrance_types) | Encumbrance types |
| [`GL_BC_PACKETS`](#gl_bc_packets) | Budgetary control packets |
| [`GL_SUMMARY_TEMPLATES`](#gl_summary_templates) | Summary account templates |
| [`GL_ACCESS_SETS`](#gl_access_sets) | Data access sets |
| [`GL_JE_LINES_RECON`](#gl_je_lines_recon) | Reconciliation of journal lines |
| [`GL_ALLOC_BATCHES`](#gl_alloc_batches) | Allocation batches |
| [`GL_RECURRING_HEADERS`](#gl_recurring_headers) | Recurring journal headers |

## GL_LEDGERS

Ledgers: chart of accounts, calendar, currency

> Fields seen in queries, without a description: `GL_LEDGERS`, `LEDGER`

**Primary key:** `LEDGER_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LEDGER_ID` | NUMBER |  | Ledger |
| `NAME` | VARCHAR2 |  | Name |
| `CURRENCY_CODE` | VARCHAR2 |  | Currency |
| `SHORT_NAME` | VARCHAR2 |  | Short name |
| `PERIOD_SET_NAME` | VARCHAR2 |  | Period set name |
| `CHART_OF_ACCOUNTS_ID` | NUMBER |  | Chart of accounts |
| `ACCOUNTED_PERIOD_TYPE` | VARCHAR2 |  | Accounted period type |
| `LEDGER_CATEGORY_CODE` | VARCHAR2 |  | Ledger category (primary, secondary) |
| `OBJECT_TYPE_CODE` | VARCHAR2 |  | Object type |
| `DESCRIPTION` | VARCHAR2 |  | Description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CURRENCY_CODE` | [`FND_CURRENCIES`](21-kurulus.md#fnd_currencies) | matches CURRENCY_CODE |

## GL_SETS_OF_BOOKS

Sets of books of release 11i (a view in release 12)

> In release 12 the records are in `GL_LEDGERS`; this name is kept for backward compatibility.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `SET_OF_BOOKS_ID` | NUMBER |  | Set of books (11i) |
| `NAME` | VARCHAR2 |  | Name |
| `CURRENCY_CODE` | VARCHAR2 |  | Currency |
| `CHART_OF_ACCOUNTS_ID` | NUMBER |  | Chart of accounts |
| `SHORT_NAME` | VARCHAR2 |  | Short name |
| `ACCOUNTED_PERIOD_TYPE` | VARCHAR2 |  | Accounted period type |
| `PERIOD_SET_NAME` | VARCHAR2 |  | Period set name |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `SET_OF_BOOKS_ID` | [`GL_LEDGERS`](#gl_ledgers) | matches LEDGER_ID |
| `CURRENCY_CODE` | [`FND_CURRENCIES`](21-kurulus.md#fnd_currencies) | matches CURRENCY_CODE |

## GL_LEDGER_SET_NORM_ASSIGN

Ledgers assigned to ledger sets

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LEDGER_SET_ID` | NUMBER |  | Ledger set * |
| `LEDGER_ID` | NUMBER |  | Ledger * |
| `STATUS_CODE` | VARCHAR2 |  | Status * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `LEDGER_ID` | [`GL_LEDGERS`](#gl_ledgers) | matches LEDGER_ID |

## GL_CODE_COMBINATIONS

Accounts (segment combinations)

> Fields seen in queries, without a description: `ACCOUNT_TYPE`, `DETAIL_BUDGETING_ALLOWED_FLAG`

**Primary key:** `CODE_COMBINATION_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CODE_COMBINATION_ID` | NUMBER |  | Account combination ID |
| `CHART_OF_ACCOUNTS_ID` | NUMBER |  | Chart of accounts |
| `SUMMARY_FLAG` | VARCHAR2 |  | Summary flag |
| `DETAIL_POSTING_ALLOWED_FLAG` | VARCHAR2 |  | Detail posting allowed flag |
| `ENABLED_FLAG` | VARCHAR2 |  | Enabled flag |
| `END_DATE_ACTIVE` | DATE |  | End date active |
| `START_DATE_ACTIVE` | DATE |  | Start date active |
| `TEMPLATE_ID` | NUMBER |  | Template |
| `SEGMENT1` | VARCHAR2 |  | Segment 1 of the chart of accounts (its meaning depends on the setup) |
| `SEGMENT2` | VARCHAR2 |  | Segment 2 of the chart of accounts (its meaning depends on the setup) |
| `SEGMENT3` | VARCHAR2 |  | Segment 3 of the chart of accounts (its meaning depends on the setup) |
| `SEGMENT4` | VARCHAR2 |  | Segment 4 of the chart of accounts (its meaning depends on the setup) |
| `SEGMENT5` | VARCHAR2 |  | Segment 5 of the chart of accounts (its meaning depends on the setup) |
| `LAST_UPDATED_BY` | NUMBER |  | Last updated by |
| `LAST_UPDATE_DATE` | DATE |  | Last update date |

## GL_CODE_COMBINATIONS_KFV

View with concatenated account segments

> Fields seen in queries, without a description: `ALTERNATE_CODE_COMBINATION_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CONCATENATED_SEGMENTS` | VARCHAR2 |  | Concatenated segments |
| `CODE_COMBINATION_ID` | NUMBER |  | Account combination ID |
| `CHART_OF_ACCOUNTS_ID` | NUMBER |  | Chart of accounts |
| `GL_ACCOUNT_TYPE` | VARCHAR2 |  | GL account type |
| `SUMMARY_FLAG` | VARCHAR2 |  | Summary flag |
| `ENABLED_FLAG` | VARCHAR2 |  | Enabled flag |
| `END_DATE_ACTIVE` | DATE |  | End date active |
| `START_DATE_ACTIVE` | DATE |  | Start date active |
| `DETAIL_BUDGETING_ALLOWED` | VARCHAR2 |  | Detail budgeting allowed |
| `DETAIL_POSTING_ALLOWED` | VARCHAR2 |  | Detail posting allowed |
| `TEMPLATE_ID` | NUMBER |  | Template |
| `CONTEXT` | VARCHAR2 |  | Context |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CODE_COMBINATION_ID` | [`GL_CODE_COMBINATIONS`](#gl_code_combinations) | matches CODE_COMBINATION_ID |

## GL_JE_BATCHES

Journal batches

**Primary key:** `JE_BATCH_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `JE_BATCH_ID` | NUMBER |  | Journal batch |
| `NAME` | VARCHAR2 |  | Name |
| `STATUS` | VARCHAR2 |  | Status (P posted, U unposted) |
| `APPROVAL_STATUS_CODE` | VARCHAR2 |  | Approval status |
| `POSTED_DATE` | DATE |  | Posted date |
| `APPROVER_EMPLOYEE_ID` | NUMBER |  | Approver employee |
| `AVERAGE_JOURNAL_FLAG` | VARCHAR2 |  | Average journal flag |
| `BUDGETARY_CONTROL_STATUS` | VARCHAR2 |  | Budgetary control status |
| `POSTED_BY` | NUMBER |  | Posted by |
| `REQUEST_ID` | NUMBER |  | Request * |
| `RUNNING_TOTAL_DR` | NUMBER |  | Running debit total * |
| `CREATED_BY` | NUMBER |  | Created by |
| `CREATION_DATE` | DATE |  | Creation date |
| `LAST_UPDATED_BY` | NUMBER |  | Last updated by |
| `LAST_UPDATE_DATE` | DATE |  | Last update date |

## GL_JE_HEADERS

Journal entry headers

> Fields seen in queries, without a description: `JE_FROM_SLA_FLAG`

**Primary key:** `JE_HEADER_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `JE_HEADER_ID` | NUMBER |  | Journal entry |
| `DOC_SEQUENCE_VALUE` | NUMBER |  | Document sequence number |
| `JE_SOURCE` | VARCHAR2 |  | Journal source |
| `JE_CATEGORY` | VARCHAR2 |  | Journal category |
| `STATUS` | VARCHAR2 |  | Status (P posted, U unposted) |
| `PERIOD_NAME` | VARCHAR2 |  | Period name |
| `POSTED_DATE` | DATE |  | Posted date |
| `DEFAULT_EFFECTIVE_DATE` | DATE |  | Accounting (effective) date |
| `DESCRIPTION` | VARCHAR2 |  | Description |
| `NAME` | VARCHAR2 |  | Name |
| `ACTUAL_FLAG` | VARCHAR2 |  | Entry type: actual, budget or encumbrance |
| `CURRENCY_CODE` | VARCHAR2 |  | Currency |
| `LEDGER_ID` | NUMBER |  | Ledger |
| `JE_BATCH_ID` | NUMBER |  | Journal batch |
| `CURRENCY_CONVERSION_DATE` | DATE |  | Currency conversion date |
| `CURRENCY_CONVERSION_RATE` | NUMBER |  | Currency conversion rate |
| `CURRENCY_CONVERSION_TYPE` | VARCHAR2 |  | Currency conversion type |
| `ENCUMBRANCE_TYPE_ID` | NUMBER |  | Encumbrance type |
| `RUNNING_TOTAL_ACCOUNTED_CR` | NUMBER |  | Running credit total (ledger currency) |
| `RUNNING_TOTAL_ACCOUNTED_DR` | NUMBER |  | Running debit total (ledger currency) |
| `BUDGET_VERSION_ID` | NUMBER |  | Budget version |
| `TAX_STATUS_CODE` | VARCHAR2 |  | Tax status |
| `EXTERNAL_REFERENCE` | VARCHAR2 |  | External reference |
| `ACCRUAL_REV_JE_HEADER_ID` | NUMBER |  | Accrual reversal journal entry header |
| `ACCRUAL_REV_PERIOD_NAME` | VARCHAR2 |  | Accrual reversal period name |
| `ACCRUAL_REV_STATUS` | VARCHAR2 |  | Accrual reversal status |
| `RUNNING_TOTAL_CR` | NUMBER |  | Running credit total |
| `RUNNING_TOTAL_DR` | NUMBER |  | Running debit total |
| `ACCRUAL_REV_CHANGE_SIGN_FLAG` | VARCHAR2 |  | Accrual reversal change sign flag |
| `ACCRUAL_REV_EFFECTIVE_DATE` | DATE |  | Accrual reversal effective date |
| `DATE_CREATED` | DATE |  | Date created |
| `ORIGINATING_BAL_SEG_VALUE` | VARCHAR2 |  | Originating balancing segment value |
| `SET_OF_BOOKS_ID` | NUMBER |  | Set of books (11i) |
| `CLOSE_ACCT_SEQ_VALUE` | VARCHAR2 |  | Close sequence value |
| `DOC_SEQUENCE_ID` | NUMBER |  | Document sequence |
| `CREATED_BY` | NUMBER |  | Created by |
| `CREATION_DATE` | DATE |  | Creation date |
| `LAST_UPDATED_BY` | NUMBER |  | Last updated by |
| `LAST_UPDATE_DATE` | DATE |  | Last update date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CURRENCY_CODE` | [`FND_CURRENCIES`](21-kurulus.md#fnd_currencies) | matches CURRENCY_CODE |
| `LEDGER_ID` | [`GL_LEDGERS`](#gl_ledgers) | matches LEDGER_ID |
| `JE_BATCH_ID` | [`GL_JE_BATCHES`](#gl_je_batches) | matches JE_BATCH_ID |
| `ENCUMBRANCE_TYPE_ID` | [`GL_ENCUMBRANCE_TYPES`](#gl_encumbrance_types) | matches ENCUMBRANCE_TYPE_ID |
| `BUDGET_VERSION_ID` | [`GL_BUDGET_VERSIONS`](#gl_budget_versions) | matches BUDGET_VERSION_ID |
| `SET_OF_BOOKS_ID` | [`GL_LEDGERS`](#gl_ledgers) | matches LEDGER_ID |
| `DOC_SEQUENCE_ID` | [`FND_DOCUMENT_SEQUENCES`](22-sistem.md#fnd_document_sequences) | matches DOC_SEQUENCE_ID |

## GL_JE_LINES

Journal entry lines

> Fields seen in queries, without a description: `REFERENCE_10`, `STAT_AMOUNT`, `SUBLEDGER_DOC_SEQUENCE_ID`

**Primary key:** `JE_HEADER_ID, JE_LINE_NUM`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `JE_HEADER_ID` | NUMBER |  | Journal entry |
| `JE_LINE_NUM` | NUMBER |  | Journal line number |
| `ACCOUNTED_CR` | NUMBER |  | Credit (ledger currency) |
| `ACCOUNTED_DR` | NUMBER |  | Debit (ledger currency) |
| `ENTERED_CR` | NUMBER |  | Credit (transaction currency) |
| `ENTERED_DR` | NUMBER |  | Debit (transaction currency) |
| `CODE_COMBINATION_ID` | NUMBER |  | Account combination ID |
| `DESCRIPTION` | VARCHAR2 |  | Description |
| `PERIOD_NAME` | VARCHAR2 |  | Period name |
| `EFFECTIVE_DATE` | DATE |  | Effective date |
| `LEDGER_ID` | NUMBER |  | Ledger |
| `STATUS` | VARCHAR2 |  | Status (P posted, U unposted) |
| `TAX_CODE_ID` | NUMBER |  | Tax code |
| `CONTEXT` | VARCHAR2 |  | Context |
| `SUBLEDGER_DOC_SEQUENCE_VALUE` | NUMBER |  | Subledger document sequence value |
| `REFERENCE_6` | VARCHAR2 |  | Reference 6 (subledger) |
| `AMOUNT_INCLUDES_TAX_FLAG` | VARCHAR2 |  | Amount includes tax flag |
| `JGZZ_RECON_DATE_11I` | DATE |  | Reconciliation date (11i) |
| `JGZZ_RECON_REF_11I` | VARCHAR2 |  | Reconciliation reference (11i) |
| `REFERENCE_5` | VARCHAR2 |  | Reference 5 (subledger) |
| `REFERENCE_8` | VARCHAR2 |  | Reference 8 (subledger) |
| `TAXABLE_LINE_FLAG` | VARCHAR2 |  | Taxable line flag |
| `TAX_LINE_FLAG` | VARCHAR2 |  | Tax line flag |
| `TAX_TYPE_CODE` | VARCHAR2 |  | Tax type |
| `GL_SL_LINK_ID` | NUMBER |  | Subledger link ID |
| `REFERENCE_2` | VARCHAR2 |  | Reference 2 (subledger) |
| `CREATED_BY` | NUMBER |  | Created by |
| `CREATION_DATE` | DATE |  | Creation date |
| `LAST_UPDATED_BY` | NUMBER |  | Last updated by |
| `LAST_UPDATE_DATE` | DATE |  | Last update date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `JE_HEADER_ID` | [`GL_JE_HEADERS`](#gl_je_headers) | matches JE_HEADER_ID |
| `CODE_COMBINATION_ID` | [`GL_CODE_COMBINATIONS`](#gl_code_combinations) | matches CODE_COMBINATION_ID |
| `LEDGER_ID` | [`GL_LEDGERS`](#gl_ledgers) | matches LEDGER_ID |

## GL_JE_SOURCES_TL

Journal sources (such as Payables, Receivables)

> There is one row per language: filter on `LANGUAGE = USERENV('LANG')`.

> Fields seen in queries, without a description: `OVERRIDE_EDITS_FLAG`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `JE_SOURCE_NAME` | VARCHAR2 |  | Journal source (code) |
| `USER_JE_SOURCE_NAME` | VARCHAR2 |  | User journal entry source name |
| `DESCRIPTION` | VARCHAR2 |  | Description * |
| `JOURNAL_APPROVAL_FLAG` | VARCHAR2 |  | Is journal approval required? * |
| `LANGUAGE` | VARCHAR2 |  | Language * |
| `CREATED_BY` | NUMBER |  | Created by |
| `CREATION_DATE` | DATE |  | Creation date |
| `LAST_UPDATED_BY` | NUMBER |  | Last updated by |
| `LAST_UPDATE_DATE` | DATE |  | Last update date |

## GL_JE_CATEGORIES_TL

Journal categories

> There is one row per language: filter on `LANGUAGE = USERENV('LANG')`.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `JE_CATEGORY_NAME` | VARCHAR2 |  | Journal category (code) |
| `USER_JE_CATEGORY_NAME` | VARCHAR2 |  | User journal entry category name |
| `DESCRIPTION` | VARCHAR2 |  | Description * |
| `JE_CATEGORY_KEY` | VARCHAR2 |  | Category key * |
| `LANGUAGE` | VARCHAR2 |  | Language * |
| `CREATED_BY` | NUMBER |  | Created by |
| `CREATION_DATE` | DATE |  | Creation date |
| `LAST_UPDATED_BY` | NUMBER |  | Last updated by |
| `LAST_UPDATE_DATE` | DATE |  | Last update date |

## GL_BALANCES

Account balances by period

> Fields seen in queries, without a description: `BEGIN_BALANCE_CR_BEQ`, `BEGIN_BALANCE_DR_BEQ`, `PERIOD_NET_CR_BEQ`, `PERIOD_NET_DR_BEQ`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CODE_COMBINATION_ID` | NUMBER |  | Account combination ID |
| `ACTUAL_FLAG` | VARCHAR2 |  | Entry type: actual, budget or encumbrance |
| `CURRENCY_CODE` | VARCHAR2 |  | Currency |
| `LEDGER_ID` | NUMBER |  | Ledger |
| `PERIOD_NAME` | VARCHAR2 |  | Period name |
| `PERIOD_NET_CR` | NUMBER |  | Credit activity of the period |
| `PERIOD_NET_DR` | NUMBER |  | Debit activity of the period |
| `BEGIN_BALANCE_CR` | NUMBER |  | Opening credit balance |
| `BEGIN_BALANCE_DR` | NUMBER |  | Opening debit balance |
| `TRANSLATED_FLAG` | VARCHAR2 |  | Is it a translated balance? |
| `BUDGET_VERSION_ID` | NUMBER |  | Budget version |
| `TEMPLATE_ID` | NUMBER |  | Template |
| `ENCUMBRANCE_TYPE_ID` | NUMBER |  | Encumbrance type |
| `PERIOD_YEAR` | NUMBER |  | Period year |
| `SET_OF_BOOKS_ID` | NUMBER |  | Set of books (11i) |
| `LAST_UPDATED_BY` | NUMBER |  | Last updated by |
| `LAST_UPDATE_DATE` | DATE |  | Last update date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CODE_COMBINATION_ID` | [`GL_CODE_COMBINATIONS`](#gl_code_combinations) | matches CODE_COMBINATION_ID |
| `CURRENCY_CODE` | [`FND_CURRENCIES`](21-kurulus.md#fnd_currencies) | matches CURRENCY_CODE |
| `LEDGER_ID` | [`GL_LEDGERS`](#gl_ledgers) | matches LEDGER_ID |
| `BUDGET_VERSION_ID` | [`GL_BUDGET_VERSIONS`](#gl_budget_versions) | matches BUDGET_VERSION_ID |
| `ENCUMBRANCE_TYPE_ID` | [`GL_ENCUMBRANCE_TYPES`](#gl_encumbrance_types) | matches ENCUMBRANCE_TYPE_ID |
| `SET_OF_BOOKS_ID` | [`GL_LEDGERS`](#gl_ledgers) | matches LEDGER_ID |

## GL_DAILY_BALANCES

Daily and average account balances

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LEDGER_ID` | NUMBER |  | Ledger * |
| `CODE_COMBINATION_ID` | NUMBER |  | Account combination ID * |
| `CURRENCY_CODE` | VARCHAR2 |  | Currency * |
| `CURRENCY_TYPE` | VARCHAR2 |  | Currency type (entered, functional, translated) * |
| `ACTUAL_FLAG` | VARCHAR2 |  | Entry type: actual, budget or encumbrance * |
| `PERIOD_NAME` | VARCHAR2 |  | Period name * |
| `PERIOD_START_DATE` | DATE |  | Period start date * |
| `PERIOD_END_DATE` | DATE |  | Period end date * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `LEDGER_ID` | [`GL_LEDGERS`](#gl_ledgers) | matches LEDGER_ID |
| `CODE_COMBINATION_ID` | [`GL_CODE_COMBINATIONS`](#gl_code_combinations) | matches CODE_COMBINATION_ID |
| `CURRENCY_CODE` | [`FND_CURRENCIES`](21-kurulus.md#fnd_currencies) | matches CURRENCY_CODE |

## GL_PERIODS

Periods of the accounting calendar

**Primary key:** `PERIOD_SET_NAME, PERIOD_NAME`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PERIOD_SET_NAME` | VARCHAR2 |  | Period set name |
| `PERIOD_NAME` | VARCHAR2 |  | Period name |
| `END_DATE` | DATE |  | End date |
| `START_DATE` | DATE |  | Start date |
| `PERIOD_NUM` | NUMBER |  | Period number |
| `PERIOD_TYPE` | VARCHAR2 |  | Period type |
| `ADJUSTMENT_PERIOD_FLAG` | VARCHAR2 |  | Adjustment period flag |
| `PERIOD_YEAR` | NUMBER |  | Period year |
| `ENTERED_PERIOD_NAME` | VARCHAR2 |  | Entered period name |
| `QUARTER_NUM` | NUMBER |  | Quarter number |
| `CREATED_BY` | NUMBER |  | Created by |
| `CREATION_DATE` | DATE |  | Creation date |
| `LAST_UPDATED_BY` | NUMBER |  | Last updated by |
| `LAST_UPDATE_DATE` | DATE |  | Last update date |

## GL_PERIOD_SETS

Accounting calendars

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PERIOD_SET_NAME` | VARCHAR2 |  | Period set name * |
| `DESCRIPTION` | VARCHAR2 |  | Description * |
| `SECURITY_FLAG` | VARCHAR2 |  | Is access restricted? * |

## GL_PERIOD_TYPES

Period types

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PERIOD_TYPE` | VARCHAR2 |  | Period type |
| `USER_PERIOD_TYPE` | VARCHAR2 |  | User period type |
| `NUMBER_PER_FISCAL_YEAR` | NUMBER |  | Periods per fiscal year |
| `YEAR_TYPE_IN_NAME` | VARCHAR2 |  | Year used in the period name |
| `DESCRIPTION` | VARCHAR2 |  | Description * |

## GL_PERIOD_STATUSES

Open or closed status of periods by application

> Fields seen in queries, without a description: `START_PERIOD`

**Primary key:** `APPLICATION_ID, LEDGER_ID, PERIOD_NAME`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `APPLICATION_ID` | NUMBER |  | Application |
| `LEDGER_ID` | NUMBER |  | Ledger |
| `PERIOD_NAME` | VARCHAR2 |  | Period name |
| `END_DATE` | DATE |  | End date |
| `CLOSING_STATUS` | VARCHAR2 |  | Period status (O open, C closed, F future, N never opened, P permanently closed) |
| `SET_OF_BOOKS_ID` | NUMBER |  | Set of books (11i) |
| `START_DATE` | DATE |  | Start date |
| `PERIOD_YEAR` | NUMBER |  | Period year |
| `ADJUSTMENT_PERIOD_FLAG` | VARCHAR2 |  | Adjustment period flag |
| `EFFECTIVE_PERIOD_NUM` | NUMBER |  | Effective period number |
| `PERIOD_NUM` | NUMBER |  | Period number |
| `CREATED_BY` | NUMBER |  | Created by |
| `CREATION_DATE` | DATE |  | Creation date |
| `LAST_UPDATED_BY` | NUMBER |  | Last updated by |
| `LAST_UPDATE_DATE` | DATE |  | Last update date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `APPLICATION_ID` | [`FND_APPLICATION`](22-sistem.md#fnd_application) | matches APPLICATION_ID |
| `LEDGER_ID` | [`GL_LEDGERS`](#gl_ledgers) | matches LEDGER_ID |
| `SET_OF_BOOKS_ID` | [`GL_LEDGERS`](#gl_ledgers) | matches LEDGER_ID |

## GL_IMPORT_REFERENCES

Link from a journal line to the subledger

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `JE_HEADER_ID` | NUMBER |  | Journal entry |
| `GL_SL_LINK_ID` | NUMBER |  | Subledger link ID |
| `JE_LINE_NUM` | NUMBER |  | Journal line number |
| `GL_SL_LINK_TABLE` | VARCHAR2 |  | Subledger link table |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `JE_HEADER_ID` | [`GL_JE_HEADERS`](#gl_je_headers) | matches JE_HEADER_ID |

## GL_INTERFACE

Journal import interface

> Fields seen in queries, without a description: `REFERENCE1`, `REFERENCE4`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `USER_JE_SOURCE_NAME` | VARCHAR2 |  | User journal entry source name |
| `ACCOUNTING_DATE` | DATE |  | Accounting date |
| `STATUS` | VARCHAR2 |  | Status |
| `ACCOUNTED_CR` | NUMBER |  | Credit (ledger currency) |
| `ACCOUNTED_DR` | NUMBER |  | Debit (ledger currency) |
| `ENTERED_CR` | NUMBER |  | Credit (transaction currency) |
| `ENTERED_DR` | NUMBER |  | Debit (transaction currency) |
| `LEDGER_ID` | NUMBER |  | Ledger |
| `SET_OF_BOOKS_ID` | NUMBER |  | Set of books (11i) |
| `ACTUAL_FLAG` | VARCHAR2 |  | Entry type: actual, budget or encumbrance |
| `CODE_COMBINATION_ID` | NUMBER |  | Account combination ID |
| `CURRENCY_CODE` | VARCHAR2 |  | Currency |
| `DATE_CREATED` | DATE |  | Date created |
| `GROUP_ID` | NUMBER |  | Group |
| `REQUEST_ID` | NUMBER |  | Request |
| `TRANSACTION_DATE` | DATE |  | Transaction date |
| `USER_JE_CATEGORY_NAME` | VARCHAR2 |  | User journal entry category name |
| `ENCUMBRANCE_TYPE_ID` | NUMBER |  | Encumbrance type * |
| `PERIOD_NAME` | VARCHAR2 |  | Period name * |
| `CREATED_BY` | NUMBER |  | Created by |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `LEDGER_ID` | [`GL_LEDGERS`](#gl_ledgers) | matches LEDGER_ID |
| `SET_OF_BOOKS_ID` | [`GL_LEDGERS`](#gl_ledgers) | matches LEDGER_ID |
| `CODE_COMBINATION_ID` | [`GL_CODE_COMBINATIONS`](#gl_code_combinations) | matches CODE_COMBINATION_ID |
| `CURRENCY_CODE` | [`FND_CURRENCIES`](21-kurulus.md#fnd_currencies) | matches CURRENCY_CODE |
| `ENCUMBRANCE_TYPE_ID` | [`GL_ENCUMBRANCE_TYPES`](#gl_encumbrance_types) | matches ENCUMBRANCE_TYPE_ID |

## GL_DAILY_RATES

Daily exchange rates

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CONVERSION_TYPE` | VARCHAR2 |  | Rate type |
| `CONVERSION_RATE` | NUMBER |  | Exchange rate |
| `TO_CURRENCY` | VARCHAR2 |  | To currency |
| `FROM_CURRENCY` | VARCHAR2 |  | From currency |
| `CONVERSION_DATE` | DATE |  | Rate date |
| `CREATED_BY` | NUMBER |  | Created by |
| `CREATION_DATE` | DATE |  | Creation date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `TO_CURRENCY` | [`FND_CURRENCIES`](21-kurulus.md#fnd_currencies) | matches CURRENCY_CODE |
| `FROM_CURRENCY` | [`FND_CURRENCIES`](21-kurulus.md#fnd_currencies) | matches CURRENCY_CODE |

## GL_DAILY_CONVERSION_TYPES

Conversion rate types

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `USER_CONVERSION_TYPE` | VARCHAR2 |  | User conversion type |
| `CONVERSION_TYPE` | VARCHAR2 |  | Rate type |
| `DESCRIPTION` | VARCHAR2 |  | Description * |

## GL_TRANSLATION_RATES

Translation rates by period

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `SET_OF_BOOKS_ID` | NUMBER |  | Set of books (11i) * |
| `PERIOD_NAME` | VARCHAR2 |  | Period name * |
| `TO_CURRENCY_CODE` | VARCHAR2 |  | Target currency (translation) * |
| `ACTUAL_FLAG` | VARCHAR2 |  | Entry type: actual, budget or encumbrance * |
| `AVG_RATE` | NUMBER |  | Average rate * |
| `EOP_RATE` | NUMBER |  | Period end rate * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `SET_OF_BOOKS_ID` | [`GL_LEDGERS`](#gl_ledgers) | matches LEDGER_ID |

## GL_BUDGETS

Budgets

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BUDGET_NAME` | VARCHAR2 |  | Budget name * |
| `BUDGET_TYPE` | VARCHAR2 |  | Budget type * |
| `LEDGER_ID` | NUMBER |  | Ledger * |
| `STATUS` | VARCHAR2 |  | Status * |
| `DATE_CREATED` | DATE |  | Date created * |
| `REQUIRE_BUDGET_JOURNALS_FLAG` | VARCHAR2 |  | Are budget journals required? * |
| `FIRST_VALID_PERIOD_NAME` | VARCHAR2 |  | First period of the budget * |
| `LAST_VALID_PERIOD_NAME` | VARCHAR2 |  | Last period of the budget * |
| `DESCRIPTION` | VARCHAR2 |  | Description * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `LEDGER_ID` | [`GL_LEDGERS`](#gl_ledgers) | matches LEDGER_ID |

## GL_BUDGET_VERSIONS

Budget versions

**Primary key:** `BUDGET_VERSION_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BUDGET_VERSION_ID` | NUMBER |  | Budget version |
| `BUDGET_NAME` | VARCHAR2 |  | Budget name |
| `BUDGET_TYPE` | VARCHAR2 |  | Budget type * |
| `STATUS` | VARCHAR2 |  | Status * |
| `DATE_CREATED` | DATE |  | Date created * |
| `DESCRIPTION` | VARCHAR2 |  | Description * |

## GL_BUDGET_ENTITIES

Budget organizations

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BUDGET_ENTITY_ID` | NUMBER |  | Budget organization |
| `LEDGER_ID` | NUMBER |  | Ledger |
| `NAME` | VARCHAR2 |  | Name |
| `DESCRIPTION` | VARCHAR2 |  | Description * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `LEDGER_ID` | [`GL_LEDGERS`](#gl_ledgers) | matches LEDGER_ID |

## GL_BUDGET_ASSIGNMENTS

Accounts assigned to budget organizations

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LEDGER_ID` | NUMBER |  | Ledger * |
| `BUDGET_ENTITY_ID` | NUMBER |  | Budget organization * |
| `CURRENCY_CODE` | VARCHAR2 |  | Currency * |
| `CODE_COMBINATION_ID` | NUMBER |  | Account combination ID * |
| `RANGE_ID` | NUMBER |  | Account range * |
| `ENTRY_CODE` | VARCHAR2 |  | Entry type * |
| `ORDERING_VALUE` | NUMBER |  | Ordering value * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `LEDGER_ID` | [`GL_LEDGERS`](#gl_ledgers) | matches LEDGER_ID |
| `CURRENCY_CODE` | [`FND_CURRENCIES`](21-kurulus.md#fnd_currencies) | matches CURRENCY_CODE |
| `CODE_COMBINATION_ID` | [`GL_CODE_COMBINATIONS`](#gl_code_combinations) | matches CODE_COMBINATION_ID |

## GL_ENCUMBRANCE_TYPES

Encumbrance types

**Primary key:** `ENCUMBRANCE_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ENCUMBRANCE_TYPE_ID` | NUMBER |  | Encumbrance type |
| `ENCUMBRANCE_TYPE` | VARCHAR2 |  | Encumbrance type |
| `ENABLED_FLAG` | VARCHAR2 |  | Enabled flag * |
| `DESCRIPTION` | VARCHAR2 |  | Description * |

## GL_BC_PACKETS

Budgetary control packets

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PACKET_ID` | NUMBER |  | Control packet * |
| `LEDGER_ID` | NUMBER |  | Ledger * |
| `CODE_COMBINATION_ID` | NUMBER |  | Account combination ID * |
| `ACTUAL_FLAG` | VARCHAR2 |  | Entry type: actual, budget or encumbrance * |
| `PERIOD_NAME` | VARCHAR2 |  | Period name * |
| `PERIOD_YEAR` | NUMBER |  | Period year * |
| `PERIOD_NUM` | NUMBER |  | Period number * |
| `BUDGET_VERSION_ID` | NUMBER |  | Budget version * |
| `ENTERED_DR` | NUMBER |  | Debit (transaction currency) * |
| `ENTERED_CR` | NUMBER |  | Credit (transaction currency) * |
| `ACCOUNTED_DR` | NUMBER |  | Debit (ledger currency) * |
| `ACCOUNTED_CR` | NUMBER |  | Credit (ledger currency) * |
| `STATUS_CODE` | VARCHAR2 |  | Status * |
| `RESULT_CODE` | VARCHAR2 |  | Result code * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `LEDGER_ID` | [`GL_LEDGERS`](#gl_ledgers) | matches LEDGER_ID |
| `CODE_COMBINATION_ID` | [`GL_CODE_COMBINATIONS`](#gl_code_combinations) | matches CODE_COMBINATION_ID |

## GL_SUMMARY_TEMPLATES

Summary account templates

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `TEMPLATE_ID` | NUMBER |  | Template |
| `TEMPLATE_NAME` | VARCHAR2 |  | Template name |
| `CONCATENATED_DESCRIPTION` | VARCHAR2 |  | Concatenated description |
| `LEDGER_ID` | NUMBER |  | Ledger |
| `START_ACTUALS_PERIOD_NAME` | VARCHAR2 |  | Start actuals period name |
| `DESCRIPTION` | VARCHAR2 |  | Description |
| `STATUS` | VARCHAR2 |  | Status |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `LEDGER_ID` | [`GL_LEDGERS`](#gl_ledgers) | matches LEDGER_ID |

## GL_ACCESS_SETS

Data access sets

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ACCESS_SET_ID` | NUMBER |  | Access set |
| `CHART_OF_ACCOUNTS_ID` | NUMBER |  | Chart of accounts |
| `NAME` | VARCHAR2 |  | Name * |
| `DESCRIPTION` | VARCHAR2 |  | Description * |
| `PERIOD_SET_NAME` | VARCHAR2 |  | Period set name * |
| `ACCOUNTED_PERIOD_TYPE` | VARCHAR2 |  | Accounted period type * |
| `SECURITY_SEGMENT_CODE` | VARCHAR2 |  | Segment used for security * |
| `DEFAULT_LEDGER_ID` | NUMBER |  | Default ledger * |
| `ENABLED_FLAG` | VARCHAR2 |  | Enabled flag * |
| `AUTOMATICALLY_CREATED_FLAG` | VARCHAR2 |  | Created by the system? * |

## GL_JE_LINES_RECON

Reconciliation of journal lines

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `JGZZ_RECON_REF` | VARCHAR2 |  | Reconciliation reference |
| `JGZZ_RECON_DATE` | DATE |  | Reconciliation date |
| `JE_HEADER_ID` | NUMBER |  | Journal entry |
| `JE_LINE_NUM` | NUMBER |  | Journal line number |
| `JGZZ_RECON_ID` | NUMBER |  | Reconciliation record * |
| `JGZZ_RECON_STATUS` | VARCHAR2 |  | Reconciliation status * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `JE_HEADER_ID` | [`GL_JE_HEADERS`](#gl_je_headers) | matches JE_HEADER_ID |

## GL_ALLOC_BATCHES

Allocation batches

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ALLOCATION_BATCH_ID` | NUMBER |  | Allocation batch (GL) * |
| `NAME` | VARCHAR2 |  | Name * |
| `CHART_OF_ACCOUNTS_ID` | NUMBER |  | Chart of accounts * |
| `VALIDATION_STATUS` | VARCHAR2 |  | Validation status * |
| `ACTUAL_FLAG` | VARCHAR2 |  | Entry type: actual, budget or encumbrance * |
| `DESCRIPTION` | VARCHAR2 |  | Description * |

## GL_RECURRING_HEADERS

Recurring journal headers

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `RECURRING_HEADER_ID` | NUMBER |  | Recurring journal * |
| `RECURRING_BATCH_ID` | NUMBER |  | Recurring journal batch * |
| `NAME` | VARCHAR2 |  | Name * |
| `LEDGER_ID` | NUMBER |  | Ledger * |
| `JE_CATEGORY_NAME` | VARCHAR2 |  | Journal category (code) * |
| `CURRENCY_CODE` | VARCHAR2 |  | Currency * |
| `ENABLED_FLAG` | VARCHAR2 |  | Enabled flag * |
| `START_DATE_ACTIVE` | DATE |  | Start date active * |
| `END_DATE_ACTIVE` | DATE |  | End date active * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `LEDGER_ID` | [`GL_LEDGERS`](#gl_ledgers) | matches LEDGER_ID |
| `CURRENCY_CODE` | [`FND_CURRENCIES`](21-kurulus.md#fnd_currencies) | matches CURRENCY_CODE |
