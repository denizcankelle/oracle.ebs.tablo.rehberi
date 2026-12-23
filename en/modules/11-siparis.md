# Order Management (OM)

[← Home](../README.md) · [Türkçe](../../moduller/11-siparis.md) · 21 tables

| Table | Description |
|---|---|
| [`OE_ORDER_HEADERS_ALL`](#oe_order_headers_all) | Sales order headers |
| [`OE_ORDER_LINES_ALL`](#oe_order_lines_all) | Sales order lines |
| [`OE_TRANSACTION_TYPES_ALL`](#oe_transaction_types_all) | Order and line types |
| [`OE_TRANSACTION_TYPES_TL`](#oe_transaction_types_tl) | Order and line type names |
| [`OE_ORDER_HOLDS_ALL`](#oe_order_holds_all) | Holds applied to orders |
| [`OE_HOLD_SOURCES_ALL`](#oe_hold_sources_all) | Hold sources |
| [`OE_HOLD_DEFINITIONS`](#oe_hold_definitions) | Hold definitions |
| [`OE_HOLD_RELEASES`](#oe_hold_releases) | Hold releases |
| [`OE_PRICE_ADJUSTMENTS`](#oe_price_adjustments) | Price adjustments applied to orders |
| [`OE_ORDER_SOURCES`](#oe_order_sources) | Order sources |
| [`OE_HEADERS_IFACE_ALL`](#oe_headers_iface_all) | Order import headers |
| [`OE_LINES_IFACE_ALL`](#oe_lines_iface_all) | Order import lines |
| [`OE_SETS`](#oe_sets) | Ship and arrival sets |
| [`OE_LOOKUPS`](#oe_lookups) | Order lookup codes |
| [`JTF_RS_SALESREPS`](#jtf_rs_salesreps) | Salespeople |
| [`JTF_RS_RESOURCE_EXTNS`](#jtf_rs_resource_extns) | Resources (CRM) |
| [`QP_LIST_HEADERS_B`](#qp_list_headers_b) | Price lists and modifiers |
| [`QP_LIST_HEADERS_TL`](#qp_list_headers_tl) | Price list names |
| [`QP_LIST_LINES`](#qp_list_lines) | Price list lines |
| [`QP_PRICING_ATTRIBUTES`](#qp_pricing_attributes) | Products and conditions of price lines |
| [`QP_QUALIFIERS`](#qp_qualifiers) | Qualifiers of price lists |

## OE_ORDER_HEADERS_ALL

Sales order headers

> Holds all operating units together: filter on `ORG_ID`.

> Fields seen in queries, without a description: `BOOKED_DATE`, `CUSTOMER_PREFERENCE_SET_CODE`, `DELIVER_TO_ORG_ID`, `QUOTE_DATE`

**Primary key:** `HEADER_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `HEADER_ID` | NUMBER |  | Order ID |
| `ORDER_NUMBER` | NUMBER |  | Order number |
| `ORDER_TYPE_ID` | NUMBER |  | Order type |
| `SOLD_TO_ORG_ID` | NUMBER |  | Sold-to customer account |
| `CUST_PO_NUMBER` | VARCHAR2 |  | Customer purchase order number |
| `ORG_ID` | NUMBER |  | Operating unit (org_id) |
| `ORDERED_DATE` | DATE |  | Ordered date |
| `TRANSACTIONAL_CURR_CODE` | VARCHAR2 |  | Transactional currency code |
| `FOB_POINT_CODE` | VARCHAR2 |  | FOB point code |
| `FREIGHT_TERMS_CODE` | VARCHAR2 |  | Freight terms code |
| `INVOICE_TO_ORG_ID` | NUMBER |  | Bill-to site (customer) |
| `SHIP_FROM_ORG_ID` | NUMBER |  | Ship-from organization |
| `SHIP_TO_ORG_ID` | NUMBER |  | Ship-to site (customer) |
| `FLOW_STATUS_CODE` | VARCHAR2 |  | Order status (ENTERED, BOOKED, CLOSED, CANCELLED) |
| `SALESREP_ID` | NUMBER |  | Salesperson |
| `ORIG_SYS_DOCUMENT_REF` | VARCHAR2 |  | Original system document reference |
| `PRICE_LIST_ID` | NUMBER |  | Price list |
| `SOURCE_DOCUMENT_ID` | NUMBER |  | Source document |
| `TRANSACTION_PHASE_CODE` | VARCHAR2 |  | Transaction phase code |
| `ORDER_SOURCE_ID` | NUMBER |  | Order source |
| `QUOTE_NUMBER` | NUMBER |  | Quote number |
| `SOURCE_DOCUMENT_TYPE_ID` | NUMBER |  | Source document type |
| `ORDER_CATEGORY_CODE` | VARCHAR2 |  | Order category |
| `PACKING_INSTRUCTIONS` | VARCHAR2 |  | Packing instructions |
| `PAYMENT_TERM_ID` | NUMBER |  | Payment term |
| `SHIPMENT_PRIORITY_CODE` | VARCHAR2 |  | Shipment priority code |
| `SHIPPING_INSTRUCTIONS` | VARCHAR2 |  | Shipping instructions |
| `SHIPPING_METHOD_CODE` | VARCHAR2 |  | Shipping method |
| `CANCELLED_FLAG` | VARCHAR2 |  | Canceled flag |
| `CONVERSION_RATE` | NUMBER |  | Exchange rate |
| `DEMAND_CLASS_CODE` | VARCHAR2 |  | Demand class |
| `EXPIRATION_DATE` | DATE |  | Expiration date |
| `OPEN_FLAG` | VARCHAR2 |  | Open flag |
| `REQUEST_DATE` | DATE |  | Request date |
| `CREATED_BY` | NUMBER |  | Created by |
| `CREATION_DATE` | DATE |  | Creation date |
| `LAST_UPDATED_BY` | NUMBER |  | Last updated by |
| `LAST_UPDATE_DATE` | DATE |  | Last update date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ORDER_TYPE_ID` | [`OE_TRANSACTION_TYPES_ALL`](#oe_transaction_types_all) | matches TRANSACTION_TYPE_ID |
| `SOLD_TO_ORG_ID` | [`HZ_CUST_ACCOUNTS`](06-musteri.md#hz_cust_accounts) | matches CUST_ACCOUNT_ID |
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | matches ORGANIZATION_ID |
| `TRANSACTIONAL_CURR_CODE` | [`FND_CURRENCIES`](21-kurulus.md#fnd_currencies) | matches CURRENCY_CODE |
| `INVOICE_TO_ORG_ID` | [`HZ_CUST_SITE_USES_ALL`](06-musteri.md#hz_cust_site_uses_all) | matches SITE_USE_ID |
| `SHIP_FROM_ORG_ID` | [`MTL_PARAMETERS`](13-stok-tanim.md#mtl_parameters) | matches ORGANIZATION_ID |
| `SHIP_TO_ORG_ID` | [`HZ_CUST_SITE_USES_ALL`](06-musteri.md#hz_cust_site_uses_all) | matches SITE_USE_ID |
| `SALESREP_ID` | [`JTF_RS_SALESREPS`](#jtf_rs_salesreps) | matches SALESREP_ID |
| `PRICE_LIST_ID` | [`QP_LIST_HEADERS_B`](#qp_list_headers_b) | matches LIST_HEADER_ID |
| `ORDER_SOURCE_ID` | [`OE_ORDER_SOURCES`](#oe_order_sources) | matches ORDER_SOURCE_ID |

## OE_ORDER_LINES_ALL

Sales order lines

> Holds all operating units together: filter on `ORG_ID`.

> Fields seen in queries, without a description: `BLANKET_LINE_NUMBER`, `BLANKET_NUMBER`, `CALCULATE_PRICE_FLAG`, `EXTENDED_PRICE`, `INTMED_SHIP_TO_ORG_ID`, `ITEM_IDENTIFIER_TYPE`, `LINE_CHARGES`, `ORDERED_ITEM_ID`, `OVERRIDE_ATP_DATE_CODE`, `RETURN_REASON_CODE`, `SHIPPABLE_FLAG`

**Primary key:** `LINE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LINE_ID` | NUMBER |  | Order line ID |
| `HEADER_ID` | NUMBER |  | Order ID |
| `LINE_NUMBER` | NUMBER |  | Line no. |
| `SHIPMENT_NUMBER` | NUMBER |  | Shipment number |
| `OPTION_NUMBER` | NUMBER |  | Option number |
| `UNIT_SELLING_PRICE` | NUMBER |  | Unit selling price |
| `COMPONENT_NUMBER` | NUMBER |  | Component number |
| `SERVICE_NUMBER` | NUMBER |  | Service number |
| `ORDERED_QUANTITY` | NUMBER |  | Ordered quantity |
| `SHIP_FROM_ORG_ID` | NUMBER |  | Ship-from organization |
| `INVENTORY_ITEM_ID` | NUMBER |  | Inventory item ID |
| `FLOW_STATUS_CODE` | VARCHAR2 |  | Status of the order line (ENTERED, BOOKED, AWAITING_SHIPPING, SHIPPED, CLOSED, CANCELLED) |
| `ORDER_QUANTITY_UOM` | VARCHAR2 |  | Order quantity unit |
| `ORG_ID` | NUMBER |  | Operating unit (org_id) |
| `SCHEDULE_SHIP_DATE` | DATE |  | Schedule ship date |
| `LINE_CATEGORY_CODE` | VARCHAR2 |  | Line category (ORDER, RETURN) |
| `PROMISE_DATE` | DATE |  | Promised date |
| `SHIPPED_QUANTITY` | NUMBER |  | Shipped quantity |
| `ORDERED_ITEM` | VARCHAR2 |  | Ordered item |
| `SOLD_TO_ORG_ID` | NUMBER |  | Sold-to customer account |
| `SOURCE_DOCUMENT_LINE_ID` | NUMBER |  | Source document line |
| `ORDER_SOURCE_ID` | NUMBER |  | Order source |
| `REQUEST_DATE` | DATE |  | Request date |
| `SHIP_TO_ORG_ID` | NUMBER |  | Ship-to site (customer) |
| `ACTUAL_SHIPMENT_DATE` | DATE |  | Actual shipment date |
| `CANCELLED_FLAG` | VARCHAR2 |  | Canceled flag |
| `LINE_TYPE_ID` | NUMBER |  | Line type |
| `UNIT_LIST_PRICE` | NUMBER |  | Unit list price |
| `CUST_PO_NUMBER` | VARCHAR2 |  | Customer purchase order number |
| `ITEM_TYPE_CODE` | VARCHAR2 |  | Line type (standard, kit) |
| `OPEN_FLAG` | VARCHAR2 |  | Open flag |
| `SALESREP_ID` | NUMBER |  | Salesperson |
| `SCHEDULE_ARRIVAL_DATE` | DATE |  | Schedule arrival date |
| `SHIP_SET_ID` | NUMBER |  | Ship set |
| `TAX_VALUE` | NUMBER |  | Taxable value |
| `CANCELLED_QUANTITY` | NUMBER |  | Canceled quantity |
| `FREIGHT_TERMS_CODE` | VARCHAR2 |  | Freight terms code |
| `ORIG_SYS_LINE_REF` | VARCHAR2 |  | Original system line reference |
| `PROJECT_ID` | NUMBER |  | Project |
| `SHIPPING_METHOD_CODE` | VARCHAR2 |  | Shipping method |
| `SPLIT_FROM_LINE_ID` | NUMBER |  | Split from line |
| `TASK_ID` | NUMBER |  | Task |
| `TAX_CODE` | VARCHAR2 |  | Tax code |
| `FOB_POINT_CODE` | VARCHAR2 |  | FOB point code |
| `INVOICE_TO_ORG_ID` | NUMBER |  | Bill-to site (customer) |
| `ORIG_SYS_DOCUMENT_REF` | VARCHAR2 |  | Original system document reference |
| `PAYMENT_TERM_ID` | NUMBER |  | Payment term |
| `SOURCE_DOCUMENT_ID` | NUMBER |  | Source document |
| `CREATED_BY` | NUMBER |  | Created by |
| `CREATION_DATE` | DATE |  | Creation date |
| `LAST_UPDATED_BY` | NUMBER |  | Last updated by |
| `LAST_UPDATE_DATE` | DATE |  | Last update date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `HEADER_ID` | [`OE_ORDER_HEADERS_ALL`](#oe_order_headers_all) | matches HEADER_ID |
| `SHIP_FROM_ORG_ID` | [`MTL_PARAMETERS`](13-stok-tanim.md#mtl_parameters) | matches ORGANIZATION_ID |
| `INVENTORY_ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | matches INVENTORY_ITEM_ID |
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | matches ORGANIZATION_ID |
| `SOLD_TO_ORG_ID` | [`HZ_CUST_ACCOUNTS`](06-musteri.md#hz_cust_accounts) | matches CUST_ACCOUNT_ID |
| `ORDER_SOURCE_ID` | [`OE_ORDER_SOURCES`](#oe_order_sources) | matches ORDER_SOURCE_ID |
| `SHIP_TO_ORG_ID` | [`HZ_CUST_SITE_USES_ALL`](06-musteri.md#hz_cust_site_uses_all) | matches SITE_USE_ID |
| `LINE_TYPE_ID` | [`OE_TRANSACTION_TYPES_ALL`](#oe_transaction_types_all) | matches TRANSACTION_TYPE_ID |
| `SALESREP_ID` | [`JTF_RS_SALESREPS`](#jtf_rs_salesreps) | matches SALESREP_ID |
| `PROJECT_ID` | [`PA_PROJECTS_ALL`](19-proje.md#pa_projects_all) | matches PROJECT_ID |
| `TASK_ID` | [`PA_TASKS`](19-proje.md#pa_tasks) | matches TASK_ID |
| `INVOICE_TO_ORG_ID` | [`HZ_CUST_SITE_USES_ALL`](06-musteri.md#hz_cust_site_uses_all) | matches SITE_USE_ID |

## OE_TRANSACTION_TYPES_ALL

Order and line types

> Holds all operating units together: filter on `ORG_ID`.

> Fields seen in queries, without a description: `DEFAULT_INBOUND_LINE_TYPE_ID`, `DEFAULT_OUTBOUND_LINE_TYPE_ID`, `ENTRY_CREDIT_CHECK_RULE_ID`, `SHIPPING_CREDIT_CHECK_RULE_ID`

**Primary key:** `TRANSACTION_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `TRANSACTION_TYPE_ID` | NUMBER |  | Transaction type |
| `CUST_TRX_TYPE_ID` | NUMBER |  | Transaction type (receivables) |
| `END_DATE_ACTIVE` | DATE |  | End date active |
| `START_DATE_ACTIVE` | DATE |  | Start date active |
| `ORG_ID` | NUMBER |  | Operating unit (org_id) |
| `TRANSACTION_TYPE_CODE` | VARCHAR2 |  | Transaction type |
| `ORDER_CATEGORY_CODE` | VARCHAR2 |  | Order category |
| `WAREHOUSE_ID` | NUMBER |  | Warehouse (organization) |
| `COST_OF_GOODS_SOLD_ACCOUNT` | NUMBER |  | Cost of goods sold account |
| `CURRENCY_CODE` | VARCHAR2 |  | Currency |
| `ACCOUNTING_RULE_ID` | NUMBER |  | Accounting rule |
| `DEMAND_CLASS_CODE` | VARCHAR2 |  | Demand class |
| `FOB_POINT_CODE` | VARCHAR2 |  | FOB point code |
| `FREIGHT_TERMS_CODE` | VARCHAR2 |  | Freight terms code |
| `INVOICING_RULE_ID` | NUMBER |  | Invoicing rule |
| `PRICE_LIST_ID` | NUMBER |  | Price list |
| `SHIPMENT_PRIORITY_CODE` | VARCHAR2 |  | Shipment priority code |
| `CREATION_DATE` | DATE |  | Creation date |
| `LAST_UPDATE_DATE` | DATE |  | Last update date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CUST_TRX_TYPE_ID` | [`RA_CUST_TRX_TYPES_ALL`](05-alacaklar.md#ra_cust_trx_types_all) | matches CUST_TRX_TYPE_ID |
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | matches ORGANIZATION_ID |
| `WAREHOUSE_ID` | [`MTL_PARAMETERS`](13-stok-tanim.md#mtl_parameters) | matches ORGANIZATION_ID |
| `COST_OF_GOODS_SOLD_ACCOUNT` | [`GL_CODE_COMBINATIONS`](01-genel-muhasebe.md#gl_code_combinations) | matches CODE_COMBINATION_ID |
| `CURRENCY_CODE` | [`FND_CURRENCIES`](21-kurulus.md#fnd_currencies) | matches CURRENCY_CODE |
| `PRICE_LIST_ID` | [`QP_LIST_HEADERS_B`](#qp_list_headers_b) | matches LIST_HEADER_ID |

## OE_TRANSACTION_TYPES_TL

Order and line type names

> There is one row per language: filter on `LANGUAGE = USERENV('LANG')`.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `NAME` | VARCHAR2 |  | Name |
| `TRANSACTION_TYPE_ID` | NUMBER |  | Transaction type |
| `LANGUAGE` | VARCHAR2 |  | Language |
| `DESCRIPTION` | VARCHAR2 |  | Description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `TRANSACTION_TYPE_ID` | [`OE_TRANSACTION_TYPES_ALL`](#oe_transaction_types_all) | matches TRANSACTION_TYPE_ID |

## OE_ORDER_HOLDS_ALL

Holds applied to orders

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LINE_ID` | NUMBER |  | Line |
| `RELEASED_FLAG` | VARCHAR2 |  | Released flag |
| `HEADER_ID` | NUMBER |  | Header |
| `HOLD_SOURCE_ID` | NUMBER |  | Hold source |
| `HOLD_RELEASE_ID` | NUMBER |  | Hold release |
| `CREATED_BY` | NUMBER |  | Created by |
| `CREATION_DATE` | DATE |  | Creation date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `LINE_ID` | [`OE_ORDER_LINES_ALL`](#oe_order_lines_all) | matches LINE_ID |
| `HEADER_ID` | [`OE_ORDER_HEADERS_ALL`](#oe_order_headers_all) | matches HEADER_ID |
| `HOLD_SOURCE_ID` | [`OE_HOLD_SOURCES_ALL`](#oe_hold_sources_all) | matches HOLD_SOURCE_ID |
| `HOLD_RELEASE_ID` | [`OE_HOLD_RELEASES`](#oe_hold_releases) | matches HOLD_RELEASE_ID |

## OE_HOLD_SOURCES_ALL

Hold sources

> Holds all operating units together: filter on `ORG_ID`.

**Primary key:** `HOLD_SOURCE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `HOLD_SOURCE_ID` | NUMBER |  | Hold source |
| `HOLD_ID` | NUMBER |  | Hold |
| `HOLD_COMMENT` | VARCHAR2 |  | Hold comment |
| `HOLD_ENTITY_CODE` | VARCHAR2 |  | What the hold is on (C customer, O order, I item) |
| `HOLD_UNTIL_DATE` | DATE |  | Hold until date |
| `HOLD_ENTITY_ID` | NUMBER |  | Record the hold applies to * |
| `HOLD_RELEASE_ID` | NUMBER |  | Hold release * |
| `RELEASED_FLAG` | VARCHAR2 |  | Released flag * |
| `ORG_ID` | NUMBER |  | Operating unit (org_id) * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `HOLD_ID` | [`OE_HOLD_DEFINITIONS`](#oe_hold_definitions) | matches HOLD_ID |
| `HOLD_RELEASE_ID` | [`OE_HOLD_RELEASES`](#oe_hold_releases) | matches HOLD_RELEASE_ID |
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | matches ORGANIZATION_ID |

## OE_HOLD_DEFINITIONS

Hold definitions

**Primary key:** `HOLD_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `HOLD_ID` | NUMBER |  | Hold |
| `NAME` | VARCHAR2 |  | Name |
| `TYPE_CODE` | VARCHAR2 |  | Type |
| `DESCRIPTION` | VARCHAR2 |  | Description |
| `PROGRESS_WF_ON_RELEASE_FLAG` | VARCHAR2 |  | Progress the workflow on release? |

## OE_HOLD_RELEASES

Hold releases

**Primary key:** `HOLD_RELEASE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `HOLD_RELEASE_ID` | NUMBER |  | Hold release * |
| `RELEASE_COMMENT` | VARCHAR2 |  | Release comment |
| `RELEASE_REASON_CODE` | VARCHAR2 |  | Release reason |
| `HOLD_SOURCE_ID` | NUMBER |  | Hold source * |
| `CREATED_BY` | NUMBER |  | Created by |
| `CREATION_DATE` | DATE |  | Creation date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `HOLD_SOURCE_ID` | [`OE_HOLD_SOURCES_ALL`](#oe_hold_sources_all) | matches HOLD_SOURCE_ID |

## OE_PRICE_ADJUSTMENTS

Price adjustments applied to orders

> Fields seen in queries, without a description: `PRICE_ADJUSTMENT_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LINE_ID` | NUMBER |  | Line |
| `APPLIED_FLAG` | VARCHAR2 |  | Is it applied? |
| `ARITHMETIC_OPERATOR` | VARCHAR2 |  | Operator (percent, amount) |
| `LIST_LINE_TYPE_CODE` | VARCHAR2 |  | List line type |
| `OPERAND` | NUMBER |  | Price or discount value |
| `ADJUSTED_AMOUNT` | NUMBER |  | Adjusted amount |
| `CREDIT_OR_CHARGE_FLAG` | VARCHAR2 |  | Credit or charge? |
| `HEADER_ID` | NUMBER |  | Header |
| `LIST_HEADER_ID` | NUMBER |  | List header |
| `LIST_LINE_NO` | VARCHAR2 |  | List line no |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `LINE_ID` | [`OE_ORDER_LINES_ALL`](#oe_order_lines_all) | matches LINE_ID |
| `HEADER_ID` | [`OE_ORDER_HEADERS_ALL`](#oe_order_headers_all) | matches HEADER_ID |
| `LIST_HEADER_ID` | [`QP_LIST_HEADERS_B`](#qp_list_headers_b) | matches LIST_HEADER_ID |

## OE_ORDER_SOURCES

Order sources

**Primary key:** `ORDER_SOURCE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ORDER_SOURCE_ID` | NUMBER |  | Order source |
| `NAME` | VARCHAR2 |  | Name |
| `DESCRIPTION` | VARCHAR2 |  | Description * |
| `ENABLED_FLAG` | VARCHAR2 |  | Enabled flag * |

## OE_HEADERS_IFACE_ALL

Order import headers

> Holds all operating units together: filter on `ORG_ID`.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ORDER_SOURCE_ID` | NUMBER |  | Order source * |
| `ORIG_SYS_DOCUMENT_REF` | VARCHAR2 |  | Original system document reference * |
| `ORG_ID` | NUMBER |  | Operating unit (org_id) * |
| `ORDER_TYPE_ID` | NUMBER |  | Order type * |
| `ORDERED_DATE` | DATE |  | Ordered date * |
| `SOLD_TO_ORG_ID` | NUMBER |  | Sold-to customer account * |
| `SHIP_TO_ORG_ID` | NUMBER |  | Ship-to site (customer) * |
| `INVOICE_TO_ORG_ID` | NUMBER |  | Bill-to site (customer) * |
| `CUSTOMER_PO_NUMBER` | VARCHAR2 |  | Customer purchase order number (import) * |
| `PRICE_LIST_ID` | NUMBER |  | Price list * |
| `TRANSACTIONAL_CURR_CODE` | VARCHAR2 |  | Transactional currency code * |
| `BOOKED_FLAG` | VARCHAR2 |  | Is it booked? * |
| `OPERATION_CODE` | VARCHAR2 |  | Operation code * |
| `ERROR_FLAG` | VARCHAR2 |  | Is it in error? * |
| `REQUEST_ID` | NUMBER |  | Request * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ORDER_SOURCE_ID` | [`OE_ORDER_SOURCES`](#oe_order_sources) | matches ORDER_SOURCE_ID |
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | matches ORGANIZATION_ID |
| `ORDER_TYPE_ID` | [`OE_TRANSACTION_TYPES_ALL`](#oe_transaction_types_all) | matches TRANSACTION_TYPE_ID |
| `SOLD_TO_ORG_ID` | [`HZ_CUST_ACCOUNTS`](06-musteri.md#hz_cust_accounts) | matches CUST_ACCOUNT_ID |
| `SHIP_TO_ORG_ID` | [`HZ_CUST_SITE_USES_ALL`](06-musteri.md#hz_cust_site_uses_all) | matches SITE_USE_ID |
| `INVOICE_TO_ORG_ID` | [`HZ_CUST_SITE_USES_ALL`](06-musteri.md#hz_cust_site_uses_all) | matches SITE_USE_ID |
| `PRICE_LIST_ID` | [`QP_LIST_HEADERS_B`](#qp_list_headers_b) | matches LIST_HEADER_ID |
| `TRANSACTIONAL_CURR_CODE` | [`FND_CURRENCIES`](21-kurulus.md#fnd_currencies) | matches CURRENCY_CODE |

## OE_LINES_IFACE_ALL

Order import lines

> Holds all operating units together: filter on `ORG_ID`.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ORDER_SOURCE_ID` | NUMBER |  | Order source * |
| `ORIG_SYS_DOCUMENT_REF` | VARCHAR2 |  | Original system document reference * |
| `ORIG_SYS_LINE_REF` | VARCHAR2 |  | Original system line reference * |
| `INVENTORY_ITEM_ID` | NUMBER |  | Inventory item ID * |
| `ORDERED_QUANTITY` | NUMBER |  | Ordered quantity * |
| `ORDER_QUANTITY_UOM` | VARCHAR2 |  | Order quantity unit * |
| `UNIT_LIST_PRICE` | NUMBER |  | Unit list price * |
| `UNIT_SELLING_PRICE` | NUMBER |  | Unit selling price * |
| `LINE_TYPE_ID` | NUMBER |  | Line type * |
| `SCHEDULE_SHIP_DATE` | DATE |  | Schedule ship date * |
| `REQUEST_DATE` | DATE |  | Request date * |
| `SHIP_FROM_ORG_ID` | NUMBER |  | Ship-from organization * |
| `OPERATION_CODE` | VARCHAR2 |  | Operation code * |
| `ERROR_FLAG` | VARCHAR2 |  | Is it in error? * |
| `ORG_ID` | NUMBER |  | Operating unit (org_id) * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ORDER_SOURCE_ID` | [`OE_ORDER_SOURCES`](#oe_order_sources) | matches ORDER_SOURCE_ID |
| `INVENTORY_ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | matches INVENTORY_ITEM_ID |
| `LINE_TYPE_ID` | [`OE_TRANSACTION_TYPES_ALL`](#oe_transaction_types_all) | matches TRANSACTION_TYPE_ID |
| `SHIP_FROM_ORG_ID` | [`MTL_PARAMETERS`](13-stok-tanim.md#mtl_parameters) | matches ORGANIZATION_ID |
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | matches ORGANIZATION_ID |

## OE_SETS

Ship and arrival sets

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `SET_ID` | NUMBER |  | Set |
| `SET_NAME` | VARCHAR2 |  | Set name |
| `SET_TYPE` | VARCHAR2 |  | Set type * |
| `SET_STATUS` | VARCHAR2 |  | Set status * |
| `HEADER_ID` | NUMBER |  | Header * |
| `SCHEDULE_SHIP_DATE` | DATE |  | Schedule ship date * |
| `SHIP_FROM_ORG_ID` | NUMBER |  | Ship-from organization * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `SHIP_FROM_ORG_ID` | [`MTL_PARAMETERS`](13-stok-tanim.md#mtl_parameters) | matches ORGANIZATION_ID |

## OE_LOOKUPS

Order lookup codes

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOOKUP_CODE` | VARCHAR2 |  | Lookup code * |
| `LOOKUP_TYPE` | VARCHAR2 |  | Lookup type * |
| `MEANING` | VARCHAR2 |  | Meaning * |
| `DESCRIPTION` | VARCHAR2 |  | Description * |
| `ENABLED_FLAG` | VARCHAR2 |  | Enabled flag * |

## JTF_RS_SALESREPS

Salespeople

**Primary key:** `SALESREP_ID, ORG_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `SALESREP_ID` | NUMBER |  | Salesperson |
| `ORG_ID` | NUMBER |  | Operating unit (org_id) |
| `RESOURCE_ID` | NUMBER |  | Resource person (CRM) |
| `NAME` | VARCHAR2 |  | Name |
| `SALESREP_NUMBER` | VARCHAR2 |  | Salesperson number |
| `END_DATE_ACTIVE` | DATE |  | End date active |
| `GL_ID_REC` | NUMBER |  | Receivable account |
| `GL_ID_REV` | NUMBER |  | Revenue account |
| `START_DATE_ACTIVE` | DATE |  | Start date active |
| `STATUS` | VARCHAR2 |  | Status (A active, I inactive) |
| `SET_OF_BOOKS_ID` | NUMBER |  | Set of books (11i) * |
| `CREATED_BY` | NUMBER |  | Created by |
| `CREATION_DATE` | DATE |  | Creation date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | matches ORGANIZATION_ID |
| `RESOURCE_ID` | [`JTF_RS_RESOURCE_EXTNS`](#jtf_rs_resource_extns) | matches RESOURCE_ID |
| `GL_ID_REC` | [`GL_CODE_COMBINATIONS`](01-genel-muhasebe.md#gl_code_combinations) | matches CODE_COMBINATION_ID |
| `GL_ID_REV` | [`GL_CODE_COMBINATIONS`](01-genel-muhasebe.md#gl_code_combinations) | matches CODE_COMBINATION_ID |
| `SET_OF_BOOKS_ID` | [`GL_LEDGERS`](01-genel-muhasebe.md#gl_ledgers) | matches LEDGER_ID |

## JTF_RS_RESOURCE_EXTNS

Resources (CRM)

**Primary key:** `RESOURCE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `RESOURCE_ID` | NUMBER |  | Resource person (CRM) * |
| `SOURCE_NAME` | VARCHAR2 |  | Name of the resource * |
| `CATEGORY` | VARCHAR2 |  | Kind of resource (such as EMPLOYEE, PARTNER) * |
| `RESOURCE_NUMBER` | VARCHAR2 |  | Resource number * |
| `SOURCE_ID` | NUMBER |  | Source * |
| `SOURCE_EMAIL` | VARCHAR2 |  | Email of the resource * |
| `USER_ID` | NUMBER |  | User * |
| `USER_NAME` | VARCHAR2 |  | User name * |
| `START_DATE_ACTIVE` | DATE |  | Start date active * |
| `END_DATE_ACTIVE` | DATE |  | End date active * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `USER_ID` | [`FND_USER`](22-sistem.md#fnd_user) | matches USER_ID |

## QP_LIST_HEADERS_B

Price lists and modifiers

**Primary key:** `LIST_HEADER_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LIST_HEADER_ID` | NUMBER |  | List header |
| `LIST_TYPE_CODE` | VARCHAR2 |  | List type (PRL price list, DLT discount, PRO promotion) * |
| `CURRENCY_CODE` | VARCHAR2 |  | Currency * |
| `START_DATE_ACTIVE` | DATE |  | Start date active * |
| `END_DATE_ACTIVE` | DATE |  | End date active * |
| `ACTIVE_FLAG` | VARCHAR2 |  | Active flag * |
| `AUTOMATIC_FLAG` | VARCHAR2 |  | Applied automatically? * |
| `ORIG_ORG_ID` | NUMBER |  | Operating unit that created the record * |
| `ROUNDING_FACTOR` | NUMBER |  | Rounding factor * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CURRENCY_CODE` | [`FND_CURRENCIES`](21-kurulus.md#fnd_currencies) | matches CURRENCY_CODE |

## QP_LIST_HEADERS_TL

Price list names

> There is one row per language: filter on `LANGUAGE = USERENV('LANG')`.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LIST_HEADER_ID` | NUMBER |  | List header |
| `NAME` | VARCHAR2 |  | Name |
| `LANGUAGE` | VARCHAR2 |  | Language |
| `DESCRIPTION` | VARCHAR2 |  | Description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `LIST_HEADER_ID` | [`QP_LIST_HEADERS_B`](#qp_list_headers_b) | matches LIST_HEADER_ID |

## QP_LIST_LINES

Price list lines

**Primary key:** `LIST_LINE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LIST_LINE_ID` | NUMBER |  | List line |
| `LIST_LINE_TYPE_CODE` | VARCHAR2 |  | List line type |
| `OPERAND` | NUMBER |  | Price or discount value |
| `LIST_HEADER_ID` | NUMBER |  | List header |
| `LIST_LINE_NO` | VARCHAR2 |  | List line no |
| `START_DATE_ACTIVE` | DATE |  | Start date active * |
| `END_DATE_ACTIVE` | DATE |  | End date active * |
| `ARITHMETIC_OPERATOR` | VARCHAR2 |  | Operator (percent, amount) * |
| `LIST_PRICE` | NUMBER |  | List price * |
| `MODIFIER_LEVEL_CODE` | VARCHAR2 |  | Level (order, line) * |
| `AUTOMATIC_FLAG` | VARCHAR2 |  | Applied automatically? * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `LIST_HEADER_ID` | [`QP_LIST_HEADERS_B`](#qp_list_headers_b) | matches LIST_HEADER_ID |

## QP_PRICING_ATTRIBUTES

Products and conditions of price lines

> Fields seen in queries, without a description: `ORIG_SYS_PRICING_ATTR_REF`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `COMPARISON_OPERATOR_CODE` | VARCHAR2 |  | Comparison operator code |
| `PRICING_ATTRIBUTE` | VARCHAR2 |  | Pricing attribute |
| `PRICING_ATTRIBUTE_CONTEXT` | VARCHAR2 |  | Pricing attribute context |
| `PRICING_ATTR_VALUE_FROM` | VARCHAR2 |  | Pricing attribute value from |
| `PRICING_ATTR_VALUE_TO` | VARCHAR2 |  | Pricing attribute value to |
| `PRICING_ATTRIBUTE_ID` | NUMBER |  | Pricing attribute record |
| `PRODUCT_ATTRIBUTE` | VARCHAR2 |  | Product attribute (item, category) |
| `PRODUCT_ATTRIBUTE_CONTEXT` | VARCHAR2 |  | Product attribute context |
| `PRODUCT_ATTR_VALUE` | VARCHAR2 |  | Product value (such as the item ID) |

## QP_QUALIFIERS

Qualifiers of price lists

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `QUALIFIER_ID` | NUMBER |  | Qualifier record * |
| `LIST_HEADER_ID` | NUMBER |  | List header * |
| `LIST_LINE_ID` | NUMBER |  | List line * |
| `QUALIFIER_CONTEXT` | VARCHAR2 |  | Qualifier context * |
| `QUALIFIER_ATTRIBUTE` | VARCHAR2 |  | Qualifier attribute * |
| `QUALIFIER_ATTR_VALUE` | VARCHAR2 |  | Qualifier value * |
| `COMPARISON_OPERATOR_CODE` | VARCHAR2 |  | Comparison operator code * |
| `QUALIFIER_GROUPING_NO` | NUMBER |  | Qualifier group * |
| `EXCLUDER_FLAG` | VARCHAR2 |  | Is it an excluder? * |
| `START_DATE_ACTIVE` | DATE |  | Start date active * |
| `END_DATE_ACTIVE` | DATE |  | End date active * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `LIST_HEADER_ID` | [`QP_LIST_HEADERS_B`](#qp_list_headers_b) | matches LIST_HEADER_ID |
| `LIST_LINE_ID` | [`QP_LIST_LINES`](#qp_list_lines) | matches LIST_LINE_ID |
