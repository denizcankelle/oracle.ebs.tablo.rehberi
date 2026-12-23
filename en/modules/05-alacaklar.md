# Receivables (AR)

[← Home](../README.md) · [Türkçe](../../moduller/05-alacaklar.md) · 35 tables

| Table | Description |
|---|---|
| [`RA_CUSTOMER_TRX_ALL`](#ra_customer_trx_all) | Customer invoice and memo headers |
| [`RA_CUSTOMER_TRX_LINES_ALL`](#ra_customer_trx_lines_all) | Customer invoice lines |
| [`RA_CUST_TRX_LINE_GL_DIST_ALL`](#ra_cust_trx_line_gl_dist_all) | Accounting distributions of invoice lines |
| [`RA_CUST_TRX_LINE_SALESREPS_ALL`](#ra_cust_trx_line_salesreps_all) | Salespeople credited on invoice lines |
| [`RA_CUST_TRX_TYPES_ALL`](#ra_cust_trx_types_all) | Transaction types |
| [`RA_BATCHES_ALL`](#ra_batches_all) | Transaction batches |
| [`RA_BATCH_SOURCES_ALL`](#ra_batch_sources_all) | Transaction batch sources |
| [`RA_TERMS_TL`](#ra_terms_tl) | Customer payment terms |
| [`RA_TERMS_B`](#ra_terms_b) | Base record of customer payment terms |
| [`RA_TERMS_LINES`](#ra_terms_lines) | Lines of a customer payment term |
| [`RA_RULES`](#ra_rules) | Accounting and invoicing rules |
| [`RA_INTERFACE_LINES_ALL`](#ra_interface_lines_all) | Invoice import lines (AutoInvoice) |
| [`RA_INTERFACE_DISTRIBUTIONS_ALL`](#ra_interface_distributions_all) | Invoice import distributions |
| [`RA_INTERFACE_ERRORS_ALL`](#ra_interface_errors_all) | Invoice import errors |
| [`AR_PAYMENT_SCHEDULES_ALL`](#ar_payment_schedules_all) | Receivable installments, due dates and remaining amount |
| [`AR_CASH_RECEIPTS_ALL`](#ar_cash_receipts_all) | Receipts |
| [`AR_CASH_RECEIPT_HISTORY_ALL`](#ar_cash_receipt_history_all) | Receipt history |
| [`AR_RECEIVABLE_APPLICATIONS_ALL`](#ar_receivable_applications_all) | Applications of receipts and credit memos |
| [`AR_MISC_CASH_DISTRIBUTIONS_ALL`](#ar_misc_cash_distributions_all) | Miscellaneous receipt distributions |
| [`AR_ADJUSTMENTS_ALL`](#ar_adjustments_all) | Receivable adjustments |
| [`AR_DISTRIBUTIONS_ALL`](#ar_distributions_all) | Accounting lines of receipts and adjustments |
| [`AR_BATCHES_ALL`](#ar_batches_all) | Receipt batches |
| [`AR_RECEIPT_METHODS`](#ar_receipt_methods) | Receipt methods |
| [`AR_RECEIPT_METHOD_ACCOUNTS_ALL`](#ar_receipt_method_accounts_all) | Bank accounts of receipt methods |
| [`AR_RECEIPT_CLASSES`](#ar_receipt_classes) | Receipt classes |
| [`AR_RECEIVABLES_TRX_ALL`](#ar_receivables_trx_all) | Receivables activities (such as adjustments, write-offs) |
| [`AR_MEMO_LINES_ALL_B`](#ar_memo_lines_all_b) | Standard memo lines |
| [`AR_COLLECTORS`](#ar_collectors) | Collectors |
| [`AR_STATEMENT_CYCLES`](#ar_statement_cycles) | Statement cycles |
| [`AR_AGING_BUCKETS`](#ar_aging_buckets) | Aging bucket sets |
| [`AR_AGING_BUCKET_LINES_B`](#ar_aging_bucket_lines_b) | Aging bucket lines |
| [`AR_SYSTEM_PARAMETERS_ALL`](#ar_system_parameters_all) | Receivables system options |
| [`AR_CONS_INV_ALL`](#ar_cons_inv_all) | Consolidated billing invoices |
| [`AR_LOOKUPS`](#ar_lookups) | Receivables lookup codes |
| [`RA_SALESREPS_ALL`](#ra_salesreps_all) | Salespeople (older view) |

## RA_CUSTOMER_TRX_ALL

Customer invoice and memo headers

> Holds all operating units together: filter on `ORG_ID`.

> Fields seen in queries, without a description: `CUSTOMER_REFERENCE_DATE`, `INTERFACE_HEADER_ATTRIBUTE1`, `INTERFACE_HEADER_ATTRIBUTE10`, `INTERNAL_NOTES`, `PRINTING_COUNT`, `PRINTING_LAST_PRINTED`, `PURCHASE_ORDER_DATE`, `PURCHASE_ORDER_REVISION`, `REMIT_TO_ADDRESS_ID`, `SOLD_TO_SITE_USE_ID`, `SPECIAL_INSTRUCTIONS`, `WAYBILL_NUMBER`

**Primary key:** `CUSTOMER_TRX_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CUSTOMER_TRX_ID` | NUMBER |  | Invoice (transaction) ID |
| `TRX_NUMBER` | VARCHAR2 |  | Transaction number |
| `TRX_DATE` | DATE |  | Transaction date |
| `BILL_TO_CUSTOMER_ID` | NUMBER |  | Bill-to customer |
| `CUST_TRX_TYPE_ID` | NUMBER |  | Transaction type (receivables) |
| `ORG_ID` | NUMBER |  | Operating unit (org_id) |
| `BILL_TO_SITE_USE_ID` | NUMBER |  | Bill-to site use |
| `COMMENTS` | VARCHAR2 |  | Comments |
| `COMPLETE_FLAG` | VARCHAR2 |  | Complete flag |
| `BATCH_SOURCE_ID` | NUMBER |  | Batch source |
| `DOC_SEQUENCE_VALUE` | NUMBER |  | Document sequence number |
| `INVOICE_CURRENCY_CODE` | VARCHAR2 |  | Invoice currency |
| `PRIMARY_SALESREP_ID` | NUMBER |  | Primary salesperson |
| `PURCHASE_ORDER` | VARCHAR2 |  | Customer order number on the invoice |
| `INTERFACE_HEADER_CONTEXT` | VARCHAR2 |  | Interface header context |
| `SHIP_TO_CUSTOMER_ID` | NUMBER |  | Ship to customer |
| `INVOICING_RULE_ID` | NUMBER |  | Invoicing rule |
| `SHIP_TO_SITE_USE_ID` | NUMBER |  | Ship to site use |
| `TERM_ID` | NUMBER |  | Payment terms ID |
| `PREVIOUS_CUSTOMER_TRX_ID` | NUMBER |  | Invoice credited by the memo |
| `CT_REFERENCE` | VARCHAR2 |  | Invoice reference |
| `STATUS_TRX` | VARCHAR2 |  | Transaction status (invoice) |
| `BATCH_ID` | NUMBER |  | Batch |
| `PRINTING_OPTION` | VARCHAR2 |  | Printing option |
| `CUSTOMER_REFERENCE` | VARCHAR2 |  | Customer reference |
| `EXCHANGE_RATE` | NUMBER |  | Exchange rate |
| `PRINTING_ORIGINAL_DATE` | DATE |  | Printing original date |
| `RECEIPT_METHOD_ID` | NUMBER |  | Receipt method |
| `SHIP_DATE_ACTUAL` | DATE |  | Ship date on the invoice |
| `SOLD_TO_CUSTOMER_ID` | NUMBER |  | Sold to customer |
| `SET_OF_BOOKS_ID` | NUMBER |  | Set of books (11i) |
| `LEGAL_ENTITY_ID` | NUMBER |  | Legal entity |
| `PAYMENT_TRXN_EXTENSION_ID` | NUMBER |  | Payment transaction extension |
| `ATTRIBUTE_CATEGORY` | VARCHAR2 |  | Attribute category |
| `FOB_POINT` | VARCHAR2 |  | FOB point |
| `REASON_CODE` | VARCHAR2 |  | Reason |
| `SHIP_VIA` | VARCHAR2 |  | Ship via |
| `CREATED_BY` | NUMBER |  | Created by |
| `CREATION_DATE` | DATE |  | Creation date |
| `LAST_UPDATED_BY` | NUMBER |  | Last updated by |
| `LAST_UPDATE_DATE` | DATE |  | Last update date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BILL_TO_CUSTOMER_ID` | [`HZ_CUST_ACCOUNTS`](06-musteri.md#hz_cust_accounts) | matches CUST_ACCOUNT_ID |
| `CUST_TRX_TYPE_ID` | [`RA_CUST_TRX_TYPES_ALL`](#ra_cust_trx_types_all) | matches CUST_TRX_TYPE_ID |
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | matches ORGANIZATION_ID |
| `BILL_TO_SITE_USE_ID` | [`HZ_CUST_SITE_USES_ALL`](06-musteri.md#hz_cust_site_uses_all) | matches SITE_USE_ID |
| `BATCH_SOURCE_ID` | [`RA_BATCH_SOURCES_ALL`](#ra_batch_sources_all) | matches BATCH_SOURCE_ID |
| `INVOICE_CURRENCY_CODE` | [`FND_CURRENCIES`](21-kurulus.md#fnd_currencies) | matches CURRENCY_CODE |
| `PRIMARY_SALESREP_ID` | [`JTF_RS_SALESREPS`](11-siparis.md#jtf_rs_salesreps) | matches SALESREP_ID |
| `SHIP_TO_CUSTOMER_ID` | [`HZ_CUST_ACCOUNTS`](06-musteri.md#hz_cust_accounts) | matches CUST_ACCOUNT_ID |
| `SHIP_TO_SITE_USE_ID` | [`HZ_CUST_SITE_USES_ALL`](06-musteri.md#hz_cust_site_uses_all) | matches SITE_USE_ID |
| `TERM_ID` | [`RA_TERMS_B`](#ra_terms_b) | matches TERM_ID |
| `PREVIOUS_CUSTOMER_TRX_ID` | [`RA_CUSTOMER_TRX_ALL`](#ra_customer_trx_all) | matches CUSTOMER_TRX_ID (same table) |
| `RECEIPT_METHOD_ID` | [`AR_RECEIPT_METHODS`](#ar_receipt_methods) | matches RECEIPT_METHOD_ID |
| `SOLD_TO_CUSTOMER_ID` | [`HZ_CUST_ACCOUNTS`](06-musteri.md#hz_cust_accounts) | matches CUST_ACCOUNT_ID |
| `SET_OF_BOOKS_ID` | [`GL_LEDGERS`](01-genel-muhasebe.md#gl_ledgers) | matches LEDGER_ID |
| `LEGAL_ENTITY_ID` | [`XLE_ENTITY_PROFILES`](21-kurulus.md#xle_entity_profiles) | matches LEGAL_ENTITY_ID |

## RA_CUSTOMER_TRX_LINES_ALL

Customer invoice lines

> Holds all operating units together: filter on `ORG_ID`.

> Fields seen in queries, without a description: `HISTORICAL_FLAG`, `TAXABLE_AMOUNT`, `TAX_EXEMPT_NUMBER`, `TAX_EXEMPT_REASON_CODE`, `TRANSLATED_DESCRIPTION`

**Primary key:** `CUSTOMER_TRX_LINE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CUSTOMER_TRX_LINE_ID` | NUMBER |  | Invoice line ID |
| `CUSTOMER_TRX_ID` | NUMBER |  | Invoice (transaction) ID |
| `LINE_TYPE` | VARCHAR2 |  | Line type (LINE, TAX, FREIGHT, CB) |
| `EXTENDED_AMOUNT` | NUMBER |  | Extended amount |
| `INVENTORY_ITEM_ID` | NUMBER |  | Inventory item ID |
| `LINE_NUMBER` | NUMBER |  | Line no. |
| `QUANTITY_INVOICED` | NUMBER |  | Quantity invoiced |
| `DESCRIPTION` | VARCHAR2 |  | Description |
| `WAREHOUSE_ID` | NUMBER |  | Warehouse (organization) |
| `INTERFACE_LINE_CONTEXT` | VARCHAR2 |  | Interface line context |
| `UNIT_SELLING_PRICE` | NUMBER |  | Unit selling price |
| `TAX_RECOVERABLE` | NUMBER |  | Tax recoverable |
| `ORG_ID` | NUMBER |  | Operating unit (org_id) |
| `LINE_RECOVERABLE` | NUMBER |  | Line recoverable |
| `SALES_ORDER_LINE` | VARCHAR2 |  | Sales order line |
| `ACCOUNTING_RULE_ID` | NUMBER |  | Accounting rule |
| `SALES_ORDER` | VARCHAR2 |  | Sales order |
| `LINK_TO_CUST_TRX_LINE_ID` | NUMBER |  | Parent invoice line |
| `UOM_CODE` | VARCHAR2 |  | Unit code |
| `TAX_CLASSIFICATION_CODE` | VARCHAR2 |  | Tax classification code |
| `TAX_RATE` | NUMBER |  | Tax rate |
| `PREVIOUS_CUSTOMER_TRX_LINE_ID` | NUMBER |  | Invoice line credited by the memo |
| `QUANTITY_CREDITED` | NUMBER |  | Quantity credited |
| `REVENUE_AMOUNT` | NUMBER |  | Revenue amount |
| `SALES_ORDER_DATE` | DATE |  | Sales order date |
| `UNIT_STANDARD_PRICE` | NUMBER |  | Unit standard price |
| `REASON_CODE` | VARCHAR2 |  | Reason |
| `TAX_LINE_ID` | NUMBER |  | Tax line |
| `CREATION_DATE` | DATE |  | Creation date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CUSTOMER_TRX_ID` | [`RA_CUSTOMER_TRX_ALL`](#ra_customer_trx_all) | matches CUSTOMER_TRX_ID |
| `INVENTORY_ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | matches INVENTORY_ITEM_ID |
| `WAREHOUSE_ID` | [`MTL_PARAMETERS`](13-stok-tanim.md#mtl_parameters) | matches ORGANIZATION_ID |
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | matches ORGANIZATION_ID |
| `TAX_LINE_ID` | [`ZX_LINES`](08-vergi.md#zx_lines) | matches TAX_LINE_ID |

## RA_CUST_TRX_LINE_GL_DIST_ALL

Accounting distributions of invoice lines

> Holds all operating units together: filter on `ORG_ID`.

**Primary key:** `CUST_TRX_LINE_GL_DIST_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CUST_TRX_LINE_GL_DIST_ID` | NUMBER |  | Customer transaction line GL distribution |
| `CODE_COMBINATION_ID` | NUMBER |  | Account combination ID |
| `CUSTOMER_TRX_ID` | NUMBER |  | Invoice (transaction) ID |
| `CUSTOMER_TRX_LINE_ID` | NUMBER |  | Invoice line ID |
| `ACCOUNT_CLASS` | VARCHAR2 |  | Account class (REC receivable, REV revenue, TAX, FREIGHT, ROUND rounding, UNEARN unearned revenue) |
| `ACCTD_AMOUNT` | NUMBER |  | Amount (ledger currency) |
| `AMOUNT` | NUMBER |  | Amount |
| `LATEST_REC_FLAG` | VARCHAR2 |  | Is it the latest record? |
| `GL_DATE` | DATE |  | Accounting (GL) date |
| `ACCOUNT_SET_FLAG` | VARCHAR2 |  | Account set flag |
| `EVENT_ID` | NUMBER |  | Event |
| `GL_POSTED_DATE` | DATE |  | GL posted date |
| `ORG_ID` | NUMBER |  | Operating unit (org_id) |
| `PERCENT` | NUMBER |  | Percentage |
| `COMMENTS` | VARCHAR2 |  | Comments * |
| `CREATION_DATE` | DATE |  | Creation date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CODE_COMBINATION_ID` | [`GL_CODE_COMBINATIONS`](01-genel-muhasebe.md#gl_code_combinations) | matches CODE_COMBINATION_ID |
| `CUSTOMER_TRX_ID` | [`RA_CUSTOMER_TRX_ALL`](#ra_customer_trx_all) | matches CUSTOMER_TRX_ID |
| `CUSTOMER_TRX_LINE_ID` | [`RA_CUSTOMER_TRX_LINES_ALL`](#ra_customer_trx_lines_all) | matches CUSTOMER_TRX_LINE_ID |
| `EVENT_ID` | [`XLA_EVENTS`](02-alt-defter.md#xla_events) | matches EVENT_ID |
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | matches ORGANIZATION_ID |

## RA_CUST_TRX_LINE_SALESREPS_ALL

Salespeople credited on invoice lines

> Holds all operating units together: filter on `ORG_ID`.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CUST_TRX_LINE_SALESREP_ID` | NUMBER |  | Sales credit record * |
| `CUSTOMER_TRX_ID` | NUMBER |  | Invoice (transaction) ID * |
| `CUSTOMER_TRX_LINE_ID` | NUMBER |  | Invoice line ID * |
| `SALESREP_ID` | NUMBER |  | Salesperson * |
| `REVENUE_AMOUNT_SPLIT` | NUMBER |  | Revenue credited to the salesperson * |
| `REVENUE_PERCENT_SPLIT` | NUMBER |  | Revenue percentage credited to the salesperson * |
| `ORG_ID` | NUMBER |  | Operating unit (org_id) * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CUSTOMER_TRX_ID` | [`RA_CUSTOMER_TRX_ALL`](#ra_customer_trx_all) | matches CUSTOMER_TRX_ID |
| `CUSTOMER_TRX_LINE_ID` | [`RA_CUSTOMER_TRX_LINES_ALL`](#ra_customer_trx_lines_all) | matches CUSTOMER_TRX_LINE_ID |
| `SALESREP_ID` | [`JTF_RS_SALESREPS`](11-siparis.md#jtf_rs_salesreps) | matches SALESREP_ID |
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | matches ORGANIZATION_ID |

## RA_CUST_TRX_TYPES_ALL

Transaction types

> Holds all operating units together: filter on `ORG_ID`.

> Fields seen in queries, without a description: `ADJ_POST_TO_GL`, `ALLOW_FREIGHT_FLAG`, `ALLOW_OVERAPPLICATION_FLAG`, `CREATION_SIGN`, `DEFAULT_PRINTING_OPTION`, `DEFAULT_STATUS`, `EXCLUDE_FROM_LATE_CHARGES`, `NATURAL_APPLICATION_ONLY_FLAG`, `POST_TO_GL`

**Primary key:** `CUST_TRX_TYPE_ID, ORG_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CUST_TRX_TYPE_ID` | NUMBER |  | Transaction type (receivables) |
| `ORG_ID` | NUMBER |  | Operating unit (org_id) |
| `NAME` | VARCHAR2 |  | Name |
| `TYPE` | VARCHAR2 |  | Transaction class (INV invoice, CM credit memo, DM debit memo, PMT receipt, CB chargeback) |
| `DESCRIPTION` | VARCHAR2 |  | Description |
| `ACCOUNTING_AFFECT_FLAG` | VARCHAR2 |  | Accounting affect flag |
| `GL_ID_REV` | NUMBER |  | Revenue account |
| `CREDIT_MEMO_TYPE_ID` | NUMBER |  | Credit memo type |
| `GL_ID_REC` | NUMBER |  | Receivable account |
| `END_DATE` | DATE |  | End date * |
| `GL_ID_CLEARING` | NUMBER |  | Clearing account * |
| `GL_ID_FREIGHT` | NUMBER |  | Freight account * |
| `GL_ID_TAX` | NUMBER |  | Tax account * |
| `GL_ID_UNBILLED` | NUMBER |  | Unbilled receivable account * |
| `GL_ID_UNEARNED` | NUMBER |  | Unearned revenue account * |
| `START_DATE` | DATE |  | Start date * |
| `CREATED_BY` | NUMBER |  | Created by |
| `CREATION_DATE` | DATE |  | Creation date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | matches ORGANIZATION_ID |
| `GL_ID_REV` | [`GL_CODE_COMBINATIONS`](01-genel-muhasebe.md#gl_code_combinations) | matches CODE_COMBINATION_ID |
| `GL_ID_REC` | [`GL_CODE_COMBINATIONS`](01-genel-muhasebe.md#gl_code_combinations) | matches CODE_COMBINATION_ID |

## RA_BATCHES_ALL

Transaction batches

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `NAME` | VARCHAR2 |  | Name |
| `BATCH_DATE` | DATE |  | Batch date * |
| `BATCH_ID` | NUMBER |  | Batch * |
| `CONTROL_AMOUNT` | NUMBER |  | Control amount * |
| `CONTROL_COUNT` | NUMBER |  | Control count * |
| `GL_DATE` | DATE |  | Accounting (GL) date * |
| `REQUEST_ID` | NUMBER |  | Request * |
| `TYPE` | VARCHAR2 |  | Type * |

## RA_BATCH_SOURCES_ALL

Transaction batch sources

> Holds all operating units together: filter on `ORG_ID`.

> Fields seen in queries, without a description: `LAST_BATCH_NUM`

**Primary key:** `BATCH_SOURCE_ID, ORG_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BATCH_SOURCE_ID` | NUMBER |  | Batch source |
| `ORG_ID` | NUMBER |  | Operating unit (org_id) |
| `NAME` | VARCHAR2 |  | Name |
| `DESCRIPTION` | VARCHAR2 |  | Description |
| `DEFAULT_INV_TRX_TYPE` | VARCHAR2 |  | Default invoice type * |
| `STATUS` | VARCHAR2 |  | Status (A active, I inactive) * |
| `CREATED_BY` | NUMBER |  | Created by |
| `CREATION_DATE` | DATE |  | Creation date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | matches ORGANIZATION_ID |

## RA_TERMS_TL

Customer payment terms

> There is one row per language: filter on `LANGUAGE = USERENV('LANG')`.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `NAME` | VARCHAR2 |  | Name |
| `TERM_ID` | NUMBER |  | Payment terms ID |
| `DESCRIPTION` | VARCHAR2 |  | Description |
| `LANGUAGE` | VARCHAR2 |  | Language |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `TERM_ID` | [`RA_TERMS_B`](#ra_terms_b) | matches TERM_ID |

## RA_TERMS_B

Base record of customer payment terms

**Primary key:** `TERM_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `TERM_ID` | NUMBER |  | Payment terms ID |
| `BASE_AMOUNT` | NUMBER |  | Amount (ledger currency) |
| `CREDIT_CHECK_FLAG` | VARCHAR2 |  | Is credit checked? |
| `FIRST_INSTALLMENT_CODE` | VARCHAR2 |  | How tax and freight are split over installments |
| `PREPAYMENT_FLAG` | VARCHAR2 |  | Is it a prepayment? |
| `PRINTING_LEAD_DAYS` | NUMBER |  | Printing lead days |
| `BILLING_CYCLE_ID` | NUMBER |  | Billing cycle * |
| `DUE_CUTOFF_DAY` | NUMBER |  | Cut-off day of the month * |
| `END_DATE_ACTIVE` | DATE |  | End date active * |
| `START_DATE_ACTIVE` | DATE |  | Start date active * |
| `CREATED_BY` | NUMBER |  | Created by |
| `CREATION_DATE` | DATE |  | Creation date |
| `LAST_UPDATE_DATE` | DATE |  | Last update date |

## RA_TERMS_LINES

Lines of a customer payment term

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DUE_DATE` | DATE |  | Due date * |
| `DUE_DAYS` | NUMBER |  | Due days * |
| `DUE_DAY_OF_MONTH` | NUMBER |  | Due day of the month * |
| `DUE_MONTHS_FORWARD` | NUMBER |  | Months ahead for the due date * |
| `RELATIVE_AMOUNT` | NUMBER |  | Relative amount of the installment * |
| `SEQUENCE_NUM` | NUMBER |  | Sequence number * |
| `TERM_ID` | NUMBER |  | Payment terms ID * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `TERM_ID` | [`RA_TERMS_B`](#ra_terms_b) | matches TERM_ID |

## RA_RULES

Accounting and invoicing rules

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `NAME` | VARCHAR2 |  | Name |
| `RULE_ID` | NUMBER |  | Rule |
| `TYPE` | VARCHAR2 |  | Rule type (I invoicing, A accounting) * |
| `STATUS` | VARCHAR2 |  | Status * |
| `FREQUENCY` | VARCHAR2 |  | Frequency * |
| `OCCURRENCES` | NUMBER |  | Number of occurrences * |
| `DESCRIPTION` | VARCHAR2 |  | Description * |

## RA_INTERFACE_LINES_ALL

Invoice import lines (AutoInvoice)

> Holds all operating units together: filter on `ORG_ID`.

> Fields seen in queries, without a description: `BATCH_SOURCE_NAME`, `INTERFACE_STATUS`, `MEMO_LINE_NAME`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `INTERFACE_LINE_ID` | NUMBER |  | Interface line |
| `INTERFACE_LINE_CONTEXT` | VARCHAR2 |  | Interface line context |
| `ORG_ID` | NUMBER |  | Operating unit (org_id) |
| `ORIG_SYSTEM_BILL_CUSTOMER_ID` | NUMBER |  | Original system bill customer |
| `TRX_DATE` | DATE |  | Transaction date |
| `AMOUNT` | NUMBER |  | Amount |
| `DESCRIPTION` | VARCHAR2 |  | Description |
| `GL_DATE` | DATE |  | Accounting (GL) date |
| `QUANTITY` | NUMBER |  | Quantity |
| `REQUEST_ID` | NUMBER |  | Request |
| `TRX_NUMBER` | VARCHAR2 |  | Transaction number |
| `UNIT_SELLING_PRICE` | NUMBER |  | Unit selling price |
| `WAREHOUSE_ID` | NUMBER |  | Warehouse (organization) |
| `LINE_NUMBER` | NUMBER |  | Line no. * |
| `RECEIPT_METHOD_ID` | NUMBER |  | Receipt method * |
| `CREATED_BY` | NUMBER |  | Created by |
| `CREATION_DATE` | DATE |  | Creation date |
| `LAST_UPDATE_DATE` | DATE |  | Last update date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | matches ORGANIZATION_ID |
| `WAREHOUSE_ID` | [`MTL_PARAMETERS`](13-stok-tanim.md#mtl_parameters) | matches ORGANIZATION_ID |
| `RECEIPT_METHOD_ID` | [`AR_RECEIPT_METHODS`](#ar_receipt_methods) | matches RECEIPT_METHOD_ID |

## RA_INTERFACE_DISTRIBUTIONS_ALL

Invoice import distributions

> Holds all operating units together: filter on `ORG_ID`.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `INTERFACE_LINE_ID` | NUMBER |  | Interface line * |
| `INTERFACE_LINE_CONTEXT` | VARCHAR2 |  | Interface line context * |
| `ACCOUNT_CLASS` | VARCHAR2 |  | Account class * |
| `AMOUNT` | NUMBER |  | Amount * |
| `PERCENT` | NUMBER |  | Percentage * |
| `CODE_COMBINATION_ID` | NUMBER |  | Account combination ID * |
| `ORG_ID` | NUMBER |  | Operating unit (org_id) * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CODE_COMBINATION_ID` | [`GL_CODE_COMBINATIONS`](01-genel-muhasebe.md#gl_code_combinations) | matches CODE_COMBINATION_ID |
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | matches ORGANIZATION_ID |

## RA_INTERFACE_ERRORS_ALL

Invoice import errors

> Holds all operating units together: filter on `ORG_ID`.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `INTERFACE_LINE_ID` | NUMBER |  | Interface line |
| `MESSAGE_TEXT` | VARCHAR2 |  | Message text |
| `INTERFACE_SALESCREDIT_ID` | NUMBER |  | Imported sales credit * |
| `INTERFACE_DISTRIBUTION_ID` | NUMBER |  | Imported distribution * |
| `INVALID_VALUE` | VARCHAR2 |  | Invalid value * |
| `ORG_ID` | NUMBER |  | Operating unit (org_id) * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | matches ORGANIZATION_ID |

## AR_PAYMENT_SCHEDULES_ALL

Receivable installments, due dates and remaining amount

> Holds all operating units together: filter on `ORG_ID`.

> Fields seen in queries, without a description: `IN_COLLECTION`

**Primary key:** `PAYMENT_SCHEDULE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PAYMENT_SCHEDULE_ID` | NUMBER |  | Installment record |
| `CUSTOMER_TRX_ID` | NUMBER |  | Invoice (transaction) ID |
| `AMOUNT_DUE_ORIGINAL` | NUMBER |  | Original amount |
| `GL_DATE` | DATE |  | Accounting (GL) date |
| `DUE_DATE` | DATE |  | Due date |
| `AMOUNT_DUE_REMAINING` | NUMBER |  | Remaining amount |
| `INVOICE_CURRENCY_CODE` | VARCHAR2 |  | Invoice currency |
| `CASH_RECEIPT_ID` | NUMBER |  | Cash receipt (when the class is PMT) |
| `TRX_NUMBER` | VARCHAR2 |  | Transaction number |
| `CLASS` | VARCHAR2 |  | Transaction class (INV invoice, CM credit memo, DM debit memo, PMT receipt, CB chargeback) |
| `CUSTOMER_ID` | NUMBER |  | Customer |
| `ORG_ID` | NUMBER |  | Operating unit (org_id) |
| `STATUS` | VARCHAR2 |  | Status (OP open, CL closed) |
| `CUSTOMER_SITE_USE_ID` | NUMBER |  | Customer site use |
| `TERMS_SEQUENCE_NUMBER` | NUMBER |  | Terms sequence number |
| `AMOUNT_APPLIED` | NUMBER |  | Amount applied |
| `AMOUNT_CREDITED` | NUMBER |  | Amount credited by credit memos |
| `AMOUNT_IN_DISPUTE` | NUMBER |  | Amount in dispute |
| `GL_DATE_CLOSED` | DATE |  | GL date closed |
| `TRX_DATE` | DATE |  | Transaction date |
| `ACCTD_AMOUNT_DUE_REMAINING` | NUMBER |  | Remaining amount (ledger currency) |
| `ACTUAL_DATE_CLOSED` | DATE |  | Actual date closed |
| `EXCHANGE_RATE` | NUMBER |  | Exchange rate |
| `TERM_ID` | NUMBER |  | Payment terms ID |
| `AMOUNT_ADJUSTED` | NUMBER |  | Amount adjusted |
| `CONS_INV_ID` | NUMBER |  | Consolidated invoice |
| `TAX_ORIGINAL` | NUMBER |  | Tax original |
| `CUST_TRX_TYPE_ID` | NUMBER |  | Transaction type (receivables) |
| `PROGRAM_APPLICATION_ID` | NUMBER |  | Program application * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CUSTOMER_TRX_ID` | [`RA_CUSTOMER_TRX_ALL`](#ra_customer_trx_all) | matches CUSTOMER_TRX_ID |
| `INVOICE_CURRENCY_CODE` | [`FND_CURRENCIES`](21-kurulus.md#fnd_currencies) | matches CURRENCY_CODE |
| `CASH_RECEIPT_ID` | [`AR_CASH_RECEIPTS_ALL`](#ar_cash_receipts_all) | matches CASH_RECEIPT_ID |
| `CUSTOMER_ID` | [`HZ_CUST_ACCOUNTS`](06-musteri.md#hz_cust_accounts) | matches CUST_ACCOUNT_ID |
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | matches ORGANIZATION_ID |
| `CUSTOMER_SITE_USE_ID` | [`HZ_CUST_SITE_USES_ALL`](06-musteri.md#hz_cust_site_uses_all) | matches SITE_USE_ID |
| `TERM_ID` | [`RA_TERMS_B`](#ra_terms_b) | matches TERM_ID |
| `CUST_TRX_TYPE_ID` | [`RA_CUST_TRX_TYPES_ALL`](#ra_cust_trx_types_all) | matches CUST_TRX_TYPE_ID |
| `PROGRAM_APPLICATION_ID` | [`FND_APPLICATION`](22-sistem.md#fnd_application) | matches APPLICATION_ID |

## AR_CASH_RECEIPTS_ALL

Receipts

> Holds all operating units together: filter on `ORG_ID`.

> Fields seen in queries, without a description: `ANTICIPATED_CLEARING_DATE`, `ISSUE_DATE`, `REVERSAL_DATE`

**Primary key:** `CASH_RECEIPT_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CASH_RECEIPT_ID` | NUMBER |  | Cash receipt |
| `RECEIPT_NUMBER` | VARCHAR2 |  | Receipt number (cash) |
| `PAY_FROM_CUSTOMER` | NUMBER |  | Paying customer |
| `DOC_SEQUENCE_VALUE` | NUMBER |  | Document sequence number |
| `RECEIPT_DATE` | DATE |  | Receipt date |
| `AMOUNT` | NUMBER |  | Amount |
| `CUSTOMER_SITE_USE_ID` | NUMBER |  | Customer site use |
| `STATUS` | VARCHAR2 |  | Status (APP applied, UNAPP unapplied, UNID unidentified, NSF non-sufficient funds, REV reversed) |
| `CURRENCY_CODE` | VARCHAR2 |  | Currency |
| `REMIT_BANK_ACCT_USE_ID` | NUMBER |  | Remit bank account use |
| `RECEIPT_METHOD_ID` | NUMBER |  | Receipt method |
| `TYPE` | VARCHAR2 |  | Receipt type (CASH customer, MISC miscellaneous) |
| `ORG_ID` | NUMBER |  | Operating unit (org_id) |
| `MISC_PAYMENT_SOURCE` | VARCHAR2 |  | Miscellaneous payment source |
| `COMMENTS` | VARCHAR2 |  | Comments |
| `DEPOSIT_DATE` | DATE |  | Deposit date |
| `ATTRIBUTE_CATEGORY` | VARCHAR2 |  | Attribute category |
| `CUSTOMER_RECEIPT_REFERENCE` | VARCHAR2 |  | Customer receipt reference |
| `EXCHANGE_RATE` | NUMBER |  | Exchange rate |
| `PAYMENT_TRXN_EXTENSION_ID` | NUMBER |  | Payment transaction extension |
| `RECEIVABLES_TRX_ID` | NUMBER |  | Receivables transaction |
| `CONFIRMED_FLAG` | VARCHAR2 |  | Confirmed flag |
| `EXCHANGE_DATE` | DATE |  | Exchange date |
| `EXCHANGE_RATE_TYPE` | VARCHAR2 |  | Rate type (document) |
| `LEGAL_ENTITY_ID` | NUMBER |  | Legal entity |
| `REFERENCE_TYPE` | VARCHAR2 |  | Reference type |
| `CREATED_BY` | NUMBER |  | Created by |
| `CREATION_DATE` | DATE |  | Creation date |
| `LAST_UPDATED_BY` | NUMBER |  | Last updated by |
| `LAST_UPDATE_DATE` | DATE |  | Last update date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PAY_FROM_CUSTOMER` | [`HZ_CUST_ACCOUNTS`](06-musteri.md#hz_cust_accounts) | matches CUST_ACCOUNT_ID |
| `CUSTOMER_SITE_USE_ID` | [`HZ_CUST_SITE_USES_ALL`](06-musteri.md#hz_cust_site_uses_all) | matches SITE_USE_ID |
| `CURRENCY_CODE` | [`FND_CURRENCIES`](21-kurulus.md#fnd_currencies) | matches CURRENCY_CODE |
| `REMIT_BANK_ACCT_USE_ID` | [`CE_BANK_ACCT_USES_ALL`](07-banka.md#ce_bank_acct_uses_all) | matches BANK_ACCT_USE_ID |
| `RECEIPT_METHOD_ID` | [`AR_RECEIPT_METHODS`](#ar_receipt_methods) | matches RECEIPT_METHOD_ID |
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | matches ORGANIZATION_ID |
| `LEGAL_ENTITY_ID` | [`XLE_ENTITY_PROFILES`](21-kurulus.md#xle_entity_profiles) | matches LEGAL_ENTITY_ID |

## AR_CASH_RECEIPT_HISTORY_ALL

Receipt history

> Holds all operating units together: filter on `ORG_ID`.

**Primary key:** `CASH_RECEIPT_HISTORY_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CASH_RECEIPT_HISTORY_ID` | NUMBER |  | Cash receipt history |
| `CASH_RECEIPT_ID` | NUMBER |  | Cash receipt |
| `GL_DATE` | DATE |  | Accounting (GL) date |
| `STATUS` | VARCHAR2 |  | Status (CONFIRMED, REMITTED, CLEARED, REVERSED) |
| `ACCTD_AMOUNT` | NUMBER |  | Amount (ledger currency) |
| `CURRENT_RECORD_FLAG` | VARCHAR2 |  | Is it the latest status record? |
| `BATCH_ID` | NUMBER |  | Receipt batch |
| `AMOUNT` | NUMBER |  | Amount |
| `ACCOUNT_CODE_COMBINATION_ID` | NUMBER |  | Account |
| `FIRST_POSTED_RECORD_FLAG` | VARCHAR2 |  | First posted record flag |
| `TRX_DATE` | DATE |  | Transaction date |
| `ACCTD_FACTOR_DISCOUNT_AMOUNT` | NUMBER |  | Bank charges (ledger currency) |
| `FACTOR_DISCOUNT_AMOUNT` | NUMBER |  | Bank charges |
| `ORG_ID` | NUMBER |  | Operating unit (org_id) |
| `REVERSAL_GL_DATE` | DATE |  | Reversal GL date |
| `CREATED_BY` | NUMBER |  | Created by |
| `CREATION_DATE` | DATE |  | Creation date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CASH_RECEIPT_ID` | [`AR_CASH_RECEIPTS_ALL`](#ar_cash_receipts_all) | matches CASH_RECEIPT_ID |
| `BATCH_ID` | [`AR_BATCHES_ALL`](#ar_batches_all) | matches BATCH_ID |
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | matches ORGANIZATION_ID |

## AR_RECEIVABLE_APPLICATIONS_ALL

Applications of receipts and credit memos

> Holds all operating units together: filter on `ORG_ID`.

> Fields seen in queries, without a description: `ACCTD_EARNED_DISCOUNT_TAKEN`, `ACCTD_UNEARNED_DISCOUNT_TAKEN`, `APPLICATION_RULE`, `EARNED_DISCOUNT_CCID`, `EARNED_DISCOUNT_TAKEN`, `ON_ACCT_CUST_ID`, `TRANS_TO_RECEIPT_RATE`, `UNEARNED_DISCOUNT_CCID`

**Primary key:** `RECEIVABLE_APPLICATION_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `RECEIVABLE_APPLICATION_ID` | NUMBER |  | Receivable application |
| `CASH_RECEIPT_ID` | NUMBER |  | Cash receipt |
| `AMOUNT_APPLIED` | NUMBER |  | Amount applied |
| `DISPLAY` | VARCHAR2 |  | Is it displayed? |
| `APPLIED_CUSTOMER_TRX_ID` | NUMBER |  | Applied customer transaction |
| `APPLY_DATE` | DATE |  | Apply date |
| `STATUS` | VARCHAR2 |  | Status (APP applied, UNAPP unapplied, ACC on account, UNID unidentified) |
| `GL_DATE` | DATE |  | Accounting (GL) date |
| `APPLIED_PAYMENT_SCHEDULE_ID` | NUMBER |  | Applied payment schedule |
| `ACCTD_AMOUNT_APPLIED_FROM` | NUMBER |  | Applying document amount (ledger currency) |
| `CUSTOMER_TRX_ID` | NUMBER |  | Invoice (transaction) ID |
| `ORG_ID` | NUMBER |  | Operating unit (org_id) |
| `APPLICATION_TYPE` | VARCHAR2 |  | Application type (cash, credit memo) |
| `PAYMENT_SCHEDULE_ID` | NUMBER |  | Installment record |
| `CODE_COMBINATION_ID` | NUMBER |  | Account combination ID |
| `CONFIRMED_FLAG` | VARCHAR2 |  | Confirmed flag |
| `ACCTD_AMOUNT_APPLIED_TO` | NUMBER |  | Applied amount (ledger currency) |
| `AMOUNT_APPLIED_FROM` | NUMBER |  | Amount applied in receipt currency |
| `APPLICATION_REF_NUM` | VARCHAR2 |  | Application reference number |
| `RECEIVABLES_TRX_ID` | NUMBER |  | Receivables transaction |
| `REVERSAL_GL_DATE` | DATE |  | Reversal GL date |
| `SET_OF_BOOKS_ID` | NUMBER |  | Set of books (11i) |
| `GL_POSTED_DATE` | DATE |  | GL posted date * |
| `CREATED_BY` | NUMBER |  | Created by |
| `CREATION_DATE` | DATE |  | Creation date |
| `LAST_UPDATED_BY` | NUMBER |  | Last updated by |
| `LAST_UPDATE_DATE` | DATE |  | Last update date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CASH_RECEIPT_ID` | [`AR_CASH_RECEIPTS_ALL`](#ar_cash_receipts_all) | matches CASH_RECEIPT_ID |
| `APPLIED_CUSTOMER_TRX_ID` | [`RA_CUSTOMER_TRX_ALL`](#ra_customer_trx_all) | matches CUSTOMER_TRX_ID |
| `APPLIED_PAYMENT_SCHEDULE_ID` | [`AR_PAYMENT_SCHEDULES_ALL`](#ar_payment_schedules_all) | matches PAYMENT_SCHEDULE_ID |
| `CUSTOMER_TRX_ID` | [`RA_CUSTOMER_TRX_ALL`](#ra_customer_trx_all) | matches CUSTOMER_TRX_ID |
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | matches ORGANIZATION_ID |
| `PAYMENT_SCHEDULE_ID` | [`AR_PAYMENT_SCHEDULES_ALL`](#ar_payment_schedules_all) | matches PAYMENT_SCHEDULE_ID |
| `CODE_COMBINATION_ID` | [`GL_CODE_COMBINATIONS`](01-genel-muhasebe.md#gl_code_combinations) | matches CODE_COMBINATION_ID |
| `SET_OF_BOOKS_ID` | [`GL_LEDGERS`](01-genel-muhasebe.md#gl_ledgers) | matches LEDGER_ID |

## AR_MISC_CASH_DISTRIBUTIONS_ALL

Miscellaneous receipt distributions

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AMOUNT` | NUMBER |  | Amount |
| `CASH_RECEIPT_ID` | NUMBER |  | Cash receipt |
| `MISC_CASH_DISTRIBUTION_ID` | NUMBER |  | Miscellaneous receipt distribution |
| `CODE_COMBINATION_ID` | NUMBER |  | Account combination ID * |
| `GL_DATE` | DATE |  | Accounting (GL) date * |
| `PERCENT` | NUMBER |  | Percentage * |
| `COMMENTS` | VARCHAR2 |  | Comments * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CASH_RECEIPT_ID` | [`AR_CASH_RECEIPTS_ALL`](#ar_cash_receipts_all) | matches CASH_RECEIPT_ID |
| `CODE_COMBINATION_ID` | [`GL_CODE_COMBINATIONS`](01-genel-muhasebe.md#gl_code_combinations) | matches CODE_COMBINATION_ID |

## AR_ADJUSTMENTS_ALL

Receivable adjustments

> Holds all operating units together: filter on `ORG_ID`.

> Fields seen in queries, without a description: `ADJUSTMENT_NUMBER`

**Primary key:** `ADJUSTMENT_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ADJUSTMENT_ID` | NUMBER |  | Adjustment |
| `CUSTOMER_TRX_ID` | NUMBER |  | Invoice (transaction) ID |
| `ORG_ID` | NUMBER |  | Operating unit (org_id) |
| `DOC_SEQUENCE_VALUE` | NUMBER |  | Document sequence number |
| `AMOUNT` | NUMBER |  | Amount |
| `APPLY_DATE` | DATE |  | Apply date |
| `GL_DATE` | DATE |  | Accounting (GL) date |
| `PAYMENT_SCHEDULE_ID` | NUMBER |  | Installment record |
| `STATUS` | VARCHAR2 |  | Status |
| `TYPE` | VARCHAR2 |  | Type |
| `CREATED_BY` | NUMBER |  | Created by |
| `CREATION_DATE` | DATE |  | Creation date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CUSTOMER_TRX_ID` | [`RA_CUSTOMER_TRX_ALL`](#ra_customer_trx_all) | matches CUSTOMER_TRX_ID |
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | matches ORGANIZATION_ID |
| `PAYMENT_SCHEDULE_ID` | [`AR_PAYMENT_SCHEDULES_ALL`](#ar_payment_schedules_all) | matches PAYMENT_SCHEDULE_ID |

## AR_DISTRIBUTIONS_ALL

Accounting lines of receipts and adjustments

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CODE_COMBINATION_ID` | NUMBER |  | Account combination ID |
| `SOURCE_TYPE` | VARCHAR2 |  | Source type |
| `SOURCE_ID` | NUMBER |  | Source |
| `SOURCE_TABLE` | VARCHAR2 |  | Source table |
| `ACCTD_AMOUNT_CR` | NUMBER |  | Credit amount (ledger currency) * |
| `ACCTD_AMOUNT_DR` | NUMBER |  | Debit amount (ledger currency) * |
| `CREATION_DATE` | DATE |  | Creation date |
| `LAST_UPDATE_DATE` | DATE |  | Last update date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CODE_COMBINATION_ID` | [`GL_CODE_COMBINATIONS`](01-genel-muhasebe.md#gl_code_combinations) | matches CODE_COMBINATION_ID |

## AR_BATCHES_ALL

Receipt batches

> Holds all operating units together: filter on `ORG_ID`.

> Fields seen in queries, without a description: `BATCH_APPLIED_STATUS`

**Primary key:** `BATCH_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BATCH_ID` | NUMBER |  | Batch |
| `NAME` | VARCHAR2 |  | Name |
| `BATCH_DATE` | DATE |  | Batch date |
| `BATCH_SOURCE_ID` | NUMBER |  | Batch source |
| `CURRENCY_CODE` | VARCHAR2 |  | Currency |
| `ORG_ID` | NUMBER |  | Operating unit (org_id) |
| `COMMENTS` | VARCHAR2 |  | Comments * |
| `CONTROL_AMOUNT` | NUMBER |  | Control amount * |
| `CONTROL_COUNT` | NUMBER |  | Control count * |
| `GL_DATE` | DATE |  | Accounting (GL) date * |
| `RECEIPT_CLASS_ID` | NUMBER |  | Receipt class * |
| `RECEIPT_METHOD_ID` | NUMBER |  | Receipt method * |
| `REMIT_METHOD_CODE` | VARCHAR2 |  | Remittance method * |
| `REQUEST_ID` | NUMBER |  | Request * |
| `STATUS` | VARCHAR2 |  | Status * |
| `TYPE` | VARCHAR2 |  | Type * |
| `CREATION_DATE` | DATE |  | Creation date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BATCH_SOURCE_ID` | [`RA_BATCH_SOURCES_ALL`](#ra_batch_sources_all) | matches BATCH_SOURCE_ID |
| `CURRENCY_CODE` | [`FND_CURRENCIES`](21-kurulus.md#fnd_currencies) | matches CURRENCY_CODE |
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | matches ORGANIZATION_ID |
| `RECEIPT_CLASS_ID` | [`AR_RECEIPT_CLASSES`](#ar_receipt_classes) | matches RECEIPT_CLASS_ID |
| `RECEIPT_METHOD_ID` | [`AR_RECEIPT_METHODS`](#ar_receipt_methods) | matches RECEIPT_METHOD_ID |

## AR_RECEIPT_METHODS

Receipt methods

**Primary key:** `RECEIPT_METHOD_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `RECEIPT_METHOD_ID` | NUMBER |  | Receipt method |
| `NAME` | VARCHAR2 |  | Name |
| `RECEIPT_CLASS_ID` | NUMBER |  | Receipt class |
| `PAYMENT_CHANNEL_CODE` | VARCHAR2 |  | Payment channel code |
| `PRINTED_NAME` | VARCHAR2 |  | Printed name * |
| `START_DATE` | DATE |  | Start date * |
| `END_DATE` | DATE |  | End date * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `RECEIPT_CLASS_ID` | [`AR_RECEIPT_CLASSES`](#ar_receipt_classes) | matches RECEIPT_CLASS_ID |

## AR_RECEIPT_METHOD_ACCOUNTS_ALL

Bank accounts of receipt methods

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CASH_CCID` | NUMBER |  | Cash account |
| `ON_ACCOUNT_CCID` | NUMBER |  | On-account receipts account |
| `RECEIPT_METHOD_ID` | NUMBER |  | Receipt method |
| `REMIT_BANK_ACCT_USE_ID` | NUMBER |  | Remit bank account use |
| `UNAPPLIED_CCID` | NUMBER |  | Unapplied receipts account |
| `UNIDENTIFIED_CCID` | NUMBER |  | Unidentified receipts account |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CASH_CCID` | [`GL_CODE_COMBINATIONS`](01-genel-muhasebe.md#gl_code_combinations) | matches CODE_COMBINATION_ID |
| `RECEIPT_METHOD_ID` | [`AR_RECEIPT_METHODS`](#ar_receipt_methods) | matches RECEIPT_METHOD_ID |

## AR_RECEIPT_CLASSES

Receipt classes

**Primary key:** `RECEIPT_CLASS_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `RECEIPT_CLASS_ID` | NUMBER |  | Receipt class |
| `NAME` | VARCHAR2 |  | Name |
| `CREATION_METHOD_CODE` | VARCHAR2 |  | Receipt creation method * |
| `REMIT_METHOD_CODE` | VARCHAR2 |  | Remittance method * |
| `CLEAR_FLAG` | VARCHAR2 |  | Does it need clearance? * |

## AR_RECEIVABLES_TRX_ALL

Receivables activities (such as adjustments, write-offs)

> Holds all operating units together: filter on `ORG_ID`.

> Fields seen in queries, without a description: `GL_ACCOUNT_SOURCE`, `TAX_CODE_SOURCE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `NAME` | VARCHAR2 |  | Name |
| `RECEIVABLES_TRX_ID` | NUMBER |  | Receivables transaction |
| `ORG_ID` | NUMBER |  | Operating unit (org_id) |
| `TYPE` | VARCHAR2 |  | Type |
| `STATUS` | VARCHAR2 |  | Status (A active, I inactive) |
| `CODE_COMBINATION_ID` | NUMBER |  | Account combination ID * |
| `DESCRIPTION` | VARCHAR2 |  | Description * |
| `END_DATE_ACTIVE` | DATE |  | End date active * |
| `INACTIVE_DATE` | DATE |  | Inactive date * |
| `START_DATE_ACTIVE` | DATE |  | Start date active * |
| `TAX_RECOVERABLE_FLAG` | VARCHAR2 |  | Tax recoverable flag * |
| `CREATED_BY` | NUMBER |  | Created by |
| `CREATION_DATE` | DATE |  | Creation date |
| `LAST_UPDATED_BY` | NUMBER |  | Last updated by |
| `LAST_UPDATE_DATE` | DATE |  | Last update date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | matches ORGANIZATION_ID |
| `CODE_COMBINATION_ID` | [`GL_CODE_COMBINATIONS`](01-genel-muhasebe.md#gl_code_combinations) | matches CODE_COMBINATION_ID |

## AR_MEMO_LINES_ALL_B

Standard memo lines

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `TAX_PRODUCT_CATEGORY` | VARCHAR2 |  | Tax product category |
| `GL_ID_REV` | NUMBER |  | Revenue account * |
| `MEMO_LINE_ID` | NUMBER |  | Standard memo line * |
| `ORG_ID` | NUMBER |  | Operating unit (org_id) * |
| `LINE_TYPE` | VARCHAR2 |  | Line type * |
| `UNIT_STD_PRICE` | NUMBER |  | Standard unit price * |
| `UOM_CODE` | VARCHAR2 |  | Unit code * |
| `START_DATE` | DATE |  | Start date * |
| `END_DATE` | DATE |  | End date * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `GL_ID_REV` | [`GL_CODE_COMBINATIONS`](01-genel-muhasebe.md#gl_code_combinations) | matches CODE_COMBINATION_ID |
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | matches ORGANIZATION_ID |

## AR_COLLECTORS

Collectors

> Fields seen in queries, without a description: `ALIAS`

**Primary key:** `COLLECTOR_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `COLLECTOR_ID` | NUMBER |  | Collector |
| `NAME` | VARCHAR2 |  | Name |
| `RESOURCE_ID` | NUMBER |  | Resource person (CRM) |
| `EMPLOYEE_ID` | NUMBER |  | Employee |
| `DESCRIPTION` | VARCHAR2 |  | Description * |
| `CREATED_BY` | NUMBER |  | Created by |
| `CREATION_DATE` | DATE |  | Creation date |
| `LAST_UPDATED_BY` | NUMBER |  | Last updated by |
| `LAST_UPDATE_DATE` | DATE |  | Last update date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `EMPLOYEE_ID` | [`PER_ALL_PEOPLE_F`](20-insan-kaynaklari.md#per_all_people_f) | matches PERSON_ID |

## AR_STATEMENT_CYCLES

Statement cycles

**Primary key:** `STATEMENT_CYCLE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `STATEMENT_CYCLE_ID` | NUMBER |  | Statement cycle |
| `NAME` | VARCHAR2 |  | Name |
| `DESCRIPTION` | VARCHAR2 |  | Description * |
| `INTERVAL` | VARCHAR2 |  | Interval * |

## AR_AGING_BUCKETS

Aging bucket sets

**Primary key:** `AGING_BUCKET_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AGING_BUCKET_ID` | NUMBER |  | Aging bucket |
| `AGING_TYPE` | VARCHAR2 |  | Aging type |
| `BUCKET_NAME` | VARCHAR2 |  | Aging bucket name |
| `STATUS` | VARCHAR2 |  | Status (A active, I inactive) |

## AR_AGING_BUCKET_LINES_B

Aging bucket lines

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AGING_BUCKET_ID` | NUMBER |  | Aging bucket |
| `AGING_BUCKET_LINE_ID` | NUMBER |  | Aging bucket line |
| `BUCKET_SEQUENCE_NUM` | NUMBER |  | Bucket sequence |
| `DAYS_START` | NUMBER |  | First day of the bucket |
| `DAYS_TO` | NUMBER |  | Last day of the bucket |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AGING_BUCKET_ID` | [`AR_AGING_BUCKETS`](#ar_aging_buckets) | matches AGING_BUCKET_ID |

## AR_SYSTEM_PARAMETERS_ALL

Receivables system options

> Holds all operating units together: filter on `ORG_ID`.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ORG_ID` | NUMBER |  | Operating unit (org_id) |
| `SET_OF_BOOKS_ID` | NUMBER |  | Set of books (11i) |
| `CODE_COMBINATION_ID_GAIN` | NUMBER |  | Exchange gain account * |
| `LAST_UPDATE_DATE` | DATE |  | Last update date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | matches ORGANIZATION_ID |
| `SET_OF_BOOKS_ID` | [`GL_LEDGERS`](01-genel-muhasebe.md#gl_ledgers) | matches LEDGER_ID |

## AR_CONS_INV_ALL

Consolidated billing invoices

> Holds all operating units together: filter on `ORG_ID`.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CONS_BILLING_NUMBER` | VARCHAR2 |  | Consolidated billing number |
| `CONS_INV_ID` | NUMBER |  | Consolidated invoice * |
| `CUSTOMER_ID` | NUMBER |  | Customer * |
| `SITE_USE_ID` | NUMBER |  | Site use * |
| `CUT_OFF_DATE` | DATE |  | Cut off date * |
| `DUE_DATE` | DATE |  | Due date * |
| `BILLING_DATE` | DATE |  | Billing date * |
| `CURRENCY_CODE` | VARCHAR2 |  | Currency * |
| `BEGINNING_BALANCE` | NUMBER |  | Beginning balance * |
| `ENDING_BALANCE` | NUMBER |  | Ending balance * |
| `STATUS` | VARCHAR2 |  | Status * |
| `ORG_ID` | NUMBER |  | Operating unit (org_id) * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CUSTOMER_ID` | [`HZ_CUST_ACCOUNTS`](06-musteri.md#hz_cust_accounts) | matches CUST_ACCOUNT_ID |
| `SITE_USE_ID` | [`HZ_CUST_SITE_USES_ALL`](06-musteri.md#hz_cust_site_uses_all) | matches SITE_USE_ID |
| `CURRENCY_CODE` | [`FND_CURRENCIES`](21-kurulus.md#fnd_currencies) | matches CURRENCY_CODE |
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | matches ORGANIZATION_ID |

## AR_LOOKUPS

Receivables lookup codes

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOOKUP_CODE` | VARCHAR2 |  | Lookup code |
| `LOOKUP_TYPE` | VARCHAR2 |  | Lookup type |
| `MEANING` | VARCHAR2 |  | Meaning |
| `DESCRIPTION` | VARCHAR2 |  | Description * |
| `ENABLED_FLAG` | VARCHAR2 |  | Enabled flag * |

## RA_SALESREPS_ALL

Salespeople (older view)

> In release 12 the records are in `JTF_RS_SALESREPS`; this name is kept for backward compatibility.

> Holds all operating units together: filter on `ORG_ID`.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `NAME` | VARCHAR2 |  | Name |
| `ORG_ID` | NUMBER |  | Operating unit (org_id) |
| `SALESREP_ID` | NUMBER |  | Salesperson |
| `RESOURCE_ID` | NUMBER |  | Resource person (CRM) |
| `SALESREP_NUMBER` | VARCHAR2 |  | Salesperson number * |
| `STATUS` | VARCHAR2 |  | Status (A active, I inactive) * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | matches ORGANIZATION_ID |
| `SALESREP_ID` | [`JTF_RS_SALESREPS`](11-siparis.md#jtf_rs_salesreps) | matches SALESREP_ID |
