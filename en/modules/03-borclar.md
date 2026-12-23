# Payables (AP)

[← Home](../README.md) · [Türkçe](../../moduller/03-borclar.md) · 30 tables

| Table | Description |
|---|---|
| [`AP_INVOICES_ALL`](#ap_invoices_all) | Supplier invoice headers |
| [`AP_INVOICE_LINES_ALL`](#ap_invoice_lines_all) | Supplier invoice lines (release 12 and later) |
| [`AP_INVOICE_DISTRIBUTIONS_ALL`](#ap_invoice_distributions_all) | Invoice accounting distributions |
| [`AP_PAYMENT_SCHEDULES_ALL`](#ap_payment_schedules_all) | Invoice installments and due dates |
| [`AP_INVOICE_PAYMENTS_ALL`](#ap_invoice_payments_all) | Payments applied to invoices |
| [`AP_CHECKS_ALL`](#ap_checks_all) | Payments (checks, wires, EFT) |
| [`AP_HOLDS_ALL`](#ap_holds_all) | Invoice holds |
| [`AP_HOLD_CODES`](#ap_hold_codes) | Invoice hold codes |
| [`AP_BATCHES_ALL`](#ap_batches_all) | Invoice batches |
| [`AP_TERMS_TL`](#ap_terms_tl) | Payment terms |
| [`AP_TERMS_LINES`](#ap_terms_lines) | Payment term lines |
| [`AP_DISTRIBUTION_SETS_ALL`](#ap_distribution_sets_all) | Distribution sets |
| [`AP_DISTRIBUTION_SET_LINES_ALL`](#ap_distribution_set_lines_all) | Distribution set lines |
| [`AP_INVOICES_INTERFACE`](#ap_invoices_interface) | Invoice import headers |
| [`AP_INVOICE_LINES_INTERFACE`](#ap_invoice_lines_interface) | Invoice import lines |
| [`AP_INTERFACE_REJECTIONS`](#ap_interface_rejections) | Rejections of invoice import |
| [`AP_PREPAY_HISTORY_ALL`](#ap_prepay_history_all) | Prepayment application history |
| [`AP_PREPAY_APP_DISTS`](#ap_prepay_app_dists) | Prepayment application distributions |
| [`AP_PAYMENT_HISTORY_ALL`](#ap_payment_history_all) | Payment history |
| [`AP_INV_APRVL_HIST_ALL`](#ap_inv_aprvl_hist_all) | Invoice approval history |
| [`AP_INV_SELECTION_CRITERIA_ALL`](#ap_inv_selection_criteria_all) | Payment process request selection criteria |
| [`AP_SELECTED_INVOICES_ALL`](#ap_selected_invoices_all) | Invoices selected for payment |
| [`AP_EXPENSE_REPORT_HEADERS_ALL`](#ap_expense_report_headers_all) | Expense report headers |
| [`AP_EXPENSE_REPORT_LINES_ALL`](#ap_expense_report_lines_all) | Expense report lines |
| [`AP_SYSTEM_PARAMETERS_ALL`](#ap_system_parameters_all) | Payables system options |
| [`FINANCIALS_SYSTEM_PARAMS_ALL`](#financials_system_params_all) | Financials system options |
| [`AP_TAX_CODES_ALL`](#ap_tax_codes_all) | Tax codes of release 11i |
| [`AP_AWT_GROUPS`](#ap_awt_groups) | Withholding tax groups |
| [`AP_AWT_TAX_RATES_ALL`](#ap_awt_tax_rates_all) | Withholding tax rates |
| [`AP_LOOKUP_CODES`](#ap_lookup_codes) | Payables lookup codes |

## AP_INVOICES_ALL

Supplier invoice headers

> Holds all operating units together: filter on `ORG_ID`.

> Fields seen in queries, without a description: `DISCOUNT_AMOUNT_TAKEN`, `DISPUTE_REASON`, `INVOICE_RECEIVED_DATE`, `ORIGINAL_INVOICE_AMOUNT`, `PAYMENT_CROSS_RATE_TYPE`, `PAY_CURR_INVOICE_AMOUNT`, `RECURRING_PAYMENT_ID`, `TEMP_CANCELLED_AMOUNT`, `VALIDATED_TAX_AMOUNT`

**Primary key:** `INVOICE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `INVOICE_ID` | NUMBER |  | Invoice |
| `INVOICE_NUM` | VARCHAR2 |  | Invoice number |
| `VENDOR_ID` | NUMBER |  | Vendor |
| `INVOICE_AMOUNT` | NUMBER |  | Invoice amount |
| `INVOICE_DATE` | DATE |  | Invoice date |
| `DOC_SEQUENCE_VALUE` | NUMBER |  | Document sequence number |
| `GL_DATE` | DATE |  | Accounting (GL) date |
| `INVOICE_CURRENCY_CODE` | VARCHAR2 |  | Invoice currency |
| `INVOICE_TYPE_LOOKUP_CODE` | VARCHAR2 |  | Invoice type (STANDARD, CREDIT, DEBIT, PREPAYMENT, EXPENSE REPORT, MIXED) |
| `PAYMENT_STATUS_FLAG` | VARCHAR2 |  | Payment status (Y paid, P partially, N not paid) |
| `CANCELLED_DATE` | DATE |  | Cancellation date |
| `ORG_ID` | NUMBER |  | Operating unit (org_id) |
| `EXCHANGE_RATE` | NUMBER |  | Exchange rate |
| `VENDOR_SITE_ID` | NUMBER |  | Vendor site |
| `DESCRIPTION` | VARCHAR2 |  | Description |
| `AMOUNT_PAID` | NUMBER |  | Amount paid |
| `PAYMENT_CURRENCY_CODE` | VARCHAR2 |  | Payment currency |
| `ACCTS_PAY_CODE_COMBINATION_ID` | NUMBER |  | Payables liability account |
| `TERMS_ID` | NUMBER |  | Payment terms (payables) |
| `WFAPPROVAL_STATUS` | VARCHAR2 |  | Workflow approval status |
| `SOURCE` | VARCHAR2 |  | Source |
| `TERMS_DATE` | DATE |  | Terms date (start of the due date) |
| `VALIDATION_REQUEST_ID` | NUMBER |  | Validation request |
| `CANCELLED_AMOUNT` | NUMBER |  | Canceled amount |
| `SET_OF_BOOKS_ID` | NUMBER |  | Set of books (11i) |
| `TOTAL_TAX_AMOUNT` | NUMBER |  | Total tax amount |
| `EXCHANGE_DATE` | DATE |  | Exchange date |
| `EXCHANGE_RATE_TYPE` | VARCHAR2 |  | Rate type (document) |
| `BASE_AMOUNT` | NUMBER |  | Amount (ledger currency) |
| `PARTY_ID` | NUMBER |  | Party |
| `PAY_GROUP_LOOKUP_CODE` | VARCHAR2 |  | Payment group |
| `QUICK_PO_HEADER_ID` | NUMBER |  | Quick purchase order header |
| `BATCH_ID` | NUMBER |  | Batch |
| `GOODS_RECEIVED_DATE` | DATE |  | Goods received date |
| `PAYMENT_CROSS_RATE` | NUMBER |  | Payment cross rate |
| `PAYMENT_METHOD_CODE` | VARCHAR2 |  | Payment method |
| `AMOUNT_APPLICABLE_TO_DISCOUNT` | NUMBER |  | Amount applicable to discount |
| `EXCLUSIVE_PAYMENT_FLAG` | VARCHAR2 |  | Exclusive payment flag |
| `VOUCHER_NUM` | VARCHAR2 |  | Voucher number |
| `APPROVED_AMOUNT` | NUMBER |  | Approved amount |
| `CANCELLED_BY` | NUMBER |  | Canceled by |
| `DOC_CATEGORY_CODE` | VARCHAR2 |  | Document category |
| `PAYMENT_CROSS_RATE_DATE` | DATE |  | Payment cross rate date |
| `EXPENDITURE_ORGANIZATION_ID` | NUMBER |  | Expenditure organization |
| `PARTY_SITE_ID` | NUMBER |  | Party site |
| `TAX_AMOUNT` | NUMBER |  | Tax amount |
| `CREATED_BY` | NUMBER |  | Created by |
| `CREATION_DATE` | DATE |  | Creation date |
| `LAST_UPDATED_BY` | NUMBER |  | Last updated by |
| `LAST_UPDATE_DATE` | DATE |  | Last update date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `VENDOR_ID` | [`AP_SUPPLIERS`](04-tedarikci.md#ap_suppliers) | matches VENDOR_ID |
| `INVOICE_CURRENCY_CODE` | [`FND_CURRENCIES`](21-kurulus.md#fnd_currencies) | matches CURRENCY_CODE |
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | matches ORGANIZATION_ID |
| `VENDOR_SITE_ID` | [`AP_SUPPLIER_SITES_ALL`](04-tedarikci.md#ap_supplier_sites_all) | matches VENDOR_SITE_ID |
| `PAYMENT_CURRENCY_CODE` | [`FND_CURRENCIES`](21-kurulus.md#fnd_currencies) | matches CURRENCY_CODE |
| `ACCTS_PAY_CODE_COMBINATION_ID` | [`GL_CODE_COMBINATIONS`](01-genel-muhasebe.md#gl_code_combinations) | matches CODE_COMBINATION_ID |
| `TERMS_ID` | [`AP_TERMS_TL`](#ap_terms_tl) | matches TERM_ID |
| `SET_OF_BOOKS_ID` | [`GL_LEDGERS`](01-genel-muhasebe.md#gl_ledgers) | matches LEDGER_ID |
| `PARTY_ID` | [`HZ_PARTIES`](06-musteri.md#hz_parties) | matches PARTY_ID |
| `BATCH_ID` | [`AP_BATCHES_ALL`](#ap_batches_all) | matches BATCH_ID |
| `PARTY_SITE_ID` | [`HZ_PARTY_SITES`](06-musteri.md#hz_party_sites) | matches PARTY_SITE_ID |

## AP_INVOICE_LINES_ALL

Supplier invoice lines (release 12 and later)

> Holds all operating units together: filter on `ORG_ID`.

> Fields seen in queries, without a description: `ASSET_BOOK_TYPE_CODE`, `CORRECTED_INV_ID`

**Primary key:** `INVOICE_ID, LINE_NUMBER`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `INVOICE_ID` | NUMBER |  | Invoice |
| `LINE_NUMBER` | NUMBER |  | Line no. |
| `AMOUNT` | NUMBER |  | Amount |
| `TAX_CLASSIFICATION_CODE` | VARCHAR2 |  | Tax classification code |
| `LINE_TYPE_LOOKUP_CODE` | VARCHAR2 |  | Line type (ITEM, TAX, FREIGHT) |
| `AWT_GROUP_ID` | NUMBER |  | Withholding tax group |
| `PO_HEADER_ID` | NUMBER |  | Purchase order header |
| `PO_LINE_ID` | NUMBER |  | Purchase order line |
| `DESCRIPTION` | VARCHAR2 |  | Description |
| `QUANTITY_INVOICED` | NUMBER |  | Quantity invoiced |
| `DEFAULT_DIST_CCID` | NUMBER |  | Default distribution account |
| `DISCARDED_FLAG` | VARCHAR2 |  | Is it a discarded line? |
| `RCV_TRANSACTION_ID` | NUMBER |  | Receiving transaction |
| `TAX_RATE` | NUMBER |  | Tax rate |
| `UNIT_MEAS_LOOKUP_CODE` | VARCHAR2 |  | Unit of measure (order) |
| `UNIT_PRICE` | NUMBER |  | Unit price |
| `ACCOUNTING_DATE` | DATE |  | Accounting date |
| `INVENTORY_ITEM_ID` | NUMBER |  | Inventory item ID |
| `LINE_SOURCE` | VARCHAR2 |  | Line source |
| `PO_DISTRIBUTION_ID` | NUMBER |  | Purchase order distribution |
| `PO_LINE_LOCATION_ID` | NUMBER |  | Purchase order line location |
| `ORG_ID` | NUMBER |  | Operating unit (org_id) |
| `PO_RELEASE_ID` | NUMBER |  | Purchase order release |
| `TAX` | VARCHAR2 |  | Tax |
| `TAX_RATE_CODE` | VARCHAR2 |  | Tax rate code |
| `TAX_REGIME_CODE` | VARCHAR2 |  | Tax regime code |
| `ASSET_CATEGORY_ID` | NUMBER |  | Asset category |
| `BASE_AMOUNT` | NUMBER |  | Amount (ledger currency) |
| `EXPENDITURE_ORGANIZATION_ID` | NUMBER |  | Expenditure organization |
| `ITEM_DESCRIPTION` | VARCHAR2 |  | Item description |
| `ORIGINAL_AMOUNT` | NUMBER |  | Original amount |
| `PERIOD_NAME` | VARCHAR2 |  | Period name |
| `PROJECT_ID` | NUMBER |  | Project |
| `SHIP_TO_LOCATION_ID` | NUMBER |  | Ship to location |
| `TAX_JURISDICTION_CODE` | VARCHAR2 |  | Tax jurisdiction code |
| `TAX_STATUS_CODE` | VARCHAR2 |  | Tax status |
| `CREATION_DATE` | DATE |  | Creation date |
| `LAST_UPDATE_DATE` | DATE |  | Last update date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `INVOICE_ID` | [`AP_INVOICES_ALL`](#ap_invoices_all) | matches INVOICE_ID |
| `PO_HEADER_ID` | [`PO_HEADERS_ALL`](10-satinalma.md#po_headers_all) | matches PO_HEADER_ID |
| `PO_LINE_ID` | [`PO_LINES_ALL`](10-satinalma.md#po_lines_all) | matches PO_LINE_ID |
| `INVENTORY_ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | matches INVENTORY_ITEM_ID |
| `PO_DISTRIBUTION_ID` | [`PO_DISTRIBUTIONS_ALL`](10-satinalma.md#po_distributions_all) | matches PO_DISTRIBUTION_ID |
| `PO_LINE_LOCATION_ID` | [`PO_LINE_LOCATIONS_ALL`](10-satinalma.md#po_line_locations_all) | matches LINE_LOCATION_ID |
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | matches ORGANIZATION_ID |
| `PO_RELEASE_ID` | [`PO_RELEASES_ALL`](10-satinalma.md#po_releases_all) | matches PO_RELEASE_ID |
| `ASSET_CATEGORY_ID` | [`FA_CATEGORIES_B`](09-duran-varlik.md#fa_categories_b) | matches CATEGORY_ID |
| `PROJECT_ID` | [`PA_PROJECTS_ALL`](19-proje.md#pa_projects_all) | matches PROJECT_ID |
| `SHIP_TO_LOCATION_ID` | [`HR_LOCATIONS_ALL`](21-kurulus.md#hr_locations_all) | matches LOCATION_ID |

## AP_INVOICE_DISTRIBUTIONS_ALL

Invoice accounting distributions

> Holds all operating units together: filter on `ORG_ID`.

> Fields seen in queries, without a description: `ACCRUAL_POSTED_FLAG`, `CANCELLATION_FLAG`, `DIST_MATCH_TYPE`, `PARENT_REVERSAL_ID`, `PA_QUANTITY`, `SUMMARY_TAX_LINE_ID`, `TAX_RECOVERY_OVERRIDE_FLAG`, `TAX_RECOVERY_RATE`, `TOTAL_DIST_AMOUNT`, `WITHHOLDING_TAX_CODE_ID`

**Primary key:** `INVOICE_DISTRIBUTION_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `INVOICE_DISTRIBUTION_ID` | NUMBER |  | Invoice distribution |
| `INVOICE_ID` | NUMBER |  | Invoice |
| `INVOICE_LINE_NUMBER` | NUMBER |  | Invoice line number |
| `AMOUNT` | NUMBER |  | Amount |
| `PO_DISTRIBUTION_ID` | NUMBER |  | Purchase order distribution |
| `DIST_CODE_COMBINATION_ID` | NUMBER |  | Distribution account |
| `DISTRIBUTION_LINE_NUMBER` | NUMBER |  | Distribution line number |
| `ACCOUNTING_DATE` | DATE |  | Accounting date |
| `LINE_TYPE_LOOKUP_CODE` | VARCHAR2 |  | Line type (ITEM, TAX, FREIGHT) |
| `DESCRIPTION` | VARCHAR2 |  | Description |
| `PERIOD_NAME` | VARCHAR2 |  | Period name |
| `PROJECT_ID` | NUMBER |  | Project |
| `QUANTITY_INVOICED` | NUMBER |  | Quantity invoiced |
| `BASE_AMOUNT` | NUMBER |  | Amount (ledger currency) |
| `TASK_ID` | NUMBER |  | Task |
| `RCV_TRANSACTION_ID` | NUMBER |  | Receiving transaction |
| `RECOVERY_RATE_NAME` | VARCHAR2 |  | Recovery rate name |
| `ACCOUNTING_EVENT_ID` | NUMBER |  | Accounting event |
| `MATCH_STATUS_FLAG` | VARCHAR2 |  | Validation status (A approved, T tested, N or null not validated) |
| `RECOVERY_RATE_ID` | NUMBER |  | Recovery rate |
| `EXPENDITURE_ITEM_DATE` | DATE |  | Expenditure item date |
| `PA_ADDITION_FLAG` | VARCHAR2 |  | Projects addition flag |
| `POSTED_FLAG` | VARCHAR2 |  | Posted flag |
| `TAX_CODE_ID` | NUMBER |  | Tax code |
| `UNIT_PRICE` | NUMBER |  | Unit price |
| `EXPENDITURE_TYPE` | VARCHAR2 |  | Expenditure type |
| `ORG_ID` | NUMBER |  | Operating unit (org_id) |
| `REFERENCE_2` | VARCHAR2 |  | Reference 2 (subledger) |
| `REVERSAL_FLAG` | VARCHAR2 |  | Reversal flag |
| `VAT_CODE` | VARCHAR2 |  | Tax code (11i) |
| `ENCUMBERED_FLAG` | VARCHAR2 |  | Encumbered flag * |
| `TAX_RECOVERABLE_FLAG` | VARCHAR2 |  | Tax recoverable flag * |
| `CREATED_BY` | NUMBER |  | Created by |
| `CREATION_DATE` | DATE |  | Creation date |
| `LAST_UPDATED_BY` | NUMBER |  | Last updated by |
| `LAST_UPDATE_DATE` | DATE |  | Last update date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `INVOICE_ID` | [`AP_INVOICES_ALL`](#ap_invoices_all) | matches INVOICE_ID |
| `PO_DISTRIBUTION_ID` | [`PO_DISTRIBUTIONS_ALL`](10-satinalma.md#po_distributions_all) | matches PO_DISTRIBUTION_ID |
| `DIST_CODE_COMBINATION_ID` | [`GL_CODE_COMBINATIONS`](01-genel-muhasebe.md#gl_code_combinations) | matches CODE_COMBINATION_ID |
| `PROJECT_ID` | [`PA_PROJECTS_ALL`](19-proje.md#pa_projects_all) | matches PROJECT_ID |
| `TASK_ID` | [`PA_TASKS`](19-proje.md#pa_tasks) | matches TASK_ID |
| `RCV_TRANSACTION_ID` | [`RCV_TRANSACTIONS`](10-satinalma.md#rcv_transactions) | matches TRANSACTION_ID |
| `EXPENDITURE_TYPE` | [`PA_EXPENDITURE_TYPES`](19-proje.md#pa_expenditure_types) | matches EXPENDITURE_TYPE |
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | matches ORGANIZATION_ID |

## AP_PAYMENT_SCHEDULES_ALL

Invoice installments and due dates

> Fields seen in queries, without a description: `PAYMENT_METHOD_LOOKUP_CODE`

**Primary key:** `INVOICE_ID, PAYMENT_NUM`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `INVOICE_ID` | NUMBER |  | Invoice |
| `PAYMENT_NUM` | NUMBER |  | Installment number |
| `DUE_DATE` | DATE |  | Due date |
| `AMOUNT_REMAINING` | NUMBER |  | Amount remaining |
| `HOLD_FLAG` | VARCHAR2 |  | Hold flag |
| `PAYMENT_STATUS_FLAG` | VARCHAR2 |  | Payment status (Y paid, P partially, N not paid) |
| `GROSS_AMOUNT` | NUMBER |  | Gross amount |
| `PAYMENT_PRIORITY` | NUMBER |  | Payment priority |
| `CHECKRUN_ID` | NUMBER |  | Payment batch |
| `EXTERNAL_BANK_ACCOUNT_ID` | NUMBER |  | External bank account |
| `PAYMENT_METHOD_CODE` | VARCHAR2 |  | Payment method |
| `DISCOUNT_AMOUNT_AVAILABLE` | NUMBER |  | Discount amount available |
| `DISCOUNT_AMOUNT_REMAINING` | NUMBER |  | Discount amount remaining |
| `DISCOUNT_DATE` | DATE |  | Discount date |
| `FUTURE_PAY_DUE_DATE` | DATE |  | Future payment due date |
| `IBY_HOLD_REASON` | VARCHAR2 |  | Payments hold reason |
| `INV_CURR_GROSS_AMOUNT` | NUMBER |  | Gross amount (invoice currency) |
| `SECOND_DISCOUNT_DATE` | DATE |  | Second discount date |
| `SECOND_DISC_AMT_AVAILABLE` | NUMBER |  | Second discount amount |
| `THIRD_DISCOUNT_DATE` | DATE |  | Third discount date |
| `THIRD_DISC_AMT_AVAILABLE` | NUMBER |  | Third discount amount |
| `CREATION_DATE` | DATE |  | Creation date |
| `LAST_UPDATED_BY` | NUMBER |  | Last updated by |
| `LAST_UPDATE_DATE` | DATE |  | Last update date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `INVOICE_ID` | [`AP_INVOICES_ALL`](#ap_invoices_all) | matches INVOICE_ID |
| `CHECKRUN_ID` | [`AP_INV_SELECTION_CRITERIA_ALL`](#ap_inv_selection_criteria_all) | matches CHECKRUN_ID |

## AP_INVOICE_PAYMENTS_ALL

Payments applied to invoices

> Holds all operating units together: filter on `ORG_ID`.

> Fields seen in queries, without a description: `ASSETS_ADDITION_FLAG`, `DISCOUNT_LOST`, `INVOICE_PAYMENT_TYPE`

**Primary key:** `INVOICE_PAYMENT_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `INVOICE_PAYMENT_ID` | NUMBER |  | Invoice payment |
| `CHECK_ID` | NUMBER |  | Payment (check) |
| `INVOICE_ID` | NUMBER |  | Invoice |
| `AMOUNT` | NUMBER |  | Amount |
| `ACCOUNTING_DATE` | DATE |  | Accounting date |
| `PAYMENT_NUM` | NUMBER |  | Installment number |
| `ORG_ID` | NUMBER |  | Operating unit (org_id) |
| `DISCOUNT_TAKEN` | NUMBER |  | Discount taken |
| `SET_OF_BOOKS_ID` | NUMBER |  | Set of books (11i) |
| `PAYMENT_BASE_AMOUNT` | NUMBER |  | Payment base amount |
| `ASSET_CODE_COMBINATION_ID` | NUMBER |  | Asset account |
| `EXCHANGE_DATE` | DATE |  | Exchange date |
| `EXCHANGE_RATE_TYPE` | VARCHAR2 |  | Rate type (document) |
| `JE_BATCH_ID` | NUMBER |  | Journal batch |
| `PERIOD_NAME` | VARCHAR2 |  | Period name |
| `REVERSAL_FLAG` | VARCHAR2 |  | Reversal flag |
| `POSTED_FLAG` | VARCHAR2 |  | Posted flag * |
| `CREATED_BY` | NUMBER |  | Created by |
| `CREATION_DATE` | DATE |  | Creation date |
| `LAST_UPDATED_BY` | NUMBER |  | Last updated by |
| `LAST_UPDATE_DATE` | DATE |  | Last update date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CHECK_ID` | [`AP_CHECKS_ALL`](#ap_checks_all) | matches CHECK_ID |
| `INVOICE_ID` | [`AP_INVOICES_ALL`](#ap_invoices_all) | matches INVOICE_ID |
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | matches ORGANIZATION_ID |
| `SET_OF_BOOKS_ID` | [`GL_LEDGERS`](01-genel-muhasebe.md#gl_ledgers) | matches LEDGER_ID |
| `ASSET_CODE_COMBINATION_ID` | [`GL_CODE_COMBINATIONS`](01-genel-muhasebe.md#gl_code_combinations) | matches CODE_COMBINATION_ID |
| `JE_BATCH_ID` | [`GL_JE_BATCHES`](01-genel-muhasebe.md#gl_je_batches) | matches JE_BATCH_ID |

## AP_CHECKS_ALL

Payments (checks, wires, EFT)

> Holds all operating units together: filter on `ORG_ID`.

> Fields seen in queries, without a description: `CLEARED_BASE_AMOUNT`, `CLEARED_DATE`, `MAX_AIPA_INVOICE_ID`, `REMIT_TO_SUPPLIER_NAME`, `REMIT_TO_SUPPLIER_SITE`

**Primary key:** `CHECK_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CHECK_ID` | NUMBER |  | Payment (check) |
| `CHECK_NUMBER` | NUMBER |  | Payment (check) number |
| `CHECK_DATE` | DATE |  | Payment date (check) |
| `STATUS_LOOKUP_CODE` | VARCHAR2 |  | Status (payment): NEGOTIABLE, CLEARED, VOIDED |
| `AMOUNT` | NUMBER |  | Amount |
| `DOC_SEQUENCE_VALUE` | NUMBER |  | Document sequence number |
| `CE_BANK_ACCT_USE_ID` | NUMBER |  | Bank account use |
| `VENDOR_ID` | NUMBER |  | Vendor |
| `VENDOR_NAME` | VARCHAR2 |  | Vendor name |
| `CURRENCY_CODE` | VARCHAR2 |  | Currency |
| `PAYMENT_METHOD_CODE` | VARCHAR2 |  | Payment method |
| `VOID_DATE` | DATE |  | Void date |
| `ORG_ID` | NUMBER |  | Operating unit (org_id) |
| `BANK_ACCOUNT_NAME` | VARCHAR2 |  | Bank account name |
| `BASE_AMOUNT` | NUMBER |  | Amount (ledger currency) |
| `CLEARED_AMOUNT` | NUMBER |  | Amount cleared by the bank |
| `STOPPED_DATE` | DATE |  | Stopped date |
| `TREASURY_PAY_DATE` | DATE |  | Treasury payment date |
| `EXCHANGE_RATE` | NUMBER |  | Exchange rate |
| `PAYMENT_DOCUMENT_ID` | NUMBER |  | Payment document |
| `PAYMENT_PROFILE_ID` | NUMBER |  | Payment profile |
| `CHECKRUN_ID` | NUMBER |  | Payment batch |
| `FUTURE_PAY_DUE_DATE` | DATE |  | Future payment due date |
| `PARTY_ID` | NUMBER |  | Party |
| `VENDOR_SITE_CODE` | VARCHAR2 |  | Vendor site code |
| `BANK_ACCOUNT_NUM` | VARCHAR2 |  | Bank account number |
| `CHECKRUN_NAME` | VARCHAR2 |  | Payment batch name |
| `EXCHANGE_DATE` | DATE |  | Exchange date |
| `EXCHANGE_RATE_TYPE` | VARCHAR2 |  | Rate type (document) |
| `PARTY_SITE_ID` | NUMBER |  | Party site |
| `VENDOR_SITE_ID` | NUMBER |  | Vendor site |
| `CREATED_BY` | NUMBER |  | Created by |
| `CREATION_DATE` | DATE |  | Creation date |
| `LAST_UPDATED_BY` | NUMBER |  | Last updated by |
| `LAST_UPDATE_DATE` | DATE |  | Last update date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CE_BANK_ACCT_USE_ID` | [`CE_BANK_ACCT_USES_ALL`](07-banka.md#ce_bank_acct_uses_all) | matches BANK_ACCT_USE_ID |
| `VENDOR_ID` | [`AP_SUPPLIERS`](04-tedarikci.md#ap_suppliers) | matches VENDOR_ID |
| `CURRENCY_CODE` | [`FND_CURRENCIES`](21-kurulus.md#fnd_currencies) | matches CURRENCY_CODE |
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | matches ORGANIZATION_ID |
| `CHECKRUN_ID` | [`AP_INV_SELECTION_CRITERIA_ALL`](#ap_inv_selection_criteria_all) | matches CHECKRUN_ID |
| `PARTY_ID` | [`HZ_PARTIES`](06-musteri.md#hz_parties) | matches PARTY_ID |
| `PARTY_SITE_ID` | [`HZ_PARTY_SITES`](06-musteri.md#hz_party_sites) | matches PARTY_SITE_ID |
| `VENDOR_SITE_ID` | [`AP_SUPPLIER_SITES_ALL`](04-tedarikci.md#ap_supplier_sites_all) | matches VENDOR_SITE_ID |

## AP_HOLDS_ALL

Invoice holds

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `INVOICE_ID` | NUMBER |  | Invoice |
| `RELEASE_LOOKUP_CODE` | VARCHAR2 |  | Release |
| `HOLD_DATE` | DATE |  | Hold date |
| `HOLD_LOOKUP_CODE` | VARCHAR2 |  | Hold |
| `HELD_BY` | NUMBER |  | Held by |
| `HOLD_REASON` | VARCHAR2 |  | Hold reason |
| `LINE_LOCATION_ID` | NUMBER |  | Shipment schedule line |
| `RELEASE_REASON` | VARCHAR2 |  | Reason for the release * |
| `STATUS_FLAG` | VARCHAR2 |  | Status flag * |
| `CREATION_DATE` | DATE |  | Creation date |
| `LAST_UPDATE_DATE` | DATE |  | Last update date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `INVOICE_ID` | [`AP_INVOICES_ALL`](#ap_invoices_all) | matches INVOICE_ID |
| `HOLD_LOOKUP_CODE` | [`AP_HOLD_CODES`](#ap_hold_codes) | matches HOLD_LOOKUP_CODE |
| `LINE_LOCATION_ID` | [`PO_LINE_LOCATIONS_ALL`](10-satinalma.md#po_line_locations_all) | matches LINE_LOCATION_ID |

## AP_HOLD_CODES

Invoice hold codes

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `HOLD_LOOKUP_CODE` | VARCHAR2 |  | Hold |
| `POSTABLE_FLAG` | VARCHAR2 |  | Can it be accounted? |
| `DESCRIPTION` | VARCHAR2 |  | Description * |
| `HOLD_TYPE` | VARCHAR2 |  | Hold type * |
| `INACTIVE_DATE` | DATE |  | Inactive date * |
| `USER_RELEASEABLE_FLAG` | VARCHAR2 |  | Can a user release it? * |
| `USER_UPDATEABLE_FLAG` | VARCHAR2 |  | Can a user apply it? * |
| `CREATED_BY` | NUMBER |  | Created by |
| `CREATION_DATE` | DATE |  | Creation date |

## AP_BATCHES_ALL

Invoice batches

> Holds all operating units together: filter on `ORG_ID`.

**Primary key:** `BATCH_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BATCH_ID` | NUMBER |  | Batch |
| `BATCH_NAME` | VARCHAR2 |  | Batch name |
| `BATCH_DATE` | DATE |  | Batch date * |
| `CONTROL_INVOICE_COUNT` | NUMBER |  | Expected number of invoices * |
| `CONTROL_INVOICE_TOTAL` | NUMBER |  | Expected invoice total * |
| `ORG_ID` | NUMBER |  | Operating unit (org_id) * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | matches ORGANIZATION_ID |

## AP_TERMS_TL

Payment terms

> There is one row per language: filter on `LANGUAGE = USERENV('LANG')`.

**Primary key:** `TERM_ID, LANGUAGE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `TERM_ID` | NUMBER |  | Payment terms ID |
| `LANGUAGE` | VARCHAR2 |  | Language * |
| `NAME` | VARCHAR2 |  | Name |
| `DESCRIPTION` | VARCHAR2 |  | Description |
| `SOURCE_LANG` | VARCHAR2 |  | Source language |
| `DUE_CUTOFF_DAY` | NUMBER |  | Cut-off day of the month * |
| `ENABLED_FLAG` | VARCHAR2 |  | Enabled flag * |
| `END_DATE_ACTIVE` | DATE |  | End date active * |
| `START_DATE_ACTIVE` | DATE |  | Start date active * |
| `TYPE` | VARCHAR2 |  | Type * |
| `CREATED_BY` | NUMBER |  | Created by |
| `CREATION_DATE` | DATE |  | Creation date |
| `LAST_UPDATED_BY` | NUMBER |  | Last updated by |
| `LAST_UPDATE_DATE` | DATE |  | Last update date |

## AP_TERMS_LINES

Payment term lines

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `TERM_ID` | NUMBER |  | Payment terms ID |
| `DUE_DAYS` | NUMBER |  | Due days |
| `DUE_PERCENT` | NUMBER |  | Due percent |
| `CREATED_BY` | NUMBER |  | Created by |
| `CREATION_DATE` | DATE |  | Creation date |
| `LAST_UPDATED_BY` | NUMBER |  | Last updated by |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `TERM_ID` | [`AP_TERMS_TL`](#ap_terms_tl) | matches TERM_ID |

## AP_DISTRIBUTION_SETS_ALL

Distribution sets

> Holds all operating units together: filter on `ORG_ID`.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DISTRIBUTION_SET_NAME` | VARCHAR2 |  | Distribution set name |
| `DISTRIBUTION_SET_ID` | NUMBER |  | Distribution set |
| `ORG_ID` | NUMBER |  | Operating unit (org_id) |
| `DESCRIPTION` | VARCHAR2 |  | Description |
| `INACTIVE_DATE` | DATE |  | Inactive date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | matches ORGANIZATION_ID |

## AP_DISTRIBUTION_SET_LINES_ALL

Distribution set lines

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DESCRIPTION` | VARCHAR2 |  | Description |
| `DISTRIBUTION_SET_LINE_NUMBER` | NUMBER |  | Distribution set line |
| `DIST_CODE_COMBINATION_ID` | NUMBER |  | Distribution account |
| `EXPENDITURE_ORGANIZATION_ID` | NUMBER |  | Expenditure organization |
| `EXPENDITURE_TYPE` | VARCHAR2 |  | Expenditure type |
| `PERCENT_DISTRIBUTION` | NUMBER |  | Distribution percentage |
| `PROJECT_ID` | NUMBER |  | Project |
| `TASK_ID` | NUMBER |  | Task |
| `TYPE_1099` | VARCHAR2 |  | Tax reporting type (1099) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DIST_CODE_COMBINATION_ID` | [`GL_CODE_COMBINATIONS`](01-genel-muhasebe.md#gl_code_combinations) | matches CODE_COMBINATION_ID |
| `EXPENDITURE_TYPE` | [`PA_EXPENDITURE_TYPES`](19-proje.md#pa_expenditure_types) | matches EXPENDITURE_TYPE |
| `PROJECT_ID` | [`PA_PROJECTS_ALL`](19-proje.md#pa_projects_all) | matches PROJECT_ID |
| `TASK_ID` | [`PA_TASKS`](19-proje.md#pa_tasks) | matches TASK_ID |

## AP_INVOICES_INTERFACE

Invoice import headers

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `INVOICE_ID` | NUMBER |  | Invoice |
| `STATUS` | VARCHAR2 |  | Status |
| `INVOICE_DATE` | DATE |  | Invoice date |
| `REQUEST_ID` | NUMBER |  | Request |
| `VENDOR_ID` | NUMBER |  | Vendor |
| `DESCRIPTION` | VARCHAR2 |  | Description * |
| `INVOICE_AMOUNT` | NUMBER |  | Invoice amount * |
| `INVOICE_CURRENCY_CODE` | VARCHAR2 |  | Invoice currency * |
| `INVOICE_NUM` | VARCHAR2 |  | Invoice number * |
| `CREATION_DATE` | DATE |  | Creation date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `VENDOR_ID` | [`AP_SUPPLIERS`](04-tedarikci.md#ap_suppliers) | matches VENDOR_ID |
| `INVOICE_CURRENCY_CODE` | [`FND_CURRENCIES`](21-kurulus.md#fnd_currencies) | matches CURRENCY_CODE |

## AP_INVOICE_LINES_INTERFACE

Invoice import lines

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `INVOICE_ID` | NUMBER |  | Invoice |
| `INVOICE_LINE_ID` | NUMBER |  | Invoice line record in the interface |
| `AMOUNT` | NUMBER |  | Amount * |
| `DIST_CODE_CONCATENATED` | VARCHAR2 |  | Distribution account as text * |
| `LINE_NUMBER` | NUMBER |  | Line no. * |
| `LINE_TYPE_LOOKUP_CODE` | VARCHAR2 |  | Line type (ITEM, TAX, FREIGHT) * |
| `ORG_ID` | NUMBER |  | Operating unit (org_id) * |
| `TAX_CODE` | VARCHAR2 |  | Tax code * |
| `CREATION_DATE` | DATE |  | Creation date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `INVOICE_ID` | [`AP_INVOICES_INTERFACE`](#ap_invoices_interface) | matches INVOICE_ID |
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | matches ORGANIZATION_ID |

## AP_INTERFACE_REJECTIONS

Rejections of invoice import

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PARENT_ID` | NUMBER |  | Parent |
| `PARENT_TABLE` | VARCHAR2 |  | Parent table |
| `REJECT_LOOKUP_CODE` | VARCHAR2 |  | Rejection reason |
| `LAST_UPDATED_BY` | NUMBER |  | Last updated by |
| `LAST_UPDATE_DATE` | DATE |  | Last update date |

## AP_PREPAY_HISTORY_ALL

Prepayment application history

> Holds all operating units together: filter on `ORG_ID`.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PREPAY_HISTORY_ID` | NUMBER |  | Prepayment history record * |
| `PREPAY_INVOICE_ID` | NUMBER |  | Prepayment invoice * |
| `PREPAY_LINE_NUM` | NUMBER |  | Prepayment invoice line * |
| `INVOICE_ID` | NUMBER |  | Invoice * |
| `INVOICE_LINE_NUMBER` | NUMBER |  | Invoice line number * |
| `ACCOUNTING_EVENT_ID` | NUMBER |  | Accounting event * |
| `POSTED_FLAG` | VARCHAR2 |  | Posted flag * |
| `TRANSACTION_TYPE` | VARCHAR2 |  | Transaction type * |
| `ACCOUNTING_DATE` | DATE |  | Accounting date * |
| `ORG_ID` | NUMBER |  | Operating unit (org_id) * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `INVOICE_ID` | [`AP_INVOICES_ALL`](#ap_invoices_all) | matches INVOICE_ID |
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | matches ORGANIZATION_ID |

## AP_PREPAY_APP_DISTS

Prepayment application distributions

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PREPAY_APP_DISTRIBUTION_ID` | NUMBER |  | Prepay application distribution |
| `PREPAY_APP_DIST_ID` | NUMBER |  | Prepay application distribution |
| `PREPAY_HISTORY_ID` | NUMBER |  | Prepayment history record * |
| `INVOICE_DISTRIBUTION_ID` | NUMBER |  | Invoice distribution * |
| `ACCOUNTING_EVENT_ID` | NUMBER |  | Accounting event * |
| `AMOUNT` | NUMBER |  | Amount * |
| `BASE_AMOUNT` | NUMBER |  | Amount (ledger currency) * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `INVOICE_DISTRIBUTION_ID` | [`AP_INVOICE_DISTRIBUTIONS_ALL`](#ap_invoice_distributions_all) | matches INVOICE_DISTRIBUTION_ID |

## AP_PAYMENT_HISTORY_ALL

Payment history

> Holds all operating units together: filter on `ORG_ID`.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CHECK_ID` | NUMBER |  | Payment (check) |
| `TRANSACTION_TYPE` | VARCHAR2 |  | Transaction type |
| `ACCOUNTING_DATE` | DATE |  | Accounting date |
| `POSTED_FLAG` | VARCHAR2 |  | Posted flag |
| `PAYMENT_HISTORY_ID` | NUMBER |  | Payment history record * |
| `ACCOUNTING_EVENT_ID` | NUMBER |  | Accounting event * |
| `TRX_PMT_AMOUNT` | NUMBER |  | Transaction amount in payment currency * |
| `TRX_BASE_AMOUNT` | NUMBER |  | Transaction amount in ledger currency * |
| `ORG_ID` | NUMBER |  | Operating unit (org_id) * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CHECK_ID` | [`AP_CHECKS_ALL`](#ap_checks_all) | matches CHECK_ID |
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | matches ORGANIZATION_ID |

## AP_INV_APRVL_HIST_ALL

Invoice approval history

> Holds all operating units together: filter on `ORG_ID`.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `APPROVAL_HISTORY_ID` | NUMBER |  | Approval history record * |
| `INVOICE_ID` | NUMBER |  | Invoice * |
| `ITERATION` | NUMBER |  | Approval round * |
| `RESPONSE` | VARCHAR2 |  | Response * |
| `APPROVER_ID` | NUMBER |  | Approver * |
| `APPROVER_NAME` | VARCHAR2 |  | Approver name * |
| `AMOUNT_APPROVED` | NUMBER |  | Approved invoice amount * |
| `LINE_NUMBER` | NUMBER |  | Line no. * |
| `HISTORY_TYPE` | VARCHAR2 |  | Type of history record * |
| `APPROVER_COMMENTS` | VARCHAR2 |  | Approver comments * |
| `ORG_ID` | NUMBER |  | Operating unit (org_id) * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `INVOICE_ID` | [`AP_INVOICES_ALL`](#ap_invoices_all) | matches INVOICE_ID |
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | matches ORGANIZATION_ID |

## AP_INV_SELECTION_CRITERIA_ALL

Payment process request selection criteria

> Holds all operating units together: filter on `ORG_ID`.

> Fields seen in queries, without a description: `PAY_GROUP_OPTION`, `PAY_THRU_DATE`, `ZERO_AMOUNTS_ALLOWED`, `ZERO_INVOICES_ALLOWED`

**Primary key:** `CHECKRUN_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CHECKRUN_ID` | NUMBER |  | Payment batch |
| `CHECKRUN_NAME` | VARCHAR2 |  | Payment batch name |
| `STATUS` | VARCHAR2 |  | Status |
| `CHECK_DATE` | DATE |  | Payment date (check) |
| `TEMPLATE_ID` | NUMBER |  | Template |
| `ORG_ID` | NUMBER |  | Operating unit (org_id) * |
| `PAYMENT_PROFILE_ID` | NUMBER |  | Payment profile * |
| `VENDOR_ID` | NUMBER |  | Vendor * |
| `CREATED_BY` | NUMBER |  | Created by |
| `CREATION_DATE` | DATE |  | Creation date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | matches ORGANIZATION_ID |
| `VENDOR_ID` | [`AP_SUPPLIERS`](04-tedarikci.md#ap_suppliers) | matches VENDOR_ID |

## AP_SELECTED_INVOICES_ALL

Invoices selected for payment

> Holds all operating units together: filter on `ORG_ID`.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CHECKRUN_ID` | NUMBER |  | Payment batch * |
| `CHECKRUN_NAME` | VARCHAR2 |  | Payment batch name * |
| `INVOICE_ID` | NUMBER |  | Invoice * |
| `INVOICE_NUM` | VARCHAR2 |  | Invoice number * |
| `PAYMENT_NUM` | NUMBER |  | Installment number * |
| `VENDOR_ID` | NUMBER |  | Vendor * |
| `VENDOR_SITE_ID` | NUMBER |  | Vendor site * |
| `PAYMENT_AMOUNT` | NUMBER |  | Payment amount * |
| `DISCOUNT_AMOUNT` | NUMBER |  | Discount amount * |
| `OK_TO_PAY_FLAG` | VARCHAR2 |  | Can it be paid? * |
| `ORG_ID` | NUMBER |  | Operating unit (org_id) * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CHECKRUN_ID` | [`AP_INV_SELECTION_CRITERIA_ALL`](#ap_inv_selection_criteria_all) | matches CHECKRUN_ID |
| `INVOICE_ID` | [`AP_INVOICES_ALL`](#ap_invoices_all) | matches INVOICE_ID |
| `VENDOR_ID` | [`AP_SUPPLIERS`](04-tedarikci.md#ap_suppliers) | matches VENDOR_ID |
| `VENDOR_SITE_ID` | [`AP_SUPPLIER_SITES_ALL`](04-tedarikci.md#ap_supplier_sites_all) | matches VENDOR_SITE_ID |
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | matches ORGANIZATION_ID |

## AP_EXPENSE_REPORT_HEADERS_ALL

Expense report headers

> Holds all operating units together: filter on `ORG_ID`.

> Fields seen in queries, without a description: `EMPLOYEE_CCID`, `EXPENSE_REPORT_ID`, `FLEX_CONCATENATED`, `OVERRIDE_APPROVER_ID`, `OVERRIDE_APPROVER_NAME`, `REPORT_SUBMITTED_DATE`, `WORKFLOW_APPROVED_FLAG`

**Primary key:** `REPORT_HEADER_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `REPORT_HEADER_ID` | NUMBER |  | Report header |
| `INVOICE_NUM` | VARCHAR2 |  | Invoice number |
| `DESCRIPTION` | VARCHAR2 |  | Description |
| `EMPLOYEE_ID` | NUMBER |  | Employee |
| `ORG_ID` | NUMBER |  | Operating unit (org_id) |
| `TOTAL` | NUMBER |  | Total |
| `AUDIT_CODE` | VARCHAR2 |  | Document section (tax, material) |
| `DEFAULT_CURRENCY_CODE` | VARCHAR2 |  | Default currency |
| `EXPENSE_CURRENT_APPROVER_ID` | NUMBER |  | Expense current approver |
| `EXPENSE_STATUS_CODE` | VARCHAR2 |  | Expense status |
| `SOURCE` | VARCHAR2 |  | Source |
| `VOUCHNO` | VARCHAR2 |  | Supplier invoice voucher number |
| `WEEK_END_DATE` | DATE |  | Week end date |
| `SET_OF_BOOKS_ID` | NUMBER |  | Set of books (11i) |
| `CREATED_BY` | NUMBER |  | Created by |
| `CREATION_DATE` | DATE |  | Creation date |
| `LAST_UPDATE_DATE` | DATE |  | Last update date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `EMPLOYEE_ID` | [`PER_ALL_PEOPLE_F`](20-insan-kaynaklari.md#per_all_people_f) | matches PERSON_ID |
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | matches ORGANIZATION_ID |
| `SET_OF_BOOKS_ID` | [`GL_LEDGERS`](01-genel-muhasebe.md#gl_ledgers) | matches LEDGER_ID |

## AP_EXPENSE_REPORT_LINES_ALL

Expense report lines

> Fields seen in queries, without a description: `AVG_MILEAGE_RATE`, `DAILY_AMOUNT`, `DAILY_DISTANCE`, `DESTINATION_FROM`, `DESTINATION_TO`, `DISTANCE_UNIT_CODE`, `END_EXPENSE_DATE`, `MERCHANT_NAME`, `RECEIPT_CURRENCY_AMOUNT`, `RECEIPT_CURRENCY_CODE`, `SUBMITTED_AMOUNT`, `TRIP_DISTANCE`, `WEB_PARAMETER_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AMOUNT` | NUMBER |  | Amount |
| `DISTRIBUTION_LINE_NUMBER` | NUMBER |  | Distribution line number |
| `ITEM_DESCRIPTION` | VARCHAR2 |  | Item description |
| `JUSTIFICATION` | VARCHAR2 |  | Justification |
| `REPORT_LINE_ID` | NUMBER |  | Report line |
| `START_EXPENSE_DATE` | DATE |  | Start expense date |
| `ATTRIBUTE_CATEGORY` | VARCHAR2 |  | Attribute category |
| `CODE_COMBINATION_ID` | NUMBER |  | Account combination ID |
| `REPORT_HEADER_ID` | NUMBER |  | Report header |
| `CURRENCY_CODE` | VARCHAR2 |  | Currency * |
| `CREATION_DATE` | DATE |  | Creation date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CODE_COMBINATION_ID` | [`GL_CODE_COMBINATIONS`](01-genel-muhasebe.md#gl_code_combinations) | matches CODE_COMBINATION_ID |
| `REPORT_HEADER_ID` | [`AP_EXPENSE_REPORT_HEADERS_ALL`](#ap_expense_report_headers_all) | matches REPORT_HEADER_ID |
| `CURRENCY_CODE` | [`FND_CURRENCIES`](21-kurulus.md#fnd_currencies) | matches CURRENCY_CODE |

## AP_SYSTEM_PARAMETERS_ALL

Payables system options

> Holds all operating units together: filter on `ORG_ID`.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `SET_OF_BOOKS_ID` | NUMBER |  | Set of books (11i) |
| `ORG_ID` | NUMBER |  | Operating unit (org_id) |
| `BASE_CURRENCY_CODE` | VARCHAR2 |  | Ledger currency * |
| `WHEN_TO_ACCOUNT_PMT` | VARCHAR2 |  | When payments are accounted * |
| `DEFAULT_EXCHANGE_RATE_TYPE` | VARCHAR2 |  | Default exchange rate type * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `SET_OF_BOOKS_ID` | [`GL_LEDGERS`](01-genel-muhasebe.md#gl_ledgers) | matches LEDGER_ID |
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | matches ORGANIZATION_ID |
| `BASE_CURRENCY_CODE` | [`FND_CURRENCIES`](21-kurulus.md#fnd_currencies) | matches CURRENCY_CODE |

## FINANCIALS_SYSTEM_PARAMS_ALL

Financials system options

> Holds all operating units together: filter on `ORG_ID`.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ORG_ID` | NUMBER |  | Operating unit (org_id) |
| `INVENTORY_ORGANIZATION_ID` | NUMBER |  | Inventory organization |
| `SET_OF_BOOKS_ID` | NUMBER |  | Set of books (11i) |
| `USE_POSITIONS_FLAG` | VARCHAR2 |  | Is the position hierarchy used for approval? |
| `BUSINESS_GROUP_ID` | NUMBER |  | Business group * |
| `VAT_REGISTRATION_NUM` | VARCHAR2 |  | VAT registration number * |
| `VAT_COUNTRY_CODE` | VARCHAR2 |  | VAT country * |
| `PURCH_ENCUMBRANCE_FLAG` | VARCHAR2 |  | Record encumbrances for purchase orders? * |
| `REQ_ENCUMBRANCE_FLAG` | VARCHAR2 |  | Record encumbrances for requisitions? * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | matches ORGANIZATION_ID |
| `INVENTORY_ORGANIZATION_ID` | [`MTL_PARAMETERS`](13-stok-tanim.md#mtl_parameters) | matches ORGANIZATION_ID |
| `SET_OF_BOOKS_ID` | [`GL_LEDGERS`](01-genel-muhasebe.md#gl_ledgers) | matches LEDGER_ID |

## AP_TAX_CODES_ALL

Tax codes of release 11i

> Holds all operating units together: filter on `ORG_ID`.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `NAME` | VARCHAR2 |  | Tax code name |
| `TAX_ID` | NUMBER |  | Tax |
| `AWT_VENDOR_ID` | NUMBER |  | Supplier paid for withholding (tax authority) |
| `AWT_VENDOR_SITE_ID` | NUMBER |  | Supplier site of the tax authority |
| `TAX_TYPE` | VARCHAR2 |  | Kind of tax * |
| `TAX_RATE` | NUMBER |  | Tax rate * |
| `TAX_CODE_COMBINATION_ID` | NUMBER |  | Tax account * |
| `DESCRIPTION` | VARCHAR2 |  | Description * |
| `INACTIVE_DATE` | DATE |  | Inactive date * |
| `ORG_ID` | NUMBER |  | Operating unit (org_id) * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | matches ORGANIZATION_ID |

## AP_AWT_GROUPS

Withholding tax groups

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `NAME` | VARCHAR2 |  | Name |
| `GROUP_ID` | NUMBER |  | Group |
| `DESCRIPTION` | VARCHAR2 |  | Description * |
| `INACTIVE_DATE` | DATE |  | Inactive date * |

## AP_AWT_TAX_RATES_ALL

Withholding tax rates

> Holds all operating units together: filter on `ORG_ID`.

> Fields seen in queries, without a description: `CERTIFICATE_NUMBER`, `CERTIFICATE_TYPE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `TAX_RATE` | NUMBER |  | Tax rate |
| `TAX_NAME` | VARCHAR2 |  | Tax name |
| `TAX_RATE_ID` | NUMBER |  | Tax rate |
| `ORG_ID` | NUMBER |  | Operating unit (org_id) |
| `COMMENTS` | VARCHAR2 |  | Comments * |
| `END_DATE` | DATE |  | End date * |
| `RATE_TYPE` | VARCHAR2 |  | Rate type * |
| `START_DATE` | DATE |  | Start date * |
| `VENDOR_ID` | NUMBER |  | Vendor * |
| `VENDOR_SITE_ID` | NUMBER |  | Vendor site * |
| `CREATED_BY` | NUMBER |  | Created by |
| `CREATION_DATE` | DATE |  | Creation date |
| `LAST_UPDATED_BY` | NUMBER |  | Last updated by |
| `LAST_UPDATE_DATE` | DATE |  | Last update date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `TAX_RATE_ID` | [`ZX_RATES_B`](08-vergi.md#zx_rates_b) | matches TAX_RATE_ID |
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | matches ORGANIZATION_ID |
| `VENDOR_ID` | [`AP_SUPPLIERS`](04-tedarikci.md#ap_suppliers) | matches VENDOR_ID |
| `VENDOR_SITE_ID` | [`AP_SUPPLIER_SITES_ALL`](04-tedarikci.md#ap_supplier_sites_all) | matches VENDOR_SITE_ID |

## AP_LOOKUP_CODES

Payables lookup codes

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DISPLAYED_FIELD` | VARCHAR2 |  | Displayed value |
| `LOOKUP_CODE` | VARCHAR2 |  | Lookup code |
| `LOOKUP_TYPE` | VARCHAR2 |  | Lookup type |
| `DESCRIPTION` | VARCHAR2 |  | Description * |
| `ENABLED_FLAG` | VARCHAR2 |  | Enabled flag * |
| `INACTIVE_DATE` | DATE |  | Inactive date * |
