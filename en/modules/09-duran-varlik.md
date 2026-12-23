# Fixed Assets (FA)

[← Home](../README.md) · [Türkçe](../../moduller/09-duran-varlik.md) · 20 tables

| Table | Description |
|---|---|
| [`FA_ADDITIONS_B`](#fa_additions_b) | Assets |
| [`FA_ADDITIONS_TL`](#fa_additions_tl) | Asset descriptions |
| [`FA_BOOKS`](#fa_books) | Financial data of assets by book |
| [`FA_BOOK_CONTROLS`](#fa_book_controls) | Asset book definitions |
| [`FA_CATEGORIES_B`](#fa_categories_b) | Asset categories |
| [`FA_CATEGORY_BOOKS`](#fa_category_books) | Category accounts by book |
| [`FA_ASSET_HISTORY`](#fa_asset_history) | Category and unit history of an asset |
| [`FA_DISTRIBUTION_HISTORY`](#fa_distribution_history) | Location, employee and expense account history |
| [`FA_TRANSACTION_HEADERS`](#fa_transaction_headers) | Asset transactions |
| [`FA_ADJUSTMENTS`](#fa_adjustments) | Asset accounting entries |
| [`FA_RETIREMENTS`](#fa_retirements) | Asset retirements |
| [`FA_DEPRN_SUMMARY`](#fa_deprn_summary) | Depreciation summary by asset |
| [`FA_DEPRN_DETAIL`](#fa_deprn_detail) | Depreciation details by distribution |
| [`FA_DEPRN_PERIODS`](#fa_deprn_periods) | Depreciation periods |
| [`FA_LOCATIONS`](#fa_locations) | Asset locations |
| [`FA_MASS_ADDITIONS`](#fa_mass_additions) | Mass additions |
| [`FA_ASSET_INVOICES`](#fa_asset_invoices) | Invoices linked to assets |
| [`FA_ASSET_KEYWORDS`](#fa_asset_keywords) | Asset keys |
| [`FA_METHODS`](#fa_methods) | Depreciation methods |
| [`FA_LOOKUPS`](#fa_lookups) | Asset lookup codes |

## FA_ADDITIONS_B

Assets

> Fields seen in queries, without a description: `CURRENT_UNITS`, `NEW_USED`, `OWNED_LEASED`, `PARENT_ASSET_ID`, `PROPERTY_1245_1250_CODE`, `PROPERTY_TYPE_CODE`

**Primary key:** `ASSET_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ASSET_ID` | NUMBER |  | Asset |
| `ASSET_NUMBER` | VARCHAR2 |  | Asset number |
| `ASSET_KEY_CCID` | NUMBER |  | Asset key |
| `ASSET_TYPE` | VARCHAR2 |  | Asset type |
| `TAG_NUMBER` | VARCHAR2 |  | Tag number |
| `IN_USE_FLAG` | VARCHAR2 |  | In use flag |
| `SERIAL_NUMBER` | VARCHAR2 |  | Serial number |
| `ASSET_CATEGORY_ID` | NUMBER |  | Asset category |
| `MANUFACTURER_NAME` | VARCHAR2 |  | Manufacturer name |
| `MODEL_NUMBER` | VARCHAR2 |  | Model number |
| `CREATION_DATE` | DATE |  | Creation date |
| `LAST_UPDATED_BY` | NUMBER |  | Last updated by |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ASSET_CATEGORY_ID` | [`FA_CATEGORIES_B`](#fa_categories_b) | matches CATEGORY_ID |

## FA_ADDITIONS_TL

Asset descriptions

> There is one row per language: filter on `LANGUAGE = USERENV('LANG')`.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ASSET_ID` | NUMBER |  | Asset |
| `DESCRIPTION` | VARCHAR2 |  | Description |
| `LANGUAGE` | VARCHAR2 |  | Language |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ASSET_ID` | [`FA_ADDITIONS_B`](#fa_additions_b) | matches ASSET_ID |

## FA_BOOKS

Financial data of assets by book

> Fields seen in queries, without a description: `ADJUSTED_COST`, `ADJUSTED_RATE`, `BONUS_RULE`, `GROUP_ASSET_ID`, `PRORATE_DATE`, `RECOVERABLE_COST`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BOOK_TYPE_CODE` | VARCHAR2 |  | Book type |
| `ASSET_ID` | NUMBER |  | Asset |
| `DATE_PLACED_IN_SERVICE` | DATE |  | Date placed in service |
| `COST` | NUMBER |  | Cost |
| `DATE_INEFFECTIVE` | DATE |  | Effective until (timestamp) |
| `PERIOD_COUNTER_FULLY_RETIRED` | NUMBER |  | Period counter fully retired |
| `DEPRN_METHOD_CODE` | VARCHAR2 |  | Depreciation method |
| `LIFE_IN_MONTHS` | NUMBER |  | Life (months) |
| `DATE_EFFECTIVE` | DATE |  | Effective from (timestamp) |
| `TRANSACTION_HEADER_ID_IN` | NUMBER |  | Asset transaction that opened the record |
| `ORIGINAL_COST` | NUMBER |  | Original cost |
| `SALVAGE_VALUE` | NUMBER |  | Salvage value |
| `TRANSACTION_HEADER_ID_OUT` | NUMBER |  | Asset transaction that closed the record |
| `DEPRECIATE_FLAG` | VARCHAR2 |  | Depreciate flag |
| `PRORATE_CONVENTION_CODE` | VARCHAR2 |  | Prorate convention |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BOOK_TYPE_CODE` | [`FA_BOOK_CONTROLS`](#fa_book_controls) | matches BOOK_TYPE_CODE |
| `ASSET_ID` | [`FA_ADDITIONS_B`](#fa_additions_b) | matches ASSET_ID |

## FA_BOOK_CONTROLS

Asset book definitions

**Primary key:** `BOOK_TYPE_CODE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BOOK_TYPE_CODE` | VARCHAR2 |  | Book type |
| `DISTRIBUTION_SOURCE_BOOK` | VARCHAR2 |  | Distribution source book |
| `SET_OF_BOOKS_ID` | NUMBER |  | Set of books (11i) |
| `BOOK_CLASS` | VARCHAR2 |  | Book class |
| `BOOK_TYPE_NAME` | VARCHAR2 |  | Book type name |
| `CURRENT_FISCAL_YEAR` | NUMBER |  | Current fiscal year |
| `ACCOUNTING_FLEX_STRUCTURE` | NUMBER |  | Accounting flexfield structure |
| `FISCAL_YEAR_NAME` | VARCHAR2 |  | Fiscal year name |
| `INITIAL_PERIOD_COUNTER` | NUMBER |  | Initial period counter |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `SET_OF_BOOKS_ID` | [`GL_LEDGERS`](01-genel-muhasebe.md#gl_ledgers) | matches LEDGER_ID |

## FA_CATEGORIES_B

Asset categories

**Primary key:** `CATEGORY_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CATEGORY_ID` | NUMBER |  | Category |
| `ENABLED_FLAG` | VARCHAR2 |  | Enabled flag * |
| `END_DATE_ACTIVE` | DATE |  | End date active * |
| `START_DATE_ACTIVE` | DATE |  | Start date active * |
| `SEGMENT1` | VARCHAR2 |  | First segment |
| `SEGMENT2` | VARCHAR2 |  | Second segment |

## FA_CATEGORY_BOOKS

Category accounts by book

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BOOK_TYPE_CODE` | VARCHAR2 |  | Book type |
| `CATEGORY_ID` | NUMBER |  | Category |
| `ASSET_COST_ACCT` | VARCHAR2 |  | Asset cost account |
| `CIP_COST_ACCT` | VARCHAR2 |  | Construction-in-process account |
| `DEPRN_RESERVE_ACCT` | VARCHAR2 |  | Accumulated depreciation account |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BOOK_TYPE_CODE` | [`FA_BOOK_CONTROLS`](#fa_book_controls) | matches BOOK_TYPE_CODE |
| `CATEGORY_ID` | [`FA_CATEGORIES_B`](#fa_categories_b) | matches CATEGORY_ID |

## FA_ASSET_HISTORY

Category and unit history of an asset

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ASSET_ID` | NUMBER |  | Asset |
| `CATEGORY_ID` | NUMBER |  | Category |
| `DATE_EFFECTIVE` | DATE |  | Effective from (timestamp) |
| `DATE_INEFFECTIVE` | DATE |  | Effective until (timestamp) |
| `ASSET_TYPE` | VARCHAR2 |  | Asset type |
| `UNITS` | NUMBER |  | Units |
| `TRANSACTION_HEADER_ID_IN` | NUMBER |  | Asset transaction that opened the record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ASSET_ID` | [`FA_ADDITIONS_B`](#fa_additions_b) | matches ASSET_ID |
| `CATEGORY_ID` | [`FA_CATEGORIES_B`](#fa_categories_b) | matches CATEGORY_ID |

## FA_DISTRIBUTION_HISTORY

Location, employee and expense account history

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CODE_COMBINATION_ID` | NUMBER |  | Account combination ID |
| `ASSET_ID` | NUMBER |  | Asset |
| `DATE_INEFFECTIVE` | DATE |  | Effective until (timestamp) |
| `BOOK_TYPE_CODE` | VARCHAR2 |  | Book type |
| `DISTRIBUTION_ID` | NUMBER |  | Distribution |
| `DATE_EFFECTIVE` | DATE |  | Effective from (timestamp) |
| `LOCATION_ID` | NUMBER |  | Asset location |
| `UNITS_ASSIGNED` | NUMBER |  | Units assigned |
| `ASSIGNED_TO` | VARCHAR2 |  | Assigned to |
| `TRANSACTION_HEADER_ID_IN` | NUMBER |  | Asset transaction that opened the record |
| `TRANSACTION_HEADER_ID_OUT` | NUMBER |  | Asset transaction that closed the record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CODE_COMBINATION_ID` | [`GL_CODE_COMBINATIONS`](01-genel-muhasebe.md#gl_code_combinations) | matches CODE_COMBINATION_ID |
| `ASSET_ID` | [`FA_ADDITIONS_B`](#fa_additions_b) | matches ASSET_ID |
| `BOOK_TYPE_CODE` | [`FA_BOOK_CONTROLS`](#fa_book_controls) | matches BOOK_TYPE_CODE |
| `LOCATION_ID` | [`FA_LOCATIONS`](#fa_locations) | matches LOCATION_ID |

## FA_TRANSACTION_HEADERS

Asset transactions

**Primary key:** `TRANSACTION_HEADER_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `TRANSACTION_HEADER_ID` | NUMBER |  | Asset transaction |
| `ASSET_ID` | NUMBER |  | Asset |
| `DATE_EFFECTIVE` | DATE |  | Effective from (timestamp) |
| `BOOK_TYPE_CODE` | VARCHAR2 |  | Book type |
| `TRANSACTION_TYPE_CODE` | VARCHAR2 |  | Transaction type |
| `EVENT_ID` | NUMBER |  | Event |
| `TRANSACTION_DATE_ENTERED` | DATE |  | Transaction date entered |
| `TRANSACTION_NAME` | VARCHAR2 |  | Transaction name |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ASSET_ID` | [`FA_ADDITIONS_B`](#fa_additions_b) | matches ASSET_ID |
| `BOOK_TYPE_CODE` | [`FA_BOOK_CONTROLS`](#fa_book_controls) | matches BOOK_TYPE_CODE |
| `EVENT_ID` | [`XLA_EVENTS`](02-alt-defter.md#xla_events) | matches EVENT_ID |

## FA_ADJUSTMENTS

Asset accounting entries

> Fields seen in queries, without a description: `ADJUSTMENT_LINE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ADJUSTMENT_TYPE` | VARCHAR2 |  | Adjustment type |
| `BOOK_TYPE_CODE` | VARCHAR2 |  | Book type |
| `DEBIT_CREDIT_FLAG` | VARCHAR2 |  | Debit credit flag |
| `DISTRIBUTION_ID` | NUMBER |  | Distribution |
| `PERIOD_COUNTER_CREATED` | NUMBER |  | Period counter created |
| `ADJUSTMENT_AMOUNT` | NUMBER |  | Adjustment amount |
| `ASSET_ID` | NUMBER |  | Asset |
| `SOURCE_TYPE_CODE` | VARCHAR2 |  | Source type |
| `TRANSACTION_HEADER_ID` | NUMBER |  | Asset transaction |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BOOK_TYPE_CODE` | [`FA_BOOK_CONTROLS`](#fa_book_controls) | matches BOOK_TYPE_CODE |
| `ASSET_ID` | [`FA_ADDITIONS_B`](#fa_additions_b) | matches ASSET_ID |
| `TRANSACTION_HEADER_ID` | [`FA_TRANSACTION_HEADERS`](#fa_transaction_headers) | matches TRANSACTION_HEADER_ID |

## FA_RETIREMENTS

Asset retirements

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `RETIREMENT_ID` | NUMBER |  | Retirement record * |
| `BOOK_TYPE_CODE` | VARCHAR2 |  | Book type * |
| `ASSET_ID` | NUMBER |  | Asset * |
| `TRANSACTION_HEADER_ID_IN` | NUMBER |  | Asset transaction that opened the record * |
| `TRANSACTION_HEADER_ID_OUT` | NUMBER |  | Asset transaction that closed the record * |
| `DATE_RETIRED` | DATE |  | Retirement date * |
| `DATE_EFFECTIVE` | DATE |  | Effective from (timestamp) * |
| `COST_RETIRED` | NUMBER |  | Retired cost * |
| `UNITS` | NUMBER |  | Units * |
| `STATUS` | VARCHAR2 |  | Status * |
| `PROCEEDS_OF_SALE` | NUMBER |  | Proceeds of sale * |
| `COST_OF_REMOVAL` | NUMBER |  | Cost of removal * |
| `GAIN_LOSS_AMOUNT` | NUMBER |  | Gain or loss * |
| `NBV_RETIRED` | NUMBER |  | Retired net book value * |
| `RETIREMENT_TYPE_CODE` | VARCHAR2 |  | Retirement type * |
| `REFERENCE_NUM` | VARCHAR2 |  | Reference number * |
| `SOLD_TO` | VARCHAR2 |  | Sold to * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BOOK_TYPE_CODE` | [`FA_BOOK_CONTROLS`](#fa_book_controls) | matches BOOK_TYPE_CODE |
| `ASSET_ID` | [`FA_ADDITIONS_B`](#fa_additions_b) | matches ASSET_ID |

## FA_DEPRN_SUMMARY

Depreciation summary by asset

**Primary key:** `ASSET_ID, BOOK_TYPE_CODE, PERIOD_COUNTER`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ASSET_ID` | NUMBER |  | Asset |
| `BOOK_TYPE_CODE` | VARCHAR2 |  | Book type |
| `PERIOD_COUNTER` | NUMBER |  | Period counter |
| `DEPRN_RESERVE` | NUMBER |  | Accumulated depreciation |
| `YTD_DEPRN` | NUMBER |  | Year-to-date depreciation |
| `DEPRN_AMOUNT` | NUMBER |  | Depreciation of the period |
| `DEPRN_RUN_DATE` | DATE |  | Depreciation run date * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ASSET_ID` | [`FA_ADDITIONS_B`](#fa_additions_b) | matches ASSET_ID |
| `BOOK_TYPE_CODE` | [`FA_BOOK_CONTROLS`](#fa_book_controls) | matches BOOK_TYPE_CODE |

## FA_DEPRN_DETAIL

Depreciation details by distribution

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PERIOD_COUNTER` | NUMBER |  | Period counter |
| `ASSET_ID` | NUMBER |  | Asset |
| `BOOK_TYPE_CODE` | VARCHAR2 |  | Book type |
| `DISTRIBUTION_ID` | NUMBER |  | Distribution |
| `ADDITION_COST_TO_CLEAR` | NUMBER |  | Additional cost to clear |
| `COST` | NUMBER |  | Cost |
| `DEPRN_RESERVE` | NUMBER |  | Accumulated depreciation |
| `DEPRN_SOURCE_CODE` | VARCHAR2 |  | Depreciation source code |
| `EVENT_ID` | NUMBER |  | Event |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ASSET_ID` | [`FA_ADDITIONS_B`](#fa_additions_b) | matches ASSET_ID |
| `BOOK_TYPE_CODE` | [`FA_BOOK_CONTROLS`](#fa_book_controls) | matches BOOK_TYPE_CODE |
| `EVENT_ID` | [`XLA_EVENTS`](02-alt-defter.md#xla_events) | matches EVENT_ID |

## FA_DEPRN_PERIODS

Depreciation periods

**Primary key:** `BOOK_TYPE_CODE, PERIOD_COUNTER`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BOOK_TYPE_CODE` | VARCHAR2 |  | Book type |
| `PERIOD_COUNTER` | NUMBER |  | Period counter |
| `PERIOD_NAME` | VARCHAR2 |  | Period name |
| `PERIOD_CLOSE_DATE` | DATE |  | Period close date |
| `PERIOD_OPEN_DATE` | DATE |  | Period open date |
| `FISCAL_YEAR` | NUMBER |  | Fiscal year |
| `CALENDAR_PERIOD_CLOSE_DATE` | DATE |  | Calendar period close date |
| `CALENDAR_PERIOD_OPEN_DATE` | DATE |  | Calendar period open date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BOOK_TYPE_CODE` | [`FA_BOOK_CONTROLS`](#fa_book_controls) | matches BOOK_TYPE_CODE |

## FA_LOCATIONS

Asset locations

**Primary key:** `LOCATION_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOCATION_ID` | NUMBER |  | Asset location |
| `ENABLED_FLAG` | VARCHAR2 |  | Enabled flag * |
| `SUMMARY_FLAG` | VARCHAR2 |  | Summary flag * |
| `SEGMENT1` | VARCHAR2 |  | First segment |
| `SEGMENT2` | VARCHAR2 |  | Second segment |
| `SEGMENT3` | VARCHAR2 |  | Third segment |

## FA_MASS_ADDITIONS

Mass additions

> Fields seen in queries, without a description: `ADD_TO_ASSET_ID`, `AMORTIZE_FLAG`, `ATTRIBUTE_CATEGORY_CODE`, `EXPENSE_CODE_COMBINATION_ID`, `FEEDER_SYSTEM_NAME`, `FIXED_ASSETS_UNITS`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ASSET_NUMBER` | VARCHAR2 |  | Asset number |
| `BOOK_TYPE_CODE` | VARCHAR2 |  | Book type |
| `DESCRIPTION` | VARCHAR2 |  | Description |
| `FIXED_ASSETS_COST` | NUMBER |  | Asset cost |
| `MASS_ADDITION_ID` | NUMBER |  | Mass addition |
| `POSTING_STATUS` | VARCHAR2 |  | Posting status |
| `QUEUE_NAME` | VARCHAR2 |  | Queue name |
| `AP_DISTRIBUTION_LINE_NUMBER` | NUMBER |  | Payables distribution line number |
| `ASSET_CATEGORY_ID` | NUMBER |  | Asset category |
| `ASSET_TYPE` | VARCHAR2 |  | Asset type |
| `ASSIGNED_TO` | VARCHAR2 |  | Assigned to |
| `DATE_PLACED_IN_SERVICE` | DATE |  | Date placed in service |
| `DEPRECIATE_FLAG` | VARCHAR2 |  | Depreciate flag |
| `INVOICE_NUMBER` | VARCHAR2 |  | Invoice no. |
| `LOCATION_ID` | NUMBER |  | Asset location |
| `PO_NUMBER` | VARCHAR2 |  | Purchase order number |
| `PO_VENDOR_ID` | NUMBER |  | Purchase order vendor |
| `PROJECT_ID` | NUMBER |  | Project |
| `SERIAL_NUMBER` | VARCHAR2 |  | Serial number |
| `TAG_NUMBER` | VARCHAR2 |  | Tag number |
| `TASK_ID` | NUMBER |  | Task |
| `ASSET_KEY_CCID` | NUMBER |  | Asset key * |
| `INVOICE_DISTRIBUTION_ID` | NUMBER |  | Invoice distribution * |
| `CREATED_BY` | NUMBER |  | Created by |
| `CREATION_DATE` | DATE |  | Creation date |
| `LAST_UPDATED_BY` | NUMBER |  | Last updated by |
| `LAST_UPDATE_DATE` | DATE |  | Last update date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BOOK_TYPE_CODE` | [`FA_BOOK_CONTROLS`](#fa_book_controls) | matches BOOK_TYPE_CODE |
| `ASSET_CATEGORY_ID` | [`FA_CATEGORIES_B`](#fa_categories_b) | matches CATEGORY_ID |
| `PROJECT_ID` | [`PA_PROJECTS_ALL`](19-proje.md#pa_projects_all) | matches PROJECT_ID |
| `TASK_ID` | [`PA_TASKS`](19-proje.md#pa_tasks) | matches TASK_ID |
| `INVOICE_DISTRIBUTION_ID` | [`AP_INVOICE_DISTRIBUTIONS_ALL`](03-borclar.md#ap_invoice_distributions_all) | matches INVOICE_DISTRIBUTION_ID |

## FA_ASSET_INVOICES

Invoices linked to assets

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DESCRIPTION` | VARCHAR2 |  | Description |
| `INVOICE_NUMBER` | VARCHAR2 |  | Invoice no. |
| `PO_NUMBER` | VARCHAR2 |  | Purchase order number |
| `PO_VENDOR_ID` | NUMBER |  | Purchase order vendor |
| `FIXED_ASSETS_COST` | NUMBER |  | Asset cost |
| `AP_DISTRIBUTION_LINE_NUMBER` | NUMBER |  | Payables distribution line number |
| `ASSET_ID` | NUMBER |  | Asset |
| `DATE_INEFFECTIVE` | DATE |  | Effective until (timestamp) |
| `INVOICE_DATE` | DATE |  | Invoice date |
| `INVOICE_LINE_NUMBER` | NUMBER |  | Invoice line number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ASSET_ID` | [`FA_ADDITIONS_B`](#fa_additions_b) | matches ASSET_ID |

## FA_ASSET_KEYWORDS

Asset keys

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CODE_COMBINATION_ID` | NUMBER |  | Asset key ID * |
| `ENABLED_FLAG` | VARCHAR2 |  | Enabled flag * |
| `SEGMENT1` | VARCHAR2 |  | First segment * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CODE_COMBINATION_ID` | [`GL_CODE_COMBINATIONS`](01-genel-muhasebe.md#gl_code_combinations) | matches CODE_COMBINATION_ID |

## FA_METHODS

Depreciation methods

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `METHOD_ID` | NUMBER |  | Method * |
| `METHOD_CODE` | VARCHAR2 |  | Method * |
| `LIFE_IN_MONTHS` | NUMBER |  | Life (months) * |
| `NAME` | VARCHAR2 |  | Name * |
| `RATE_SOURCE_RULE` | VARCHAR2 |  | Rate source (calculated, table) * |
| `DEPRN_BASIS_RULE` | VARCHAR2 |  | Depreciation basis (cost, net book value) * |
| `DEPRECIATE_LASTYEAR_FLAG` | VARCHAR2 |  | Depreciate in the last year? * |
| `STL_METHOD_FLAG` | VARCHAR2 |  | Is it straight-line? * |

## FA_LOOKUPS

Asset lookup codes

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOOKUP_CODE` | VARCHAR2 |  | Lookup code |
| `LOOKUP_TYPE` | VARCHAR2 |  | Lookup type |
| `MEANING` | VARCHAR2 |  | Meaning |
| `DESCRIPTION` | VARCHAR2 |  | Description * |
| `ENABLED_FLAG` | VARCHAR2 |  | Enabled flag * |
