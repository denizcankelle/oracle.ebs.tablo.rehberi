# Purchasing (PO)

[← Home](../README.md) · [Türkçe](../../moduller/10-satinalma.md) · 30 tables

| Table | Description |
|---|---|
| [`PO_REQUISITION_HEADERS_ALL`](#po_requisition_headers_all) | Requisition headers |
| [`PO_REQUISITION_LINES_ALL`](#po_requisition_lines_all) | Requisition lines |
| [`PO_REQ_DISTRIBUTIONS_ALL`](#po_req_distributions_all) | Requisition distributions |
| [`PO_HEADERS_ALL`](#po_headers_all) | Purchase order and agreement headers |
| [`PO_LINES_ALL`](#po_lines_all) | Purchase order lines |
| [`PO_LINE_LOCATIONS_ALL`](#po_line_locations_all) | Shipment schedules of order lines |
| [`PO_DISTRIBUTIONS_ALL`](#po_distributions_all) | Purchase order distributions |
| [`PO_RELEASES_ALL`](#po_releases_all) | Releases against blanket orders |
| [`PO_HEADERS_ARCHIVE_ALL`](#po_headers_archive_all) | Archived versions of purchase orders |
| [`PO_ACTION_HISTORY`](#po_action_history) | Document approval history |
| [`PO_AGENTS`](#po_agents) | Buyers |
| [`PO_LINE_TYPES_TL`](#po_line_types_tl) | Line types |
| [`PO_DOCUMENT_TYPES_ALL_TL`](#po_document_types_all_tl) | Purchasing document types |
| [`PO_APPROVED_SUPPLIER_LIST`](#po_approved_supplier_list) | Approved supplier list |
| [`PO_ASL_ATTRIBUTES`](#po_asl_attributes) | Approved supplier attributes |
| [`PO_CONTROL_GROUPS_ALL`](#po_control_groups_all) | Approval groups |
| [`PO_CONTROL_RULES`](#po_control_rules) | Approval rules |
| [`PO_POSITION_CONTROLS_ALL`](#po_position_controls_all) | Approval authority of positions |
| [`PO_HEADERS_INTERFACE`](#po_headers_interface) | Purchase order import headers |
| [`PO_LINES_INTERFACE`](#po_lines_interface) | Purchase order import lines |
| [`PO_REQUISITIONS_INTERFACE_ALL`](#po_requisitions_interface_all) | Requisition import lines |
| [`PO_INTERFACE_ERRORS`](#po_interface_errors) | Purchasing import errors |
| [`PO_SYSTEM_PARAMETERS_ALL`](#po_system_parameters_all) | Purchasing options |
| [`PO_LOOKUP_CODES`](#po_lookup_codes) | Purchasing lookup codes |
| [`RCV_SHIPMENT_HEADERS`](#rcv_shipment_headers) | Receipt headers |
| [`RCV_SHIPMENT_LINES`](#rcv_shipment_lines) | Receipt lines |
| [`RCV_TRANSACTIONS`](#rcv_transactions) | Receiving transactions (receive, return, deliver) |
| [`RCV_TRANSACTIONS_INTERFACE`](#rcv_transactions_interface) | Receiving import lines |
| [`RCV_RECEIVING_SUB_LEDGER`](#rcv_receiving_sub_ledger) | Receiving accounting entries |
| [`MTL_SUPPLY`](#mtl_supply) | Expected supply (requisitions, orders, in transit) |

## PO_REQUISITION_HEADERS_ALL

Requisition headers

> Holds all operating units together: filter on `ORG_ID`.

> Fields seen in queries, without a description: `CHANGE_PENDING_FLAG`, `CONTRACTOR_REQUISITION_FLAG`, `EMERGENCY_PO_NUM`

**Primary key:** `REQUISITION_HEADER_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `REQUISITION_HEADER_ID` | NUMBER |  | Requisition header |
| `AUTHORIZATION_STATUS` | VARCHAR2 |  | Approval status of the requisition (INCOMPLETE, IN PROCESS, APPROVED, REJECTED, CANCELLED) |
| `ORG_ID` | NUMBER |  | Operating unit (org_id) |
| `PREPARER_ID` | NUMBER |  | Preparer |
| `DESCRIPTION` | VARCHAR2 |  | Description |
| `TYPE_LOOKUP_CODE` | VARCHAR2 |  | Requisition type (PURCHASE, INTERNAL) |
| `APPROVED_DATE` | DATE |  | Approved date |
| `ATTRIBUTE_CATEGORY` | VARCHAR2 |  | Attribute category |
| `CLOSED_CODE` | VARCHAR2 |  | Closure status |
| `INTERFACE_SOURCE_CODE` | VARCHAR2 |  | Interface source code |
| `NOTE_TO_AUTHORIZER` | VARCHAR2 |  | Note to authorizer |
| `WF_ITEM_KEY` | VARCHAR2 |  | Key of the workflow item |
| `WF_ITEM_TYPE` | VARCHAR2 |  | Type of the workflow item |
| `CANCEL_FLAG` | VARCHAR2 |  | Cancel flag |
| `REQUEST_ID` | NUMBER |  | Request * |
| `SEGMENT1` | VARCHAR2 |  | Requisition number |
| `CREATED_BY` | NUMBER |  | Created by |
| `CREATION_DATE` | DATE |  | Creation date |
| `LAST_UPDATED_BY` | NUMBER |  | Last updated by |
| `LAST_UPDATE_DATE` | DATE |  | Last update date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | matches ORGANIZATION_ID |
| `PREPARER_ID` | [`PER_ALL_PEOPLE_F`](20-insan-kaynaklari.md#per_all_people_f) | matches PERSON_ID |

## PO_REQUISITION_LINES_ALL

Requisition lines

> Holds all operating units together: filter on `ORG_ID`.

> Fields seen in queries, without a description: `BLANKET_PO_HEADER_ID`, `BLANKET_PO_LINE_NUM`, `CURRENCY_UNIT_PRICE`, `MODIFIED_BY_AGENT_FLAG`, `NONCAT_TEMPLATE_ID`, `PURCHASE_BASIS`

**Primary key:** `REQUISITION_LINE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `REQUISITION_LINE_ID` | NUMBER |  | Requisition line |
| `REQUISITION_HEADER_ID` | NUMBER |  | Requisition header |
| `LINE_NUM` | NUMBER |  | Line number |
| `UNIT_PRICE` | NUMBER |  | Unit price |
| `QUANTITY` | NUMBER |  | Quantity |
| `ITEM_DESCRIPTION` | VARCHAR2 |  | Item description |
| `DELIVER_TO_LOCATION_ID` | NUMBER |  | Deliver to location |
| `DESTINATION_ORGANIZATION_ID` | NUMBER |  | Destination organization |
| `ITEM_ID` | NUMBER |  | Item (ID) |
| `LINE_LOCATION_ID` | NUMBER |  | Shipment schedule line |
| `NEED_BY_DATE` | DATE |  | Need-by date |
| `UNIT_MEAS_LOOKUP_CODE` | VARCHAR2 |  | Unit of measure (order) |
| `CATEGORY_ID` | NUMBER |  | Category |
| `SOURCE_TYPE_CODE` | VARCHAR2 |  | Source (VENDOR supplier, INVENTORY own warehouse) |
| `ORG_ID` | NUMBER |  | Operating unit (org_id) |
| `SUGGESTED_VENDOR_NAME` | VARCHAR2 |  | Suggested vendor name |
| `TO_PERSON_ID` | NUMBER |  | To person |
| `DESTINATION_TYPE_CODE` | VARCHAR2 |  | Destination type (inventory, expense, shop floor) |
| `SUGGESTED_VENDOR_LOCATION` | VARCHAR2 |  | Suggested vendor location |
| `SUGGESTED_VENDOR_PRODUCT_CODE` | VARCHAR2 |  | Suggested vendor product code |
| `VENDOR_ID` | NUMBER |  | Vendor |
| `CATALOG_TYPE` | VARCHAR2 |  | Catalog type |
| `CURRENCY_CODE` | VARCHAR2 |  | Currency |
| `SOURCE_ORGANIZATION_ID` | NUMBER |  | Source organization |
| `SUGGESTED_BUYER_ID` | NUMBER |  | Suggested buyer |
| `CATALOG_SOURCE` | VARCHAR2 |  | Catalog source |
| `NOTE_TO_AGENT` | VARCHAR2 |  | Note to agent |
| `QUANTITY_DELIVERED` | NUMBER |  | Quantity delivered |
| `VENDOR_SITE_ID` | NUMBER |  | Vendor site |
| `AMOUNT` | NUMBER |  | Amount |
| `CANCEL_FLAG` | VARCHAR2 |  | Cancel flag |
| `ITEM_REVISION` | VARCHAR2 |  | Item revision |
| `LINE_TYPE_ID` | NUMBER |  | Line type |
| `RATE` | NUMBER |  | Rate |
| `ATTRIBUTE_CATEGORY` | VARCHAR2 |  | Attribute category |
| `ORDER_TYPE_LOOKUP_CODE` | VARCHAR2 |  | Document type (order or requisition) |
| `QUANTITY_CANCELLED` | NUMBER |  | Quantity canceled |
| `RATE_DATE` | DATE |  | Rate date |
| `RATE_TYPE` | VARCHAR2 |  | Rate type |
| `SOURCE_SUBINVENTORY` | VARCHAR2 |  | Source subinventory |
| `SUGGESTED_VENDOR_CONTACT` | VARCHAR2 |  | Suggested vendor contact |
| `CANCEL_DATE` | DATE |  | Cancel date |
| `CANCEL_REASON` | VARCHAR2 |  | Cancel reason |
| `CLOSED_CODE` | VARCHAR2 |  | Closure status |
| `DESTINATION_SUBINVENTORY` | VARCHAR2 |  | Destination subinventory |
| `NOTE_TO_VENDOR` | VARCHAR2 |  | Note to vendor |
| `REFERENCE_NUM` | VARCHAR2 |  | Reference number |
| `CLOSED_DATE` | DATE |  | Closed date * |
| `CREATED_BY` | NUMBER |  | Created by |
| `CREATION_DATE` | DATE |  | Creation date |
| `LAST_UPDATED_BY` | NUMBER |  | Last updated by |
| `LAST_UPDATE_DATE` | DATE |  | Last update date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `REQUISITION_HEADER_ID` | [`PO_REQUISITION_HEADERS_ALL`](#po_requisition_headers_all) | matches REQUISITION_HEADER_ID |
| `DELIVER_TO_LOCATION_ID` | [`HR_LOCATIONS_ALL`](21-kurulus.md#hr_locations_all) | matches LOCATION_ID |
| `DESTINATION_ORGANIZATION_ID` | [`MTL_PARAMETERS`](13-stok-tanim.md#mtl_parameters) | matches ORGANIZATION_ID |
| `ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | matches INVENTORY_ITEM_ID |
| `LINE_LOCATION_ID` | [`PO_LINE_LOCATIONS_ALL`](#po_line_locations_all) | matches LINE_LOCATION_ID |
| `CATEGORY_ID` | [`MTL_CATEGORIES_B`](13-stok-tanim.md#mtl_categories_b) | matches CATEGORY_ID |
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | matches ORGANIZATION_ID |
| `VENDOR_ID` | [`AP_SUPPLIERS`](04-tedarikci.md#ap_suppliers) | matches VENDOR_ID |
| `CURRENCY_CODE` | [`FND_CURRENCIES`](21-kurulus.md#fnd_currencies) | matches CURRENCY_CODE |
| `SOURCE_ORGANIZATION_ID` | [`MTL_PARAMETERS`](13-stok-tanim.md#mtl_parameters) | matches ORGANIZATION_ID |
| `VENDOR_SITE_ID` | [`AP_SUPPLIER_SITES_ALL`](04-tedarikci.md#ap_supplier_sites_all) | matches VENDOR_SITE_ID |
| `LINE_TYPE_ID` | [`PO_LINE_TYPES_TL`](#po_line_types_tl) | matches LINE_TYPE_ID |

## PO_REQ_DISTRIBUTIONS_ALL

Requisition distributions

> Holds all operating units together: filter on `ORG_ID`.

> Fields seen in queries, without a description: `PROJECT_ACCOUNTING_CONTEXT`

**Primary key:** `DISTRIBUTION_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DISTRIBUTION_ID` | NUMBER |  | Distribution |
| `REQUISITION_LINE_ID` | NUMBER |  | Requisition line |
| `PROJECT_ID` | NUMBER |  | Project |
| `CODE_COMBINATION_ID` | NUMBER |  | Account combination ID |
| `DISTRIBUTION_NUM` | NUMBER |  | Distribution number |
| `TASK_ID` | NUMBER |  | Task |
| `REQ_LINE_QUANTITY` | NUMBER |  | Requisition line quantity |
| `EXPENDITURE_ORGANIZATION_ID` | NUMBER |  | Expenditure organization |
| `EXPENDITURE_TYPE` | VARCHAR2 |  | Expenditure type |
| `GL_ENCUMBERED_DATE` | DATE |  | GL encumbered date |
| `ORG_ID` | NUMBER |  | Operating unit (org_id) |
| `ATTRIBUTE_CATEGORY` | VARCHAR2 |  | Attribute category |
| `ENCUMBERED_FLAG` | VARCHAR2 |  | Encumbered flag |
| `EXPENDITURE_ITEM_DATE` | DATE |  | Expenditure item date |
| `NONRECOVERABLE_TAX` | NUMBER |  | Nonrecoverable tax |
| `PREVENT_ENCUMBRANCE_FLAG` | VARCHAR2 |  | Prevent encumbrance? |
| `RECOVERABLE_TAX` | NUMBER |  | Recoverable tax * |
| `CREATION_DATE` | DATE |  | Creation date |
| `LAST_UPDATE_DATE` | DATE |  | Last update date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `REQUISITION_LINE_ID` | [`PO_REQUISITION_LINES_ALL`](#po_requisition_lines_all) | matches REQUISITION_LINE_ID |
| `PROJECT_ID` | [`PA_PROJECTS_ALL`](19-proje.md#pa_projects_all) | matches PROJECT_ID |
| `CODE_COMBINATION_ID` | [`GL_CODE_COMBINATIONS`](01-genel-muhasebe.md#gl_code_combinations) | matches CODE_COMBINATION_ID |
| `TASK_ID` | [`PA_TASKS`](19-proje.md#pa_tasks) | matches TASK_ID |
| `EXPENDITURE_TYPE` | [`PA_EXPENDITURE_TYPES`](19-proje.md#pa_expenditure_types) | matches EXPENDITURE_TYPE |
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | matches ORGANIZATION_ID |

## PO_HEADERS_ALL

Purchase order and agreement headers

> Holds all operating units together: filter on `ORG_ID`.

> Fields seen in queries, without a description: `CAT_ADMIN_AUTH_ENABLED_FLAG`, `GLOBAL_AGREEMENT_FLAG`, `PO_HEADERS_ALL`, `RCV_SHIPMENT_HEADERS`, `RCV_TRANSACTIONS`, `XML_FLAG`, `XML_SEND_DATE`

**Primary key:** `PO_HEADER_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PO_HEADER_ID` | NUMBER |  | Purchase order header |
| `VENDOR_ID` | NUMBER |  | Vendor |
| `CURRENCY_CODE` | VARCHAR2 |  | Currency |
| `ORG_ID` | NUMBER |  | Operating unit (org_id) |
| `AGENT_ID` | NUMBER |  | Buyer |
| `TYPE_LOOKUP_CODE` | VARCHAR2 |  | Document type (STANDARD, BLANKET, CONTRACT, PLANNED, QUOTATION, RFQ) |
| `AUTHORIZATION_STATUS` | VARCHAR2 |  | Approval status (INCOMPLETE, IN PROCESS, APPROVED, REQUIRES REAPPROVAL, REJECTED) |
| `VENDOR_SITE_ID` | NUMBER |  | Vendor site |
| `CLOSED_CODE` | VARCHAR2 |  | Closure status |
| `COMMENTS` | VARCHAR2 |  | Comments |
| `RATE` | NUMBER |  | Rate |
| `APPROVED_DATE` | DATE |  | Approved date |
| `CANCEL_FLAG` | VARCHAR2 |  | Cancel flag |
| `APPROVED_FLAG` | VARCHAR2 |  | Approved flag |
| `RATE_DATE` | DATE |  | Rate date |
| `REVISION_NUM` | NUMBER |  | Revision number |
| `SHIP_TO_LOCATION_ID` | NUMBER |  | Ship to location |
| `BILL_TO_LOCATION_ID` | NUMBER |  | Bill-to location |
| `DOCUMENT_CREATION_METHOD` | VARCHAR2 |  | Document creation method |
| `TERMS_ID` | NUMBER |  | Payment terms (payables) |
| `BLANKET_TOTAL_AMOUNT` | NUMBER |  | Blanket total amount |
| `CLM_DOCUMENT_NUMBER` | VARCHAR2 |  | CLM document number |
| `END_DATE` | DATE |  | End date |
| `START_DATE` | DATE |  | Start date |
| `WF_ITEM_KEY` | VARCHAR2 |  | Key of the workflow item |
| `ATTRIBUTE_CATEGORY` | VARCHAR2 |  | Attribute category |
| `CLOSED_DATE` | DATE |  | Closed date |
| `NOTE_TO_RECEIVER` | VARCHAR2 |  | Note to receiver |
| `VENDOR_CONTACT_ID` | NUMBER |  | Vendor contact |
| `AMOUNT_LIMIT` | NUMBER |  | Amount limit |
| `NOTE_TO_VENDOR` | VARCHAR2 |  | Note to vendor |
| `PAY_ON_CODE` | VARCHAR2 |  | Automatic invoicing condition |
| `RATE_TYPE` | VARCHAR2 |  | Rate type |
| `WF_ITEM_TYPE` | VARCHAR2 |  | Type of the workflow item * |
| `SEGMENT1` | VARCHAR2 |  | Order or agreement number |
| `CREATED_BY` | NUMBER |  | Created by |
| `CREATION_DATE` | DATE |  | Creation date |
| `LAST_UPDATED_BY` | NUMBER |  | Last updated by |
| `LAST_UPDATE_DATE` | DATE |  | Last update date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `VENDOR_ID` | [`AP_SUPPLIERS`](04-tedarikci.md#ap_suppliers) | matches VENDOR_ID |
| `CURRENCY_CODE` | [`FND_CURRENCIES`](21-kurulus.md#fnd_currencies) | matches CURRENCY_CODE |
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | matches ORGANIZATION_ID |
| `AGENT_ID` | [`PO_AGENTS`](#po_agents) | matches AGENT_ID |
| `VENDOR_SITE_ID` | [`AP_SUPPLIER_SITES_ALL`](04-tedarikci.md#ap_supplier_sites_all) | matches VENDOR_SITE_ID |
| `SHIP_TO_LOCATION_ID` | [`HR_LOCATIONS_ALL`](21-kurulus.md#hr_locations_all) | matches LOCATION_ID |
| `TERMS_ID` | [`AP_TERMS_TL`](03-borclar.md#ap_terms_tl) | matches TERM_ID |
| `VENDOR_CONTACT_ID` | [`AP_SUPPLIER_CONTACTS`](04-tedarikci.md#ap_supplier_contacts) | matches VENDOR_CONTACT_ID |

## PO_LINES_ALL

Purchase order lines

> Holds all operating units together: filter on `ORG_ID`.

> Fields seen in queries, without a description: `CLOSED_BY`, `CLOSED_FLAG`, `CLOSED_REASON`, `MATCHING_BASIS`, `PRICE_BREAK_LOOKUP_CODE`

**Primary key:** `PO_LINE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PO_LINE_ID` | NUMBER |  | Purchase order line |
| `LINE_NUM` | NUMBER |  | Line number |
| `PO_HEADER_ID` | NUMBER |  | Purchase order header |
| `ITEM_ID` | NUMBER |  | Item (ID) |
| `UNIT_PRICE` | NUMBER |  | Unit price |
| `ITEM_DESCRIPTION` | VARCHAR2 |  | Item description |
| `UNIT_MEAS_LOOKUP_CODE` | VARCHAR2 |  | Unit of measure (order) |
| `QUANTITY` | NUMBER |  | Quantity |
| `CATEGORY_ID` | NUMBER |  | Category |
| `CLOSED_CODE` | VARCHAR2 |  | Closure status |
| `ORG_ID` | NUMBER |  | Operating unit (org_id) |
| `CANCEL_FLAG` | VARCHAR2 |  | Cancel flag |
| `LINE_TYPE_ID` | NUMBER |  | Line type |
| `VENDOR_PRODUCT_NUM` | VARCHAR2 |  | Vendor product number |
| `LIST_PRICE_PER_UNIT` | NUMBER |  | List price per unit |
| `CONTRACT_ID` | NUMBER |  | Contract |
| `LINE_NUM_DISPLAY` | VARCHAR2 |  | Displayed line number |
| `ITEM_REVISION` | VARCHAR2 |  | Item revision |
| `ATTRIBUTE_CATEGORY` | VARCHAR2 |  | Attribute category |
| `CANCEL_REASON` | VARCHAR2 |  | Cancel reason |
| `CLOSED_DATE` | DATE |  | Closed date |
| `NOTE_TO_VENDOR` | VARCHAR2 |  | Note to vendor |
| `ORDER_TYPE_LOOKUP_CODE` | VARCHAR2 |  | Document type (order or requisition) |
| `CANCELLED_BY` | NUMBER |  | Canceled by * |
| `CANCEL_DATE` | DATE |  | Cancel date * |
| `EXPIRATION_DATE` | DATE |  | Expiration date * |
| `START_DATE` | DATE |  | Start date * |
| `CREATION_DATE` | DATE |  | Creation date |
| `LAST_UPDATED_BY` | NUMBER |  | Last updated by |
| `LAST_UPDATE_DATE` | DATE |  | Last update date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PO_HEADER_ID` | [`PO_HEADERS_ALL`](#po_headers_all) | matches PO_HEADER_ID |
| `ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | matches INVENTORY_ITEM_ID |
| `CATEGORY_ID` | [`MTL_CATEGORIES_B`](13-stok-tanim.md#mtl_categories_b) | matches CATEGORY_ID |
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | matches ORGANIZATION_ID |
| `LINE_TYPE_ID` | [`PO_LINE_TYPES_TL`](#po_line_types_tl) | matches LINE_TYPE_ID |

## PO_LINE_LOCATIONS_ALL

Shipment schedules of order lines

> Holds all operating units together: filter on `ORG_ID`.

> Fields seen in queries, without a description: `AMOUNT_CANCELLED`, `AMOUNT_RECEIVED`, `LCM_FLAG`, `PRICE_DISCOUNT`, `QUANTITY_ACCEPTED`

**Primary key:** `LINE_LOCATION_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LINE_LOCATION_ID` | NUMBER |  | Shipment schedule line |
| `PO_LINE_ID` | NUMBER |  | Purchase order line |
| `PO_HEADER_ID` | NUMBER |  | Purchase order header |
| `QUANTITY` | NUMBER |  | Quantity |
| `SHIPMENT_NUM` | NUMBER |  | Shipment number |
| `PO_RELEASE_ID` | NUMBER |  | Purchase order release |
| `PRICE_OVERRIDE` | NUMBER |  | Price on the shipment schedule |
| `SHIP_TO_ORGANIZATION_ID` | NUMBER |  | Ship to organization |
| `NEED_BY_DATE` | DATE |  | Need-by date |
| `QUANTITY_RECEIVED` | NUMBER |  | Quantity received |
| `PROMISED_DATE` | DATE |  | Promised date |
| `CLOSED_CODE` | VARCHAR2 |  | Closure status |
| `QUANTITY_CANCELLED` | NUMBER |  | Quantity canceled |
| `SHIPMENT_TYPE` | VARCHAR2 |  | Shipment type |
| `SHIP_TO_LOCATION_ID` | NUMBER |  | Ship to location |
| `CANCEL_FLAG` | VARCHAR2 |  | Cancel flag |
| `QUANTITY_BILLED` | NUMBER |  | Quantity billed |
| `UNIT_MEAS_LOOKUP_CODE` | VARCHAR2 |  | Unit of measure (order) |
| `COUNTRY_OF_ORIGIN_CODE` | VARCHAR2 |  | Country of origin code |
| `AMOUNT` | NUMBER |  | Amount |
| `MATCH_OPTION` | VARCHAR2 |  | Invoice match option (order, receipt) |
| `AMOUNT_BILLED` | NUMBER |  | Amount billed |
| `APPROVED_FLAG` | VARCHAR2 |  | Approved flag |
| `INSPECTION_REQUIRED_FLAG` | VARCHAR2 |  | Inspection required flag |
| `ORG_ID` | NUMBER |  | Operating unit (org_id) |
| `QUANTITY_REJECTED` | NUMBER |  | Quantity rejected |
| `ACCRUE_ON_RECEIPT_FLAG` | VARCHAR2 |  | Accrue on receipt flag |
| `RECEIPT_REQUIRED_FLAG` | VARCHAR2 |  | Receipt required flag |
| `CREATION_DATE` | DATE |  | Creation date |
| `LAST_UPDATE_DATE` | DATE |  | Last update date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PO_LINE_ID` | [`PO_LINES_ALL`](#po_lines_all) | matches PO_LINE_ID |
| `PO_HEADER_ID` | [`PO_HEADERS_ALL`](#po_headers_all) | matches PO_HEADER_ID |
| `PO_RELEASE_ID` | [`PO_RELEASES_ALL`](#po_releases_all) | matches PO_RELEASE_ID |
| `SHIP_TO_ORGANIZATION_ID` | [`MTL_PARAMETERS`](13-stok-tanim.md#mtl_parameters) | matches ORGANIZATION_ID |
| `SHIP_TO_LOCATION_ID` | [`HR_LOCATIONS_ALL`](21-kurulus.md#hr_locations_all) | matches LOCATION_ID |
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | matches ORGANIZATION_ID |

## PO_DISTRIBUTIONS_ALL

Purchase order distributions

> Holds all operating units together: filter on `ORG_ID`.

> Fields seen in queries, without a description: `RECOVERY_RATE`, `USSGL_TRANSACTION_CODE`

**Primary key:** `PO_DISTRIBUTION_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PO_DISTRIBUTION_ID` | NUMBER |  | Purchase order distribution |
| `PO_HEADER_ID` | NUMBER |  | Purchase order header |
| `LINE_LOCATION_ID` | NUMBER |  | Shipment schedule line |
| `DESTINATION_TYPE_CODE` | VARCHAR2 |  | Destination type (inventory, expense, shop floor) |
| `PO_LINE_ID` | NUMBER |  | Purchase order line |
| `PROJECT_ID` | NUMBER |  | Project |
| `QUANTITY_ORDERED` | NUMBER |  | Quantity ordered |
| `CODE_COMBINATION_ID` | NUMBER |  | Account combination ID |
| `QUANTITY_DELIVERED` | NUMBER |  | Quantity delivered |
| `REQ_DISTRIBUTION_ID` | NUMBER |  | Requisition distribution |
| `DESTINATION_ORGANIZATION_ID` | NUMBER |  | Destination organization |
| `DISTRIBUTION_NUM` | NUMBER |  | Distribution number |
| `QUANTITY_BILLED` | NUMBER |  | Quantity billed |
| `WIP_ENTITY_ID` | NUMBER |  | Job (work order) |
| `PO_RELEASE_ID` | NUMBER |  | Purchase order release |
| `QUANTITY_CANCELLED` | NUMBER |  | Quantity canceled |
| `RATE` | NUMBER |  | Rate |
| `BOM_RESOURCE_ID` | NUMBER |  | BOM resource |
| `ORG_ID` | NUMBER |  | Operating unit (org_id) |
| `DESTINATION_SUBINVENTORY` | VARCHAR2 |  | Destination subinventory |
| `NONRECOVERABLE_TAX` | NUMBER |  | Nonrecoverable tax |
| `WIP_OPERATION_SEQ_NUM` | NUMBER |  | WIP operation sequence number |
| `ACCRUAL_ACCOUNT_ID` | NUMBER |  | Accrual account |
| `ENCUMBERED_AMOUNT` | NUMBER |  | Encumbered amount |
| `TASK_ID` | NUMBER |  | Task |
| `WIP_RESOURCE_SEQ_NUM` | NUMBER |  | WIP resource sequence number |
| `DELIVER_TO_LOCATION_ID` | NUMBER |  | Deliver to location |
| `DELIVER_TO_PERSON_ID` | NUMBER |  | Deliver to person |
| `ACCRUE_ON_RECEIPT_FLAG` | VARCHAR2 |  | Accrue on receipt flag |
| `BUDGET_ACCOUNT_ID` | NUMBER |  | Budget account |
| `ENCUMBERED_FLAG` | VARCHAR2 |  | Encumbered flag |
| `EXPENDITURE_ORGANIZATION_ID` | NUMBER |  | Expenditure organization |
| `GL_ENCUMBERED_DATE` | DATE |  | GL encumbered date |
| `PREVENT_ENCUMBRANCE_FLAG` | VARCHAR2 |  | Prevent encumbrance? |
| `RATE_DATE` | DATE |  | Rate date |
| `VARIANCE_ACCOUNT_ID` | NUMBER |  | Variance account |
| `RECOVERABLE_TAX` | NUMBER |  | Recoverable tax * |
| `CREATION_DATE` | DATE |  | Creation date |
| `LAST_UPDATE_DATE` | DATE |  | Last update date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PO_HEADER_ID` | [`PO_HEADERS_ALL`](#po_headers_all) | matches PO_HEADER_ID |
| `LINE_LOCATION_ID` | [`PO_LINE_LOCATIONS_ALL`](#po_line_locations_all) | matches LINE_LOCATION_ID |
| `PO_LINE_ID` | [`PO_LINES_ALL`](#po_lines_all) | matches PO_LINE_ID |
| `PROJECT_ID` | [`PA_PROJECTS_ALL`](19-proje.md#pa_projects_all) | matches PROJECT_ID |
| `CODE_COMBINATION_ID` | [`GL_CODE_COMBINATIONS`](01-genel-muhasebe.md#gl_code_combinations) | matches CODE_COMBINATION_ID |
| `REQ_DISTRIBUTION_ID` | [`PO_REQ_DISTRIBUTIONS_ALL`](#po_req_distributions_all) | matches DISTRIBUTION_ID |
| `DESTINATION_ORGANIZATION_ID` | [`MTL_PARAMETERS`](13-stok-tanim.md#mtl_parameters) | matches ORGANIZATION_ID |
| `WIP_ENTITY_ID` | [`WIP_ENTITIES`](16-uretim.md#wip_entities) | matches WIP_ENTITY_ID |
| `PO_RELEASE_ID` | [`PO_RELEASES_ALL`](#po_releases_all) | matches PO_RELEASE_ID |
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | matches ORGANIZATION_ID |
| `ACCRUAL_ACCOUNT_ID` | [`GL_CODE_COMBINATIONS`](01-genel-muhasebe.md#gl_code_combinations) | matches CODE_COMBINATION_ID |
| `TASK_ID` | [`PA_TASKS`](19-proje.md#pa_tasks) | matches TASK_ID |
| `DELIVER_TO_LOCATION_ID` | [`HR_LOCATIONS_ALL`](21-kurulus.md#hr_locations_all) | matches LOCATION_ID |
| `VARIANCE_ACCOUNT_ID` | [`GL_CODE_COMBINATIONS`](01-genel-muhasebe.md#gl_code_combinations) | matches CODE_COMBINATION_ID |

## PO_RELEASES_ALL

Releases against blanket orders

> Holds all operating units together: filter on `ORG_ID`.

> Fields seen in queries, without a description: `RELEASE_DATE`

**Primary key:** `PO_RELEASE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PO_RELEASE_ID` | NUMBER |  | Purchase order release |
| `RELEASE_NUM` | NUMBER |  | Release number |
| `PO_HEADER_ID` | NUMBER |  | Purchase order header |
| `ORG_ID` | NUMBER |  | Operating unit (org_id) |
| `AGENT_ID` | NUMBER |  | Buyer |
| `AUTHORIZATION_STATUS` | VARCHAR2 |  | Approval status (document) |
| `APPROVED_DATE` | DATE |  | Approved date |
| `CLOSED_CODE` | VARCHAR2 |  | Closure status |
| `CREATED_BY` | NUMBER |  | Created by |
| `CREATION_DATE` | DATE |  | Creation date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PO_HEADER_ID` | [`PO_HEADERS_ALL`](#po_headers_all) | matches PO_HEADER_ID |
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | matches ORGANIZATION_ID |
| `AGENT_ID` | [`PO_AGENTS`](#po_agents) | matches AGENT_ID |

## PO_HEADERS_ARCHIVE_ALL

Archived versions of purchase orders

> Holds all operating units together: filter on `ORG_ID`.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PO_HEADER_ID` | NUMBER |  | Purchase order header * |
| `REVISION_NUM` | NUMBER |  | Revision number * |
| `LATEST_EXTERNAL_FLAG` | VARCHAR2 |  | Latest version sent to the supplier? * |
| `SEGMENT1` | VARCHAR2 |  | Order or agreement number * |
| `TYPE_LOOKUP_CODE` | VARCHAR2 |  | Order or requisition type (STANDARD, BLANKET, PURCHASE) * |
| `VENDOR_ID` | NUMBER |  | Vendor * |
| `VENDOR_SITE_ID` | NUMBER |  | Vendor site * |
| `AGENT_ID` | NUMBER |  | Buyer * |
| `CURRENCY_CODE` | VARCHAR2 |  | Currency * |
| `REVISED_DATE` | DATE |  | Revision date * |
| `APPROVED_DATE` | DATE |  | Approved date * |
| `ORG_ID` | NUMBER |  | Operating unit (org_id) * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PO_HEADER_ID` | [`PO_HEADERS_ALL`](#po_headers_all) | matches PO_HEADER_ID |
| `VENDOR_ID` | [`AP_SUPPLIERS`](04-tedarikci.md#ap_suppliers) | matches VENDOR_ID |
| `VENDOR_SITE_ID` | [`AP_SUPPLIER_SITES_ALL`](04-tedarikci.md#ap_supplier_sites_all) | matches VENDOR_SITE_ID |
| `AGENT_ID` | [`PO_AGENTS`](#po_agents) | matches AGENT_ID |
| `CURRENCY_CODE` | [`FND_CURRENCIES`](21-kurulus.md#fnd_currencies) | matches CURRENCY_CODE |
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | matches ORGANIZATION_ID |

## PO_ACTION_HISTORY

Document approval history

> Fields seen in queries, without a description: `OBJECT_SUB_TYPE_CODE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ACTION_CODE` | VARCHAR2 |  | Action code |
| `OBJECT_TYPE_CODE` | VARCHAR2 |  | Object type |
| `OBJECT_ID` | NUMBER |  | Object |
| `ACTION_DATE` | DATE |  | Action date |
| `EMPLOYEE_ID` | NUMBER |  | Employee |
| `NOTE` | VARCHAR2 |  | Note |
| `SEQUENCE_NUM` | NUMBER |  | Sequence number |
| `OBJECT_REVISION_NUM` | NUMBER |  | Object revision number |
| `CREATED_BY` | NUMBER |  | Created by |
| `CREATION_DATE` | DATE |  | Creation date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `EMPLOYEE_ID` | [`PER_ALL_PEOPLE_F`](20-insan-kaynaklari.md#per_all_people_f) | matches PERSON_ID |

## PO_AGENTS

Buyers

**Primary key:** `AGENT_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AGENT_ID` | NUMBER |  | Buyer |
| `END_DATE_ACTIVE` | DATE |  | End date active |
| `START_DATE_ACTIVE` | DATE |  | Start date active |
| `CATEGORY_ID` | NUMBER |  | Category * |
| `LOCATION_ID` | NUMBER |  | Location * |
| `AUTHORIZATION_LIMIT` | NUMBER |  | Authorization limit * |
| `LAST_UPDATE_DATE` | DATE |  | Last update date |

## PO_LINE_TYPES_TL

Line types

> There is one row per language: filter on `LANGUAGE = USERENV('LANG')`.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LANGUAGE` | VARCHAR2 |  | Language |
| `LINE_TYPE` | VARCHAR2 |  | Line type |
| `LINE_TYPE_ID` | NUMBER |  | Line type |
| `DESCRIPTION` | VARCHAR2 |  | Description * |

## PO_DOCUMENT_TYPES_ALL_TL

Purchasing document types

> There is one row per language: filter on `LANGUAGE = USERENV('LANG')`.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DOCUMENT_SUBTYPE` | VARCHAR2 |  | Document subtype |
| `DOCUMENT_TYPE_CODE` | VARCHAR2 |  | Document type (PO, PA, REQUISITION) |
| `LANGUAGE` | VARCHAR2 |  | Language |
| `ORG_ID` | NUMBER |  | Operating unit (org_id) |
| `TYPE_NAME` | VARCHAR2 |  | Type name * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | matches ORGANIZATION_ID |

## PO_APPROVED_SUPPLIER_LIST

Approved supplier list

> Fields seen in queries, without a description: `MANUFACTURER_ASL_ID`, `PRIMARY_VENDOR_ITEM`, `REVIEW_BY_DATE`, `VENDOR_BUSINESS_TYPE`

**Primary key:** `ASL_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ASL_ID` | NUMBER |  | Approved supplier list |
| `VENDOR_ID` | NUMBER |  | Vendor |
| `ASL_STATUS_ID` | NUMBER |  | Approved supplier list status |
| `VENDOR_SITE_ID` | NUMBER |  | Vendor site |
| `DISABLE_FLAG` | VARCHAR2 |  | Disable flag |
| `ITEM_ID` | NUMBER |  | Item (ID) |
| `OWNING_ORGANIZATION_ID` | NUMBER |  | Owning organization |
| `USING_ORGANIZATION_ID` | NUMBER |  | Using organization |
| `CATEGORY_ID` | NUMBER |  | Category |
| `COMMENTS` | VARCHAR2 |  | Comments |
| `MANUFACTURER_ID` | NUMBER |  | Manufacturer |
| `CREATION_DATE` | DATE |  | Creation date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `VENDOR_ID` | [`AP_SUPPLIERS`](04-tedarikci.md#ap_suppliers) | matches VENDOR_ID |
| `VENDOR_SITE_ID` | [`AP_SUPPLIER_SITES_ALL`](04-tedarikci.md#ap_supplier_sites_all) | matches VENDOR_SITE_ID |
| `ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | matches INVENTORY_ITEM_ID |
| `MANUFACTURER_ID` | [`MTL_MANUFACTURERS`](13-stok-tanim.md#mtl_manufacturers) | matches MANUFACTURER_ID |

## PO_ASL_ATTRIBUTES

Approved supplier attributes

> Fields seen in queries, without a description: `AGING_PERIOD`, `CONSIGNED_BILLING_CYCLE`, `CONSUME_ON_AGING_FLAG`, `DELIVERY_CALENDAR`, `ENABLE_AUTHORIZATIONS_FLAG`, `ENABLE_PLAN_SCHEDULE_FLAG`, `ENABLE_SHIP_SCHEDULE_FLAG`, `ENABLE_VMI_AUTO_REPLENISH_FLAG`, `FORECAST_HORIZON`, `LAST_BILLING_DATE`, `PLAN_BUCKET_PATTERN_ID`, `PLAN_SCHEDULE_TYPE`, `SHIP_BUCKET_PATTERN_ID`, `SHIP_SCHEDULE_TYPE`, `VMI_MAX_DAYS`, `VMI_MAX_QTY`, `VMI_MIN_DAYS`, `VMI_MIN_QTY`, `VMI_REPLENISHMENT_APPROVAL`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ASL_ID` | NUMBER |  | Approved supplier list |
| `PURCHASING_UNIT_OF_MEASURE` | VARCHAR2 |  | Purchasing unit of measure |
| `RELEASE_GENERATION_METHOD` | VARCHAR2 |  | Release generation method |
| `SCHEDULER_ID` | NUMBER |  | Scheduler |
| `USING_ORGANIZATION_ID` | NUMBER |  | Using organization |
| `CONSIGNED_FROM_SUPPLIER_FLAG` | VARCHAR2 |  | Consigned from the supplier? |
| `COUNTRY_OF_ORIGIN_CODE` | VARCHAR2 |  | Country of origin code |
| `ENABLE_AUTOSCHEDULE_FLAG` | VARCHAR2 |  | Is autoscheduling enabled? |
| `ENABLE_VMI_FLAG` | VARCHAR2 |  | Is vendor managed inventory (VMI) enabled? |
| `FIXED_LOT_MULTIPLE` | NUMBER |  | Fixed lot multiple |
| `FIXED_ORDER_QUANTITY` | NUMBER |  | Fixed order quantity |
| `ITEM_ID` | NUMBER |  | Item (ID) |
| `MIN_ORDER_QTY` | NUMBER |  | Minimum order quantity (supplier) |
| `PRICE_UPDATE_TOLERANCE` | NUMBER |  | Price update tolerance |
| `PROCESSING_LEAD_TIME` | NUMBER |  | Processing lead time (days) |
| `REPLENISHMENT_METHOD` | VARCHAR2 |  | Replenishment method |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ASL_ID` | [`PO_APPROVED_SUPPLIER_LIST`](#po_approved_supplier_list) | matches ASL_ID |
| `ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | matches INVENTORY_ITEM_ID |

## PO_CONTROL_GROUPS_ALL

Approval groups

> Holds all operating units together: filter on `ORG_ID`.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CONTROL_GROUP_ID` | NUMBER |  | Control group |
| `CONTROL_GROUP_NAME` | VARCHAR2 |  | Control group name |
| `DESCRIPTION` | VARCHAR2 |  | Description |
| `ORG_ID` | NUMBER |  | Operating unit (org_id) |
| `ENABLED_FLAG` | VARCHAR2 |  | Enabled flag |
| `LAST_UPDATE_DATE` | DATE |  | Last update date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | matches ORGANIZATION_ID |

## PO_CONTROL_RULES

Approval rules

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CONTROL_GROUP_ID` | NUMBER |  | Control group |
| `OBJECT_CODE` | VARCHAR2 |  | Object code |
| `AMOUNT_LIMIT` | NUMBER |  | Amount limit |
| `RULE_TYPE_CODE` | VARCHAR2 |  | Rule type |
| `CONTROL_RULE_ID` | NUMBER |  | Control rule |
| `INACTIVE_DATE` | DATE |  | Inactive date |

## PO_POSITION_CONTROLS_ALL

Approval authority of positions

> Holds all operating units together: filter on `ORG_ID`.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CONTROL_GROUP_ID` | NUMBER |  | Control group |
| `JOB_ID` | NUMBER |  | Job (position type) |
| `CONTROL_FUNCTION_ID` | NUMBER |  | Control function |
| `END_DATE` | DATE |  | End date |
| `POSITION_ID` | NUMBER |  | Position |
| `START_DATE` | DATE |  | Start date |
| `ORG_ID` | NUMBER |  | Operating unit (org_id) |
| `CREATION_DATE` | DATE |  | Creation date |
| `LAST_UPDATE_DATE` | DATE |  | Last update date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `JOB_ID` | [`PER_JOBS`](20-insan-kaynaklari.md#per_jobs) | matches JOB_ID |
| `POSITION_ID` | [`HR_ALL_POSITIONS_F`](20-insan-kaynaklari.md#hr_all_positions_f) | matches POSITION_ID |
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | matches ORGANIZATION_ID |

## PO_HEADERS_INTERFACE

Purchase order import headers

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ACTION` | VARCHAR2 |  | Action |
| `BATCH_ID` | NUMBER |  | Batch |
| `INTERFACE_HEADER_ID` | NUMBER |  | Interface header |
| `PROCESS_CODE` | VARCHAR2 |  | Process code |
| `AGENT_ID` | NUMBER |  | Buyer |
| `DOCUMENT_TYPE_CODE` | VARCHAR2 |  | Document type (PO, PA, REQUISITION) |
| `ORG_ID` | NUMBER |  | Operating unit (org_id) |
| `VENDOR_ID` | NUMBER |  | Vendor |
| `VENDOR_SITE_ID` | NUMBER |  | Vendor site |
| `BILL_TO_LOCATION_ID` | NUMBER |  | Bill-to location |
| `CURRENCY_CODE` | VARCHAR2 |  | Currency |
| `PO_HEADER_ID` | NUMBER |  | Purchase order header |
| `SHIP_TO_LOCATION_ID` | NUMBER |  | Ship to location |
| `DOCUMENT_SUBTYPE` | VARCHAR2 |  | Document subtype |
| `CREATION_DATE` | DATE |  | Creation date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AGENT_ID` | [`PO_AGENTS`](#po_agents) | matches AGENT_ID |
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | matches ORGANIZATION_ID |
| `VENDOR_ID` | [`AP_SUPPLIERS`](04-tedarikci.md#ap_suppliers) | matches VENDOR_ID |
| `VENDOR_SITE_ID` | [`AP_SUPPLIER_SITES_ALL`](04-tedarikci.md#ap_supplier_sites_all) | matches VENDOR_SITE_ID |
| `CURRENCY_CODE` | [`FND_CURRENCIES`](21-kurulus.md#fnd_currencies) | matches CURRENCY_CODE |
| `PO_HEADER_ID` | [`PO_HEADERS_ALL`](#po_headers_all) | matches PO_HEADER_ID |
| `SHIP_TO_LOCATION_ID` | [`HR_LOCATIONS_ALL`](21-kurulus.md#hr_locations_all) | matches LOCATION_ID |

## PO_LINES_INTERFACE

Purchase order import lines

> Fields seen in queries, without a description: `LINE_LOC_POPULATED_FLAG`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ACTION` | VARCHAR2 |  | Action |
| `INTERFACE_HEADER_ID` | NUMBER |  | Interface header |
| `INTERFACE_LINE_ID` | NUMBER |  | Interface line |
| `LINE_NUM` | NUMBER |  | Line number |
| `UNIT_PRICE` | NUMBER |  | Unit price |
| `ITEM` | VARCHAR2 |  | Item number (import) |
| `LINE_TYPE` | VARCHAR2 |  | Line type |
| `NEED_BY_DATE` | DATE |  | Need-by date |
| `PROMISED_DATE` | DATE |  | Promised date |
| `SHIP_TO_LOCATION_ID` | NUMBER |  | Ship to location |
| `SHIP_TO_ORGANIZATION_ID` | NUMBER |  | Ship to organization |
| `UOM_CODE` | VARCHAR2 |  | Unit code |
| `QUANTITY` | NUMBER |  | Quantity |
| `ITEM_DESCRIPTION` | VARCHAR2 |  | Item description |
| `CREATION_DATE` | DATE |  | Creation date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `SHIP_TO_LOCATION_ID` | [`HR_LOCATIONS_ALL`](21-kurulus.md#hr_locations_all) | matches LOCATION_ID |
| `SHIP_TO_ORGANIZATION_ID` | [`MTL_PARAMETERS`](13-stok-tanim.md#mtl_parameters) | matches ORGANIZATION_ID |

## PO_REQUISITIONS_INTERFACE_ALL

Requisition import lines

> Holds all operating units together: filter on `ORG_ID`.

> Fields seen in queries, without a description: `CHARGE_ACCOUNT_ID`, `DELIVER_TO_REQUESTOR_ID`, `REQUISITION_TYPE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DESTINATION_ORGANIZATION_ID` | NUMBER |  | Destination organization |
| `INTERFACE_SOURCE_CODE` | VARCHAR2 |  | Interface source code |
| `NEED_BY_DATE` | DATE |  | Need-by date |
| `CATEGORY_ID` | NUMBER |  | Category |
| `DELIVER_TO_LOCATION_ID` | NUMBER |  | Deliver to location |
| `DESTINATION_TYPE_CODE` | VARCHAR2 |  | Destination type (inventory, expense, shop floor) |
| `ITEM_DESCRIPTION` | VARCHAR2 |  | Item description |
| `ITEM_ID` | NUMBER |  | Item (ID) |
| `ORG_ID` | NUMBER |  | Operating unit (org_id) |
| `PROCESS_FLAG` | VARCHAR2 |  | Process status (import) |
| `QUANTITY` | NUMBER |  | Quantity |
| `SOURCE_TYPE_CODE` | VARCHAR2 |  | Source type |
| `TRANSACTION_ID` | NUMBER |  | Transaction |
| `UNIT_OF_MEASURE` | VARCHAR2 |  | Unit of measure |
| `ACCRUAL_ACCOUNT_ID` | NUMBER |  | Accrual account * |
| `AUTHORIZATION_STATUS` | VARCHAR2 |  | Approval status (document) * |
| `BATCH_ID` | NUMBER |  | Batch * |
| `BUDGET_ACCOUNT_ID` | NUMBER |  | Budget account * |
| `GL_DATE` | DATE |  | Accounting (GL) date * |
| `PREPARER_ID` | NUMBER |  | Preparer * |
| `REQUEST_ID` | NUMBER |  | Request * |
| `UNIT_PRICE` | NUMBER |  | Unit price * |
| `UOM_CODE` | VARCHAR2 |  | Unit code * |
| `VARIANCE_ACCOUNT_ID` | NUMBER |  | Variance account * |
| `CREATED_BY` | NUMBER |  | Created by |
| `CREATION_DATE` | DATE |  | Creation date |
| `LAST_UPDATED_BY` | NUMBER |  | Last updated by |
| `LAST_UPDATE_DATE` | DATE |  | Last update date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DESTINATION_ORGANIZATION_ID` | [`MTL_PARAMETERS`](13-stok-tanim.md#mtl_parameters) | matches ORGANIZATION_ID |
| `DELIVER_TO_LOCATION_ID` | [`HR_LOCATIONS_ALL`](21-kurulus.md#hr_locations_all) | matches LOCATION_ID |
| `ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | matches INVENTORY_ITEM_ID |
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | matches ORGANIZATION_ID |
| `ACCRUAL_ACCOUNT_ID` | [`GL_CODE_COMBINATIONS`](01-genel-muhasebe.md#gl_code_combinations) | matches CODE_COMBINATION_ID |
| `PREPARER_ID` | [`PER_ALL_PEOPLE_F`](20-insan-kaynaklari.md#per_all_people_f) | matches PERSON_ID |
| `VARIANCE_ACCOUNT_ID` | [`GL_CODE_COMBINATIONS`](01-genel-muhasebe.md#gl_code_combinations) | matches CODE_COMBINATION_ID |

## PO_INTERFACE_ERRORS

Purchasing import errors

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ERROR_MESSAGE` | VARCHAR2 |  | Error message |
| `INTERFACE_LINE_ID` | NUMBER |  | Interface line * |
| `INTERFACE_TRANSACTION_ID` | NUMBER |  | Interface transaction * |
| `INTERFACE_TYPE` | VARCHAR2 |  | Interface type * |
| `INTERFACE_HEADER_ID` | NUMBER |  | Interface header * |
| `COLUMN_NAME` | VARCHAR2 |  | Column name * |
| `ERROR_MESSAGE_NAME` | VARCHAR2 |  | Error message code * |
| `TABLE_NAME` | VARCHAR2 |  | Table name * |
| `BATCH_ID` | NUMBER |  | Batch * |

## PO_SYSTEM_PARAMETERS_ALL

Purchasing options

> Holds all operating units together: filter on `ORG_ID`.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ORG_ID` | NUMBER |  | Operating unit (org_id) |
| `EXPENSE_ACCRUAL_CODE` | VARCHAR2 |  | When expense purchases accrue |
| `INVENTORY_ACCRUAL_CODE` | VARCHAR2 |  | When inventory purchases accrue * |
| `ACCRUED_CODE_COMBINATION_ID` | NUMBER |  | Accrued payables account * |
| `MANUAL_PO_NUM_TYPE` | VARCHAR2 |  | Type of manual order numbers * |
| `MANUAL_REQ_NUM_TYPE` | VARCHAR2 |  | Type of manual requisition numbers * |
| `ORDER_SOURCE_ID` | NUMBER |  | Order source * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | matches ORGANIZATION_ID |
| `ORDER_SOURCE_ID` | [`OE_ORDER_SOURCES`](11-siparis.md#oe_order_sources) | matches ORDER_SOURCE_ID |

## PO_LOOKUP_CODES

Purchasing lookup codes

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DISPLAYED_FIELD` | VARCHAR2 |  | Displayed value |
| `LOOKUP_CODE` | VARCHAR2 |  | Lookup code |
| `LOOKUP_TYPE` | VARCHAR2 |  | Lookup type |
| `DESCRIPTION` | VARCHAR2 |  | Description * |
| `ENABLED_FLAG` | VARCHAR2 |  | Enabled flag * |
| `INACTIVE_DATE` | DATE |  | Inactive date * |

## RCV_SHIPMENT_HEADERS

Receipt headers

> Fields seen in queries, without a description: `ASN_TYPE`, `EXPECTED_RECEIPT_DATE`, `NUM_OF_CONTAINERS`, `RECEIPT_SOURCE_CODE`

**Primary key:** `SHIPMENT_HEADER_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `SHIPMENT_HEADER_ID` | NUMBER |  | Shipment header |
| `RECEIPT_NUM` | VARCHAR2 |  | Goods receipt number |
| `SHIPMENT_NUM` | NUMBER |  | Shipment number |
| `PACKING_SLIP` | VARCHAR2 |  | Supplier packing slip |
| `SHIPPED_DATE` | DATE |  | Shipped date |
| `BILL_OF_LADING` | VARCHAR2 |  | Bill of lading |
| `FREIGHT_CARRIER_CODE` | VARCHAR2 |  | Freight carrier code |
| `WAYBILL_AIRBILL_NUM` | VARCHAR2 |  | Waybill airbill number |
| `CREATED_BY` | NUMBER |  | Created by |
| `CREATION_DATE` | DATE |  | Creation date |

## RCV_SHIPMENT_LINES

Receipt lines

> Fields seen in queries, without a description: `MMT_TRANSACTION_ID`, `QUANTITY_SHIPPED`

**Primary key:** `SHIPMENT_LINE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `SHIPMENT_LINE_ID` | NUMBER |  | Shipment line |
| `SHIPMENT_HEADER_ID` | NUMBER |  | Shipment header |
| `ITEM_ID` | NUMBER |  | Item (ID) |
| `TO_ORGANIZATION_ID` | NUMBER |  | To organization |
| `COUNTRY_OF_ORIGIN_CODE` | VARCHAR2 |  | Country of origin code |
| `LINE_NUM` | NUMBER |  | Line number |
| `SHIPMENT_LINE_STATUS_CODE` | VARCHAR2 |  | Shipment line status |
| `ITEM_DESCRIPTION` | VARCHAR2 |  | Item description |
| `OE_ORDER_HEADER_ID` | NUMBER |  | Sales order (ID) |
| `OE_ORDER_LINE_ID` | NUMBER |  | Sales order line |
| `PACKING_SLIP` | VARCHAR2 |  | Supplier packing slip |
| `PO_RELEASE_ID` | NUMBER |  | Purchase order release |
| `QUANTITY_RECEIVED` | NUMBER |  | Quantity received |
| `REQUISITION_LINE_ID` | NUMBER |  | Requisition line |
| `SOURCE_DOCUMENT_CODE` | VARCHAR2 |  | Source document code |
| `TO_SUBINVENTORY` | VARCHAR2 |  | To subinventory |
| `PO_DISTRIBUTION_ID` | NUMBER |  | Purchase order distribution |
| `PO_HEADER_ID` | NUMBER |  | Purchase order header |
| `PO_LINE_LOCATION_ID` | NUMBER |  | Purchase order line location |
| `UNIT_OF_MEASURE` | VARCHAR2 |  | Unit of measure |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `SHIPMENT_HEADER_ID` | [`RCV_SHIPMENT_HEADERS`](#rcv_shipment_headers) | matches SHIPMENT_HEADER_ID |
| `ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | matches INVENTORY_ITEM_ID |
| `TO_ORGANIZATION_ID` | [`MTL_PARAMETERS`](13-stok-tanim.md#mtl_parameters) | matches ORGANIZATION_ID |
| `PO_RELEASE_ID` | [`PO_RELEASES_ALL`](#po_releases_all) | matches PO_RELEASE_ID |
| `REQUISITION_LINE_ID` | [`PO_REQUISITION_LINES_ALL`](#po_requisition_lines_all) | matches REQUISITION_LINE_ID |
| `PO_DISTRIBUTION_ID` | [`PO_DISTRIBUTIONS_ALL`](#po_distributions_all) | matches PO_DISTRIBUTION_ID |
| `PO_HEADER_ID` | [`PO_HEADERS_ALL`](#po_headers_all) | matches PO_HEADER_ID |
| `PO_LINE_LOCATION_ID` | [`PO_LINE_LOCATIONS_ALL`](#po_line_locations_all) | matches LINE_LOCATION_ID |

## RCV_TRANSACTIONS

Receiving transactions (receive, return, deliver)

> Fields seen in queries, without a description: `CHILD_TRANSACTION_ID`, `RMA_REFERENCE`

**Primary key:** `TRANSACTION_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `TRANSACTION_ID` | NUMBER |  | Transaction |
| `SHIPMENT_HEADER_ID` | NUMBER |  | Shipment header |
| `PO_HEADER_ID` | NUMBER |  | Purchase order header |
| `PO_LINE_ID` | NUMBER |  | Purchase order line |
| `TRANSACTION_TYPE` | VARCHAR2 |  | Transaction type (RECEIVE, ACCEPT, REJECT, DELIVER, CORRECT, RETURN TO VENDOR, RETURN TO RECEIVING) |
| `TRANSACTION_DATE` | DATE |  | Transaction date |
| `ORGANIZATION_ID` | NUMBER |  | Organization |
| `SHIPMENT_LINE_ID` | NUMBER |  | Shipment line |
| `PO_LINE_LOCATION_ID` | NUMBER |  | Purchase order line location |
| `QUANTITY` | NUMBER |  | Quantity |
| `PRIMARY_QUANTITY` | NUMBER |  | Quantity (primary unit) |
| `PO_DISTRIBUTION_ID` | NUMBER |  | Purchase order distribution |
| `VENDOR_ID` | NUMBER |  | Vendor |
| `PO_RELEASE_ID` | NUMBER |  | Purchase order release |
| `PARENT_TRANSACTION_ID` | NUMBER |  | Parent transaction |
| `PO_UNIT_PRICE` | NUMBER |  | Purchase order unit price |
| `CURRENCY_CONVERSION_RATE` | NUMBER |  | Currency conversion rate |
| `PRIMARY_UNIT_OF_MEASURE` | VARCHAR2 |  | Primary unit of measure |
| `REQUISITION_LINE_ID` | NUMBER |  | Requisition line |
| `SOURCE_DOC_QUANTITY` | NUMBER |  | Source document quantity |
| `SUBINVENTORY` | VARCHAR2 |  | Subinventory |
| `UNIT_OF_MEASURE` | VARCHAR2 |  | Unit of measure |
| `LCM_SHIPMENT_LINE_ID` | NUMBER |  | Landed cost shipment line |
| `OE_ORDER_HEADER_ID` | NUMBER |  | Sales order (ID) |
| `OE_ORDER_LINE_ID` | NUMBER |  | Sales order line |
| `CONSIGNED_FLAG` | VARCHAR2 |  | Is it consigned? |
| `DESTINATION_TYPE_CODE` | VARCHAR2 |  | Destination type (inventory, expense, shop floor) |
| `EMPLOYEE_ID` | NUMBER |  | Employee |
| `LOCATION_ID` | NUMBER |  | Location |
| `COMMENTS` | VARCHAR2 |  | Comments |
| `CURRENCY_CODE` | VARCHAR2 |  | Currency |
| `SOURCE_DOCUMENT_CODE` | VARCHAR2 |  | Source document code |
| `VENDOR_SITE_ID` | NUMBER |  | Vendor site |
| `CREATED_BY` | NUMBER |  | Created by |
| `CREATION_DATE` | DATE |  | Creation date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `SHIPMENT_HEADER_ID` | [`RCV_SHIPMENT_HEADERS`](#rcv_shipment_headers) | matches SHIPMENT_HEADER_ID |
| `PO_HEADER_ID` | [`PO_HEADERS_ALL`](#po_headers_all) | matches PO_HEADER_ID |
| `PO_LINE_ID` | [`PO_LINES_ALL`](#po_lines_all) | matches PO_LINE_ID |
| `SHIPMENT_LINE_ID` | [`RCV_SHIPMENT_LINES`](#rcv_shipment_lines) | matches SHIPMENT_LINE_ID |
| `PO_LINE_LOCATION_ID` | [`PO_LINE_LOCATIONS_ALL`](#po_line_locations_all) | matches LINE_LOCATION_ID |
| `PO_DISTRIBUTION_ID` | [`PO_DISTRIBUTIONS_ALL`](#po_distributions_all) | matches PO_DISTRIBUTION_ID |
| `VENDOR_ID` | [`AP_SUPPLIERS`](04-tedarikci.md#ap_suppliers) | matches VENDOR_ID |
| `PO_RELEASE_ID` | [`PO_RELEASES_ALL`](#po_releases_all) | matches PO_RELEASE_ID |
| `REQUISITION_LINE_ID` | [`PO_REQUISITION_LINES_ALL`](#po_requisition_lines_all) | matches REQUISITION_LINE_ID |
| `EMPLOYEE_ID` | [`PER_ALL_PEOPLE_F`](20-insan-kaynaklari.md#per_all_people_f) | matches PERSON_ID |
| `CURRENCY_CODE` | [`FND_CURRENCIES`](21-kurulus.md#fnd_currencies) | matches CURRENCY_CODE |
| `VENDOR_SITE_ID` | [`AP_SUPPLIER_SITES_ALL`](04-tedarikci.md#ap_supplier_sites_all) | matches VENDOR_SITE_ID |

## RCV_TRANSACTIONS_INTERFACE

Receiving import lines

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `TO_ORGANIZATION_ID` | NUMBER |  | To organization |
| `DESTINATION_TYPE_CODE` | VARCHAR2 |  | Destination type (inventory, expense, shop floor) |
| `PROCESSING_STATUS_CODE` | VARCHAR2 |  | Processing status |
| `TRANSACTION_DATE` | DATE |  | Transaction date |
| `TRANSACTION_STATUS_CODE` | VARCHAR2 |  | Transaction status |
| `TRANSACTION_TYPE` | VARCHAR2 |  | Transaction type |
| `WIP_ENTITY_ID` | NUMBER |  | Job (work order) |
| `INTERFACE_TRANSACTION_ID` | NUMBER |  | Interface transaction * |
| `CREATION_DATE` | DATE |  | Creation date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `TO_ORGANIZATION_ID` | [`MTL_PARAMETERS`](13-stok-tanim.md#mtl_parameters) | matches ORGANIZATION_ID |
| `WIP_ENTITY_ID` | [`WIP_ENTITIES`](16-uretim.md#wip_entities) | matches WIP_ENTITY_ID |

## RCV_RECEIVING_SUB_LEDGER

Receiving accounting entries

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `RCV_TRANSACTION_ID` | NUMBER |  | Receiving transaction |
| `REFERENCE3` | VARCHAR2 |  | Reference 3 |
| `ACCOUNTING_LINE_TYPE` | VARCHAR2 |  | Accounting line type |
| `ACCOUNTED_CR` | NUMBER |  | Credit (ledger currency) |
| `ACCOUNTED_DR` | NUMBER |  | Debit (ledger currency) |
| `ACCOUNTING_EVENT_ID` | NUMBER |  | Accounting event |
| `CODE_COMBINATION_ID` | NUMBER |  | Account combination ID |
| `RCV_SUB_LEDGER_ID` | NUMBER |  | Receiving sub ledger |
| `PERIOD_NAME` | VARCHAR2 |  | Period name |
| `TRANSACTION_DATE` | DATE |  | Transaction date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `RCV_TRANSACTION_ID` | [`RCV_TRANSACTIONS`](#rcv_transactions) | matches TRANSACTION_ID |
| `CODE_COMBINATION_ID` | [`GL_CODE_COMBINATIONS`](01-genel-muhasebe.md#gl_code_combinations) | matches CODE_COMBINATION_ID |

## MTL_SUPPLY

Expected supply (requisitions, orders, in transit)

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `SUPPLY_TYPE_CODE` | VARCHAR2 |  | Supply type |
| `ITEM_ID` | NUMBER |  | Item (ID) |
| `TO_ORGANIZATION_ID` | NUMBER |  | To organization |
| `TO_ORG_PRIMARY_QUANTITY` | NUMBER |  | To organization primary quantity |
| `DESTINATION_TYPE_CODE` | VARCHAR2 |  | Destination type (inventory, expense, shop floor) |
| `FROM_ORGANIZATION_ID` | NUMBER |  | From organization |
| `PO_DISTRIBUTION_ID` | NUMBER |  | Purchase order distribution |
| `INTRANSIT_OWNING_ORG_ID` | NUMBER |  | In-transit owning organization |
| `SHIPMENT_HEADER_ID` | NUMBER |  | Shipment header |
| `EXPECTED_DELIVERY_DATE` | DATE |  | Expected delivery date |
| `PO_HEADER_ID` | NUMBER |  | Purchase order header |
| `PO_LINE_ID` | NUMBER |  | Purchase order line |
| `PO_LINE_LOCATION_ID` | NUMBER |  | Purchase order line location |
| `PO_RELEASE_ID` | NUMBER |  | Purchase order release |
| `RCV_TRANSACTION_ID` | NUMBER |  | Receiving transaction |
| `SHIPMENT_LINE_ID` | NUMBER |  | Shipment line |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | matches INVENTORY_ITEM_ID |
| `TO_ORGANIZATION_ID` | [`MTL_PARAMETERS`](13-stok-tanim.md#mtl_parameters) | matches ORGANIZATION_ID |
| `FROM_ORGANIZATION_ID` | [`MTL_PARAMETERS`](13-stok-tanim.md#mtl_parameters) | matches ORGANIZATION_ID |
| `PO_DISTRIBUTION_ID` | [`PO_DISTRIBUTIONS_ALL`](#po_distributions_all) | matches PO_DISTRIBUTION_ID |
| `SHIPMENT_HEADER_ID` | [`RCV_SHIPMENT_HEADERS`](#rcv_shipment_headers) | matches SHIPMENT_HEADER_ID |
| `PO_HEADER_ID` | [`PO_HEADERS_ALL`](#po_headers_all) | matches PO_HEADER_ID |
| `PO_LINE_ID` | [`PO_LINES_ALL`](#po_lines_all) | matches PO_LINE_ID |
| `PO_LINE_LOCATION_ID` | [`PO_LINE_LOCATIONS_ALL`](#po_line_locations_all) | matches LINE_LOCATION_ID |
| `PO_RELEASE_ID` | [`PO_RELEASES_ALL`](#po_releases_all) | matches PO_RELEASE_ID |
| `SHIPMENT_LINE_ID` | [`RCV_SHIPMENT_LINES`](#rcv_shipment_lines) | matches SHIPMENT_LINE_ID |
