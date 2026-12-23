# Inventory Transactions (INV)

[← Home](../README.md) · [Türkçe](../../moduller/14-stok-hareket.md) · 30 tables

| Table | Description |
|---|---|
| [`MTL_MATERIAL_TRANSACTIONS`](#mtl_material_transactions) | Material transactions |
| [`MTL_MATERIAL_TRANSACTIONS_TEMP`](#mtl_material_transactions_temp) | Pending material transactions |
| [`MTL_TRANSACTIONS_INTERFACE`](#mtl_transactions_interface) | Transaction import interface |
| [`MTL_TRANSACTION_TYPES`](#mtl_transaction_types) | Transaction types |
| [`MTL_TXN_SOURCE_TYPES`](#mtl_txn_source_types) | Transaction source types |
| [`MTL_TRANSACTION_REASONS`](#mtl_transaction_reasons) | Transaction reasons |
| [`MTL_TRANSACTION_ACCOUNTS`](#mtl_transaction_accounts) | Accounting entries of material transactions |
| [`MTL_TRANSACTION_LOT_NUMBERS`](#mtl_transaction_lot_numbers) | Lot lines of a transaction |
| [`MTL_UNIT_TRANSACTIONS`](#mtl_unit_transactions) | Serial numbers of a transaction |
| [`MTL_ONHAND_QUANTITIES_DETAIL`](#mtl_onhand_quantities_detail) | On-hand quantities |
| [`MTL_ONHAND_QUANTITIES`](#mtl_onhand_quantities) | On-hand quantities (older name, view) |
| [`MTL_LOT_NUMBERS`](#mtl_lot_numbers) | Lots |
| [`MTL_SERIAL_NUMBERS`](#mtl_serial_numbers) | Serial numbers |
| [`MTL_RESERVATIONS`](#mtl_reservations) | Stock reservations |
| [`MTL_DEMAND`](#mtl_demand) | Older demand and reservation records |
| [`MTL_TXN_REQUEST_HEADERS`](#mtl_txn_request_headers) | Move order headers |
| [`MTL_TXN_REQUEST_LINES`](#mtl_txn_request_lines) | Move order lines |
| [`MTL_SALES_ORDERS`](#mtl_sales_orders) | Sales order identifiers used in inventory |
| [`MTL_GENERIC_DISPOSITIONS`](#mtl_generic_dispositions) | Account aliases |
| [`MTL_CYCLE_COUNT_HEADERS`](#mtl_cycle_count_headers) | Cycle count definitions |
| [`MTL_CYCLE_COUNT_ENTRIES`](#mtl_cycle_count_entries) | Cycle count entries |
| [`MTL_PHYSICAL_INVENTORIES`](#mtl_physical_inventories) | Physical inventories |
| [`MTL_PHYSICAL_INVENTORY_TAGS`](#mtl_physical_inventory_tags) | Physical inventory tags |
| [`MTL_PHYSICAL_ADJUSTMENTS`](#mtl_physical_adjustments) | Physical inventory adjustments |
| [`MTL_ABC_CLASSES`](#mtl_abc_classes) | ABC classes |
| [`MTL_ABC_ASSIGNMENTS`](#mtl_abc_assignments) | ABC class assignments of items |
| [`MTL_SAFETY_STOCKS`](#mtl_safety_stocks) | Safety stocks |
| [`MTL_INTERORG_PARAMETERS`](#mtl_interorg_parameters) | Shipping network between organizations |
| [`WMS_LICENSE_PLATE_NUMBERS`](#wms_license_plate_numbers) | License plate numbers (LPN) |
| [`CSI_ITEM_INSTANCES`](#csi_item_instances) | Item instances (installed base) |

## MTL_MATERIAL_TRANSACTIONS

Material transactions

> Fields seen in queries, without a description: `OWNING_TP_TYPE`, `PLANNING_ORGANIZATION_ID`, `SECONDARY_UOM_CODE`, `STOCK_IN_12M`, `STOCK_IN_24M`, `STOCK_IN_36M`, `STOCK_IN_3M`, `STOCK_IN_6M`, `STOCK_MVMT_12M`, `STOCK_MVMT_24M`, `STOCK_MVMT_36M`, `STOCK_MVMT_3M`, `STOCK_MVMT_6M`, `STOCK_OUT_12M`, `STOCK_OUT_24M`, `STOCK_OUT_36M`, `STOCK_OUT_3M`, `STOCK_OUT_6M`, `TO_PROJECT_ID`, `TO_TASK_ID`

**Primary key:** `TRANSACTION_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `TRANSACTION_ID` | NUMBER |  | Transaction |
| `ORGANIZATION_ID` | NUMBER |  | Organization |
| `TRANSACTION_DATE` | DATE |  | Transaction date |
| `INVENTORY_ITEM_ID` | NUMBER |  | Inventory item ID |
| `TRANSACTION_TYPE_ID` | NUMBER |  | Transaction type |
| `PRIMARY_QUANTITY` | NUMBER |  | Quantity (primary unit) |
| `TRANSACTION_SOURCE_ID` | NUMBER |  | Transaction source |
| `TRANSACTION_QUANTITY` | NUMBER |  | Transaction quantity |
| `TRANSACTION_SOURCE_TYPE_ID` | NUMBER |  | Transaction source type (1 purchase order, 2 sales order, 5 job, 6 account alias, 8 internal order, 13 inventory) |
| `SUBINVENTORY_CODE` | VARCHAR2 |  | Subinventory code |
| `TRANSACTION_ACTION_ID` | NUMBER |  | Transaction action (1 issue, 2 subinventory transfer, 3 direct organization transfer, 21 intransit shipment, 27 receipt) |
| `RCV_TRANSACTION_ID` | NUMBER |  | Receiving transaction |
| `TRANSACTION_UOM` | VARCHAR2 |  | Transaction unit |
| `ACTUAL_COST` | NUMBER |  | Actual cost |
| `TRANSACTION_SOURCE_NAME` | VARCHAR2 |  | Transaction source name |
| `TRX_SOURCE_LINE_ID` | NUMBER |  | Transaction source line |
| `TRANSFER_ORGANIZATION_ID` | NUMBER |  | Transfer organization |
| `TRANSACTION_REFERENCE` | VARCHAR2 |  | Transaction reference |
| `TRANSFER_SUBINVENTORY` | VARCHAR2 |  | Transfer subinventory |
| `TRANSFER_TRANSACTION_ID` | NUMBER |  | Transfer transaction |
| `ACCT_PERIOD_ID` | NUMBER |  | Account period |
| `COSTED_FLAG` | VARCHAR2 |  | Is it costed? (N no, E error, null yes) |
| `TRANSACTION_COST` | NUMBER |  | Transaction cost |
| `REASON_ID` | NUMBER |  | Reason |
| `FOB_POINT` | VARCHAR2 |  | FOB point |
| `OPERATION_SEQ_NUM` | NUMBER |  | Operation sequence number |
| `QUANTITY_ADJUSTED` | NUMBER |  | Quantity adjusted |
| `SHIPMENT_NUMBER` | NUMBER |  | Shipment number |
| `SOURCE_CODE` | VARCHAR2 |  | Source code |
| `PARENT_TRANSACTION_ID` | NUMBER |  | Parent transaction |
| `PROJECT_ID` | NUMBER |  | Project |
| `TASK_ID` | NUMBER |  | Task |
| `COST_GROUP_ID` | NUMBER |  | Cost group |
| `LOCATOR_ID` | NUMBER |  | Locator |
| `COST_UPDATE_ID` | NUMBER |  | Cost update |
| `DISTRIBUTION_ACCOUNT_ID` | NUMBER |  | Distribution account |
| `NEW_COST` | NUMBER |  | New cost |
| `SOURCE_LINE_ID` | NUMBER |  | Source line |
| `SOURCE_PROJECT_ID` | NUMBER |  | Source project |
| `CURRENCY_CONVERSION_RATE` | NUMBER |  | Currency conversion rate |
| `ERROR_CODE` | VARCHAR2 |  | Error code |
| `PM_COST_COLLECTED` | VARCHAR2 |  | Source product cost collected |
| `REVISION` | VARCHAR2 |  | Revision |
| `SOURCE_TASK_ID` | NUMBER |  | Source task |
| `TRANSFER_COST_GROUP_ID` | NUMBER |  | Transfer cost group |
| `CURRENCY_CODE` | VARCHAR2 |  | Currency |
| `ERROR_EXPLANATION` | VARCHAR2 |  | Error explanation |
| `LOGICAL_TRANSACTION` | NUMBER |  | Logical transaction |
| `OWNING_ORGANIZATION_ID` | NUMBER |  | Owning organization |
| `PICKING_LINE_ID` | NUMBER |  | Picking line |
| `PRIOR_COST` | NUMBER |  | Prior cost |
| `TRANSACTION_SET_ID` | NUMBER |  | Transaction set |
| `LPN_ID` | NUMBER |  | LPN |
| `MOVE_ORDER_LINE_ID` | NUMBER |  | Move order line |
| `MOVE_TRANSACTION_ID` | NUMBER |  | Move transaction |
| `REQUEST_ID` | NUMBER |  | Request |
| `SECONDARY_TRANSACTION_QUANTITY` | NUMBER |  | Secondary transaction quantity |
| `CREATED_BY` | NUMBER |  | Created by |
| `CREATION_DATE` | DATE |  | Creation date |
| `LAST_UPDATE_DATE` | DATE |  | Last update date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `INVENTORY_ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | matches INVENTORY_ITEM_ID |
| `TRANSACTION_TYPE_ID` | [`MTL_TRANSACTION_TYPES`](#mtl_transaction_types) | matches TRANSACTION_TYPE_ID |
| `TRANSACTION_SOURCE_TYPE_ID` | [`MTL_TXN_SOURCE_TYPES`](#mtl_txn_source_types) | matches TRANSACTION_SOURCE_TYPE_ID |
| `RCV_TRANSACTION_ID` | [`RCV_TRANSACTIONS`](10-satinalma.md#rcv_transactions) | matches TRANSACTION_ID |
| `TRX_SOURCE_LINE_ID` | [`OE_ORDER_LINES_ALL`](11-siparis.md#oe_order_lines_all) | matches LINE_ID |
| `TRANSFER_ORGANIZATION_ID` | [`MTL_PARAMETERS`](13-stok-tanim.md#mtl_parameters) | matches ORGANIZATION_ID |
| `REASON_ID` | [`MTL_TRANSACTION_REASONS`](#mtl_transaction_reasons) | matches REASON_ID |
| `PROJECT_ID` | [`PA_PROJECTS_ALL`](19-proje.md#pa_projects_all) | matches PROJECT_ID |
| `TASK_ID` | [`PA_TASKS`](19-proje.md#pa_tasks) | matches TASK_ID |
| `COST_GROUP_ID` | [`CST_COST_GROUPS`](15-maliyet.md#cst_cost_groups) | matches COST_GROUP_ID |
| `LOCATOR_ID` | [`MTL_ITEM_LOCATIONS`](13-stok-tanim.md#mtl_item_locations) | matches INVENTORY_LOCATION_ID |
| `COST_UPDATE_ID` | [`CST_COST_UPDATES`](15-maliyet.md#cst_cost_updates) | matches COST_UPDATE_ID |
| `DISTRIBUTION_ACCOUNT_ID` | [`GL_CODE_COMBINATIONS`](01-genel-muhasebe.md#gl_code_combinations) | matches CODE_COMBINATION_ID |
| `CURRENCY_CODE` | [`FND_CURRENCIES`](21-kurulus.md#fnd_currencies) | matches CURRENCY_CODE |
| `LPN_ID` | [`WMS_LICENSE_PLATE_NUMBERS`](#wms_license_plate_numbers) | matches LPN_ID |

## MTL_MATERIAL_TRANSACTIONS_TEMP

Pending material transactions

**Primary key:** `TRANSACTION_TEMP_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `TRANSACTION_TEMP_ID` | NUMBER |  | Pending transaction record |
| `ORGANIZATION_ID` | NUMBER |  | Organization |
| `MOVE_ORDER_LINE_ID` | NUMBER |  | Move order line |
| `TRANSACTION_DATE` | DATE |  | Transaction date |
| `TRANSACTION_SOURCE_TYPE_ID` | NUMBER |  | Transaction source type (1 purchase order, 2 sales order, 5 job, 6 account alias, 8 internal order, 13 inventory) |
| `PICK_SLIP_NUMBER` | NUMBER |  | Pick slip number |
| `TRANSACTION_SOURCE_ID` | NUMBER |  | Transaction source |
| `TRANSFER_LPN_ID` | NUMBER |  | Transfer license plate |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `TRANSACTION_SOURCE_TYPE_ID` | [`MTL_TXN_SOURCE_TYPES`](#mtl_txn_source_types) | matches TRANSACTION_SOURCE_TYPE_ID |

## MTL_TRANSACTIONS_INTERFACE

Transaction import interface

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ORGANIZATION_ID` | NUMBER |  | Organization |
| `PROCESS_FLAG` | VARCHAR2 |  | Process status (import) |
| `TRANSACTION_DATE` | DATE |  | Transaction date |
| `TRANSACTION_INTERFACE_ID` | NUMBER |  | Transaction interface record |
| `TRANSACTION_SOURCE_ID` | NUMBER |  | Transaction source |
| `TRANSACTION_SOURCE_TYPE_ID` | NUMBER |  | Transaction source type (1 purchase order, 2 sales order, 5 job, 6 account alias, 8 internal order, 13 inventory) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `TRANSACTION_SOURCE_TYPE_ID` | [`MTL_TXN_SOURCE_TYPES`](#mtl_txn_source_types) | matches TRANSACTION_SOURCE_TYPE_ID |

## MTL_TRANSACTION_TYPES

Transaction types

**Primary key:** `TRANSACTION_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `TRANSACTION_TYPE_ID` | NUMBER |  | Transaction type |
| `TRANSACTION_TYPE_NAME` | VARCHAR2 |  | Transaction type name |
| `TRANSACTION_SOURCE_TYPE_ID` | NUMBER |  | Transaction source type (1 purchase order, 2 sales order, 5 job, 6 account alias, 8 internal order, 13 inventory) |
| `DESCRIPTION` | VARCHAR2 |  | Description |
| `TRANSACTION_ACTION_ID` | NUMBER |  | Transaction action (1 issue, 2 subinventory transfer, 3 direct organization transfer, 21 intransit shipment, 27 receipt) |
| `DISABLE_DATE` | DATE |  | Disable date * |
| `USER_DEFINED_FLAG` | VARCHAR2 |  | Is it user-defined? * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `TRANSACTION_SOURCE_TYPE_ID` | [`MTL_TXN_SOURCE_TYPES`](#mtl_txn_source_types) | matches TRANSACTION_SOURCE_TYPE_ID |

## MTL_TXN_SOURCE_TYPES

Transaction source types

**Primary key:** `TRANSACTION_SOURCE_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `TRANSACTION_SOURCE_TYPE_ID` | NUMBER |  | Transaction source type (1 purchase order, 2 sales order, 5 job, 6 account alias, 8 internal order, 13 inventory) |
| `TRANSACTION_SOURCE_TYPE_NAME` | VARCHAR2 |  | Transaction source type name |
| `DESCRIPTION` | VARCHAR2 |  | Description |
| `DISABLE_DATE` | DATE |  | Disable date * |
| `USER_DEFINED_FLAG` | VARCHAR2 |  | Is it user-defined? * |

## MTL_TRANSACTION_REASONS

Transaction reasons

**Primary key:** `REASON_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `REASON_ID` | NUMBER |  | Reason |
| `REASON_NAME` | VARCHAR2 |  | Reason name |
| `DESCRIPTION` | VARCHAR2 |  | Description |
| `DISABLE_DATE` | DATE |  | Disable date * |

## MTL_TRANSACTION_ACCOUNTS

Accounting entries of material transactions

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `TRANSACTION_ID` | NUMBER |  | Transaction |
| `INV_SUB_LEDGER_ID` | NUMBER |  | Inventory sub ledger |
| `ACCOUNTING_LINE_TYPE` | NUMBER |  | Accounting line type |
| `REFERENCE_ACCOUNT` | NUMBER |  | Offset account |
| `BASE_TRANSACTION_VALUE` | NUMBER |  | Transaction value (ledger currency) |
| `ORGANIZATION_ID` | NUMBER |  | Organization |
| `TRANSACTION_DATE` | DATE |  | Transaction date |
| `PRIMARY_QUANTITY` | NUMBER |  | Quantity (primary unit) |
| `TRANSACTION_SOURCE_TYPE_ID` | NUMBER |  | Transaction source type (1 purchase order, 2 sales order, 5 job, 6 account alias, 8 internal order, 13 inventory) |
| `COST_ELEMENT_ID` | NUMBER |  | Cost element |
| `INVENTORY_ITEM_ID` | NUMBER |  | Inventory item ID |
| `TRANSACTION_SOURCE_ID` | NUMBER |  | Transaction source |
| `RATE_OR_AMOUNT` | VARCHAR2 |  | Rate or amount |
| `RESOURCE_ID` | NUMBER |  | Resource (person, machine or labour) |
| `BASIS_TYPE` | VARCHAR2 |  | Basis type (item, lot) |
| `CURRENCY_CONVERSION_RATE` | NUMBER |  | Currency conversion rate |
| `CREATION_DATE` | DATE |  | Creation date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `TRANSACTION_ID` | [`MTL_MATERIAL_TRANSACTIONS`](#mtl_material_transactions) | matches TRANSACTION_ID |
| `REFERENCE_ACCOUNT` | [`GL_CODE_COMBINATIONS`](01-genel-muhasebe.md#gl_code_combinations) | matches CODE_COMBINATION_ID |
| `TRANSACTION_SOURCE_TYPE_ID` | [`MTL_TXN_SOURCE_TYPES`](#mtl_txn_source_types) | matches TRANSACTION_SOURCE_TYPE_ID |
| `COST_ELEMENT_ID` | [`CST_COST_ELEMENTS`](15-maliyet.md#cst_cost_elements) | matches COST_ELEMENT_ID |
| `INVENTORY_ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | matches INVENTORY_ITEM_ID |

## MTL_TRANSACTION_LOT_NUMBERS

Lot lines of a transaction

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOT_NUMBER` | VARCHAR2 |  | Lot number |
| `TRANSACTION_ID` | NUMBER |  | Transaction |
| `SERIAL_TRANSACTION_ID` | NUMBER |  | Serial transaction |
| `PRIMARY_QUANTITY` | NUMBER |  | Quantity (primary unit) |
| `INVENTORY_ITEM_ID` | NUMBER |  | Inventory item ID |
| `TRANSACTION_QUANTITY` | NUMBER |  | Transaction quantity |
| `ORGANIZATION_ID` | NUMBER |  | Organization |
| `GRADE_CODE` | VARCHAR2 |  | Grade code |
| `SECONDARY_TRANSACTION_QUANTITY` | NUMBER |  | Secondary transaction quantity |
| `TRANSACTION_DATE` | DATE |  | Transaction date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `TRANSACTION_ID` | [`MTL_MATERIAL_TRANSACTIONS`](#mtl_material_transactions) | matches TRANSACTION_ID |
| `INVENTORY_ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | matches INVENTORY_ITEM_ID |

## MTL_UNIT_TRANSACTIONS

Serial numbers of a transaction

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `SERIAL_NUMBER` | VARCHAR2 |  | Serial number |
| `TRANSACTION_ID` | NUMBER |  | Transaction |
| `TRANSACTION_DATE` | DATE |  | Transaction date * |
| `INVENTORY_ITEM_ID` | NUMBER |  | Inventory item ID * |
| `ORGANIZATION_ID` | NUMBER |  | Organization * |
| `SUBINVENTORY_CODE` | VARCHAR2 |  | Subinventory code * |
| `LOCATOR_ID` | NUMBER |  | Locator * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `TRANSACTION_ID` | [`MTL_MATERIAL_TRANSACTIONS`](#mtl_material_transactions) | matches TRANSACTION_ID |
| `INVENTORY_ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | matches INVENTORY_ITEM_ID |
| `LOCATOR_ID` | [`MTL_ITEM_LOCATIONS`](13-stok-tanim.md#mtl_item_locations) | matches INVENTORY_LOCATION_ID |

## MTL_ONHAND_QUANTITIES_DETAIL

On-hand quantities

> Fields seen in queries, without a description: `ORIG_DATE_RECEIVED`, `OWNING_TP_TYPE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ORGANIZATION_ID` | NUMBER |  | Organization |
| `INVENTORY_ITEM_ID` | NUMBER |  | Inventory item ID |
| `PRIMARY_TRANSACTION_QUANTITY` | NUMBER |  | Transaction quantity (primary unit) |
| `SUBINVENTORY_CODE` | VARCHAR2 |  | Subinventory code |
| `LOT_NUMBER` | VARCHAR2 |  | Lot number |
| `LOCATOR_ID` | NUMBER |  | Locator |
| `IS_CONSIGNED` | VARCHAR2 |  | Is it consigned stock? |
| `LPN_ID` | NUMBER |  | LPN |
| `REVISION` | VARCHAR2 |  | Revision |
| `COST_GROUP_ID` | NUMBER |  | Cost group |
| `TRANSACTION_QUANTITY` | NUMBER |  | Transaction quantity |
| `OWNING_ORGANIZATION_ID` | NUMBER |  | Owning organization |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `INVENTORY_ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | matches INVENTORY_ITEM_ID |
| `LOCATOR_ID` | [`MTL_ITEM_LOCATIONS`](13-stok-tanim.md#mtl_item_locations) | matches INVENTORY_LOCATION_ID |
| `LPN_ID` | [`WMS_LICENSE_PLATE_NUMBERS`](#wms_license_plate_numbers) | matches LPN_ID |
| `COST_GROUP_ID` | [`CST_COST_GROUPS`](15-maliyet.md#cst_cost_groups) | matches COST_GROUP_ID |

## MTL_ONHAND_QUANTITIES

On-hand quantities (older name, view)

> In release 12 the records are in `MTL_ONHAND_QUANTITIES_DETAIL`; this name is kept for backward compatibility.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ORGANIZATION_ID` | NUMBER |  | Organization |
| `INVENTORY_ITEM_ID` | NUMBER |  | Inventory item ID |
| `TRANSACTION_QUANTITY` | NUMBER |  | Transaction quantity |
| `LOCATOR_ID` | NUMBER |  | Locator |
| `SUBINVENTORY_CODE` | VARCHAR2 |  | Subinventory code |
| `DATE_RECEIVED` | DATE |  | Receipt date (used for age) * |
| `LOT_NUMBER` | VARCHAR2 |  | Lot number * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `INVENTORY_ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | matches INVENTORY_ITEM_ID |
| `LOCATOR_ID` | [`MTL_ITEM_LOCATIONS`](13-stok-tanim.md#mtl_item_locations) | matches INVENTORY_LOCATION_ID |

## MTL_LOT_NUMBERS

Lots

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `EXPIRATION_DATE` | DATE |  | Expiration date |
| `INVENTORY_ITEM_ID` | NUMBER |  | Inventory item ID |
| `LOT_NUMBER` | VARCHAR2 |  | Lot number |
| `ORGANIZATION_ID` | NUMBER |  | Organization |
| `STATUS_ID` | NUMBER |  | Status |
| `GRADE_CODE` | VARCHAR2 |  | Grade code |
| `ORIGINATION_DATE` | DATE |  | Lot origination date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `INVENTORY_ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | matches INVENTORY_ITEM_ID |

## MTL_SERIAL_NUMBERS

Serial numbers

> Fields seen in queries, without a description: `GROUP_MARK_ID`, `LAST_TXN_SOURCE_ID`, `LAST_TXN_SOURCE_TYPE_ID`, `LINE_MARK_ID`, `LOT_LINE_MARK_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `INVENTORY_ITEM_ID` | NUMBER |  | Inventory item ID |
| `SERIAL_NUMBER` | VARCHAR2 |  | Serial number |
| `CURRENT_ORGANIZATION_ID` | NUMBER |  | Current organization |
| `LOT_NUMBER` | VARCHAR2 |  | Lot number |
| `CURRENT_STATUS` | VARCHAR2 |  | Current status |
| `CURRENT_SUBINVENTORY_CODE` | VARCHAR2 |  | Current subinventory code |
| `LAST_TRANSACTION_ID` | NUMBER |  | Last transaction |
| `GEN_OBJECT_ID` | NUMBER |  | Gen object |
| `ORIGINAL_WIP_ENTITY_ID` | NUMBER |  | Original WIP entity |
| `RESERVATION_ID` | NUMBER |  | Reservation |
| `STATUS_ID` | NUMBER |  | Status |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `INVENTORY_ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | matches INVENTORY_ITEM_ID |
| `RESERVATION_ID` | [`MTL_RESERVATIONS`](#mtl_reservations) | matches RESERVATION_ID |

## MTL_RESERVATIONS

Stock reservations

**Primary key:** `RESERVATION_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `RESERVATION_ID` | NUMBER |  | Reservation * |
| `PRIMARY_RESERVATION_QUANTITY` | NUMBER |  | Reserved quantity (primary unit) |
| `DEMAND_SOURCE_HEADER_ID` | NUMBER |  | Demand source header |
| `INVENTORY_ITEM_ID` | NUMBER |  | Inventory item ID |
| `ORGANIZATION_ID` | NUMBER |  | Organization |
| `SUBINVENTORY_CODE` | VARCHAR2 |  | Subinventory code |
| `DEMAND_SOURCE_TYPE_ID` | NUMBER |  | Demand source type * |
| `DEMAND_SOURCE_LINE_ID` | NUMBER |  | Demand source line * |
| `SUPPLY_SOURCE_TYPE_ID` | NUMBER |  | Supply source type * |
| `LOT_NUMBER` | VARCHAR2 |  | Lot number * |
| `LOCATOR_ID` | NUMBER |  | Locator * |
| `RESERVATION_QUANTITY` | NUMBER |  | Reserved quantity * |
| `RESERVATION_UOM_CODE` | VARCHAR2 |  | Unit of the reservation * |
| `REQUIREMENT_DATE` | DATE |  | Requirement date * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `INVENTORY_ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | matches INVENTORY_ITEM_ID |
| `DEMAND_SOURCE_TYPE_ID` | [`MTL_TXN_SOURCE_TYPES`](#mtl_txn_source_types) | matches TRANSACTION_SOURCE_TYPE_ID |
| `LOCATOR_ID` | [`MTL_ITEM_LOCATIONS`](13-stok-tanim.md#mtl_item_locations) | matches INVENTORY_LOCATION_ID |

## MTL_DEMAND

Older demand and reservation records

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DEMAND_ID` | NUMBER |  | Demand * |
| `ORGANIZATION_ID` | NUMBER |  | Organization * |
| `INVENTORY_ITEM_ID` | NUMBER |  | Inventory item ID * |
| `DEMAND_SOURCE_TYPE` | VARCHAR2 |  | Demand source type (older) * |
| `DEMAND_SOURCE_HEADER_ID` | NUMBER |  | Demand source header * |
| `DEMAND_SOURCE_LINE` | VARCHAR2 |  | Demand source line (older) * |
| `REQUIREMENT_DATE` | DATE |  | Requirement date * |
| `LINE_ITEM_QUANTITY` | NUMBER |  | Demand quantity of the line * |
| `COMPLETED_QUANTITY` | NUMBER |  | Completed quantity * |
| `RESERVATION_QUANTITY` | NUMBER |  | Reserved quantity * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `INVENTORY_ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | matches INVENTORY_ITEM_ID |

## MTL_TXN_REQUEST_HEADERS

Move order headers

**Primary key:** `HEADER_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `HEADER_ID` | NUMBER |  | Move order ID |
| `REQUEST_NUMBER` | VARCHAR2 |  | Request number |
| `DESCRIPTION` | VARCHAR2 |  | Description |
| `MOVE_ORDER_TYPE` | VARCHAR2 |  | Move order type |
| `HEADER_STATUS` | VARCHAR2 |  | Header status |
| `ORGANIZATION_ID` | NUMBER |  | Organization |
| `CREATED_BY` | NUMBER |  | Created by |

## MTL_TXN_REQUEST_LINES

Move order lines

> Fields seen in queries, without a description: `FROM_LOCATOR_ID`, `TO_ACCOUNT_ID`, `TO_LOCATOR_ID`, `TXN_SOURCE_LINE_ID`

**Primary key:** `LINE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LINE_ID` | NUMBER |  | Line |
| `HEADER_ID` | NUMBER |  | Header |
| `QUANTITY` | NUMBER |  | Quantity |
| `FROM_SUBINVENTORY_CODE` | VARCHAR2 |  | From subinventory code |
| `LINE_NUMBER` | NUMBER |  | Line no. |
| `LOT_NUMBER` | VARCHAR2 |  | Lot number |
| `QUANTITY_DELIVERED` | NUMBER |  | Quantity delivered |
| `QUANTITY_DETAILED` | NUMBER |  | Quantity detailed |
| `SERIAL_NUMBER_END` | VARCHAR2 |  | Serial number end |
| `SERIAL_NUMBER_START` | VARCHAR2 |  | Serial number start |
| `TO_SUBINVENTORY_CODE` | VARCHAR2 |  | To subinventory code |
| `UOM_CODE` | VARCHAR2 |  | Unit code |
| `DATE_REQUIRED` | DATE |  | Date required |
| `INVENTORY_ITEM_ID` | NUMBER |  | Inventory item ID |
| `LINE_STATUS` | VARCHAR2 |  | Line status |
| `ORGANIZATION_ID` | NUMBER |  | Organization |
| `PICK_SLIP_NUMBER` | NUMBER |  | Pick slip number |
| `REASON_ID` | NUMBER |  | Reason |
| `REFERENCE` | VARCHAR2 |  | Reference |
| `REVISION` | VARCHAR2 |  | Revision |
| `TRANSACTION_TYPE_ID` | NUMBER |  | Transaction type |
| `CREATION_DATE` | DATE |  | Creation date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `HEADER_ID` | [`MTL_TXN_REQUEST_HEADERS`](#mtl_txn_request_headers) | matches HEADER_ID |
| `INVENTORY_ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | matches INVENTORY_ITEM_ID |
| `REASON_ID` | [`MTL_TRANSACTION_REASONS`](#mtl_transaction_reasons) | matches REASON_ID |
| `TRANSACTION_TYPE_ID` | [`MTL_TRANSACTION_TYPES`](#mtl_transaction_types) | matches TRANSACTION_TYPE_ID |

## MTL_SALES_ORDERS

Sales order identifiers used in inventory

**Primary key:** `SALES_ORDER_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `SALES_ORDER_ID` | NUMBER |  | Sales order (ID in inventory) |
| `ENABLED_FLAG` | VARCHAR2 |  | Enabled flag * |
| `SEGMENT1` | VARCHAR2 |  | Number of the sales order |
| `SEGMENT2` | VARCHAR2 |  | Type of the sales order |
| `SEGMENT3` | VARCHAR2 |  | Source of the order |

## MTL_GENERIC_DISPOSITIONS

Account aliases

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DISPOSITION_ID` | NUMBER |  | Account alias |
| `ORGANIZATION_ID` | NUMBER |  | Organization |
| `DESCRIPTION` | VARCHAR2 |  | Description * |
| `DISTRIBUTION_ACCOUNT` | NUMBER |  | Account behind the alias * |
| `EFFECTIVE_DATE` | DATE |  | Effective date * |
| `DISABLE_DATE` | DATE |  | Disable date * |
| `ENABLED_FLAG` | VARCHAR2 |  | Enabled flag * |
| `SEGMENT1` | VARCHAR2 |  | Alias name |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DISTRIBUTION_ACCOUNT` | [`GL_CODE_COMBINATIONS`](01-genel-muhasebe.md#gl_code_combinations) | matches CODE_COMBINATION_ID |

## MTL_CYCLE_COUNT_HEADERS

Cycle count definitions

**Primary key:** `CYCLE_COUNT_HEADER_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CYCLE_COUNT_HEADER_ID` | NUMBER |  | Cycle count header |
| `CYCLE_COUNT_HEADER_NAME` | VARCHAR2 |  | Cycle count header name |
| `ORGANIZATION_ID` | NUMBER |  | Organization |
| `DISABLE_DATE` | DATE |  | Disable date |
| `CONTAINER_ENABLED_FLAG` | VARCHAR2 |  | Count license plates (LPN)? |
| `DESCRIPTION` | VARCHAR2 |  | Description * |
| `INVENTORY_ADJUSTMENT_ACCOUNT` | NUMBER |  | Inventory adjustment account * |

## MTL_CYCLE_COUNT_ENTRIES

Cycle count entries

> Fields seen in queries, without a description: `COUNT_DUE_DATE`, `COUNT_LIST_SEQUENCE`, `COUNT_QUANTITY_CURRENT`, `COUNT_QUANTITY_FIRST`, `COUNT_UOM_CURRENT`, `ITEM_UNIT_COST`, `NEG_ADJUSTMENT_QUANTITY`, `SERIAL_DETAIL`

**Primary key:** `CYCLE_COUNT_ENTRY_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CYCLE_COUNT_ENTRY_ID` | NUMBER |  | Cycle count entry |
| `CYCLE_COUNT_HEADER_ID` | NUMBER |  | Cycle count header |
| `ENTRY_STATUS_CODE` | VARCHAR2 |  | Entry status |
| `INVENTORY_ITEM_ID` | NUMBER |  | Inventory item ID |
| `LOCATOR_ID` | NUMBER |  | Locator |
| `ORGANIZATION_ID` | NUMBER |  | Organization |
| `SUBINVENTORY` | VARCHAR2 |  | Subinventory |
| `LOT_NUMBER` | VARCHAR2 |  | Lot number |
| `REVISION` | VARCHAR2 |  | Revision |
| `COST_GROUP_ID` | NUMBER |  | Cost group |
| `COUNT_DATE_CURRENT` | DATE |  | Current count date |
| `OUTERMOST_LPN_ID` | NUMBER |  | Outermost LPN |
| `PARENT_LPN_ID` | NUMBER |  | Parent LPN |
| `COUNT_TYPE_CODE` | VARCHAR2 |  | Count type |
| `SERIAL_NUMBER` | VARCHAR2 |  | Serial number |
| `ADJUSTMENT_QUANTITY` | NUMBER |  | Adjustment quantity |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CYCLE_COUNT_HEADER_ID` | [`MTL_CYCLE_COUNT_HEADERS`](#mtl_cycle_count_headers) | matches CYCLE_COUNT_HEADER_ID |
| `INVENTORY_ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | matches INVENTORY_ITEM_ID |
| `LOCATOR_ID` | [`MTL_ITEM_LOCATIONS`](13-stok-tanim.md#mtl_item_locations) | matches INVENTORY_LOCATION_ID |
| `COST_GROUP_ID` | [`CST_COST_GROUPS`](15-maliyet.md#cst_cost_groups) | matches COST_GROUP_ID |
| `PARENT_LPN_ID` | [`WMS_LICENSE_PLATE_NUMBERS`](#wms_license_plate_numbers) | matches LPN_ID |

## MTL_PHYSICAL_INVENTORIES

Physical inventories

**Primary key:** `PHYSICAL_INVENTORY_ID, ORGANIZATION_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PHYSICAL_INVENTORY_ID` | NUMBER |  | Physical inventory |
| `ORGANIZATION_ID` | NUMBER |  | Organization |
| `PHYSICAL_INVENTORY_NAME` | VARCHAR2 |  | Physical inventory name |
| `DESCRIPTION` | VARCHAR2 |  | Description * |
| `PHYSICAL_INVENTORY_DATE` | DATE |  | Physical inventory date * |
| `LAST_ADJUSTMENT_DATE` | DATE |  | Last adjustment date * |
| `FREEZE_DATE` | DATE |  | Date the quantities were frozen * |

## MTL_PHYSICAL_INVENTORY_TAGS

Physical inventory tags

> Fields seen in queries, without a description: `SERIAL_NUM`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ADJUSTMENT_ID` | NUMBER |  | Adjustment |
| `COST_GROUP_ID` | NUMBER |  | Cost group |
| `INVENTORY_ITEM_ID` | NUMBER |  | Inventory item ID |
| `LOCATOR_ID` | NUMBER |  | Locator |
| `LOT_NUMBER` | VARCHAR2 |  | Lot number |
| `ORGANIZATION_ID` | NUMBER |  | Organization |
| `OUTERMOST_LPN_ID` | NUMBER |  | Outermost LPN |
| `PARENT_LPN_ID` | NUMBER |  | Parent LPN |
| `PHYSICAL_INVENTORY_ID` | NUMBER |  | Physical inventory |
| `REVISION` | VARCHAR2 |  | Revision |
| `SUBINVENTORY` | VARCHAR2 |  | Subinventory |
| `TAG_NUMBER` | VARCHAR2 |  | Tag number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `COST_GROUP_ID` | [`CST_COST_GROUPS`](15-maliyet.md#cst_cost_groups) | matches COST_GROUP_ID |
| `INVENTORY_ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | matches INVENTORY_ITEM_ID |
| `LOCATOR_ID` | [`MTL_ITEM_LOCATIONS`](13-stok-tanim.md#mtl_item_locations) | matches INVENTORY_LOCATION_ID |
| `PARENT_LPN_ID` | [`WMS_LICENSE_PLATE_NUMBERS`](#wms_license_plate_numbers) | matches LPN_ID |

## MTL_PHYSICAL_ADJUSTMENTS

Physical inventory adjustments

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `INVENTORY_ITEM_ID` | NUMBER |  | Inventory item ID |
| `ORGANIZATION_ID` | NUMBER |  | Organization |
| `PHYSICAL_INVENTORY_ID` | NUMBER |  | Physical inventory |
| `ADJUSTMENT_ID` | NUMBER |  | Adjustment |
| `APPROVAL_STATUS` | VARCHAR2 |  | Approval status of the adjustment |
| `SUBINVENTORY_NAME` | VARCHAR2 |  | Counted subinventory * |
| `SYSTEM_QUANTITY` | NUMBER |  | System quantity * |
| `COUNT_QUANTITY` | NUMBER |  | Counted quantity * |
| `ADJUSTMENT_QUANTITY` | NUMBER |  | Adjustment quantity * |
| `ACTUAL_COST` | NUMBER |  | Actual cost * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `INVENTORY_ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | matches INVENTORY_ITEM_ID |

## MTL_ABC_CLASSES

ABC classes

**Primary key:** `ABC_CLASS_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ABC_CLASS_ID` | NUMBER |  | ABC class |
| `ABC_CLASS_NAME` | VARCHAR2 |  | ABC class name |
| `ORGANIZATION_ID` | NUMBER |  | Organization |
| `DESCRIPTION` | VARCHAR2 |  | Description * |
| `DISABLE_DATE` | DATE |  | Disable date * |

## MTL_ABC_ASSIGNMENTS

ABC class assignments of items

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ABC_CLASS_ID` | NUMBER |  | ABC class |
| `ASSIGNMENT_GROUP_ID` | NUMBER |  | Assignment group |
| `INVENTORY_ITEM_ID` | NUMBER |  | Inventory item ID |
| `SEQUENCE_NUMBER` | NUMBER |  | Sequence (leg) * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ABC_CLASS_ID` | [`MTL_ABC_CLASSES`](#mtl_abc_classes) | matches ABC_CLASS_ID |
| `INVENTORY_ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | matches INVENTORY_ITEM_ID |

## MTL_SAFETY_STOCKS

Safety stocks

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `EFFECTIVITY_DATE` | DATE |  | Effectivity date |
| `INVENTORY_ITEM_ID` | NUMBER |  | Inventory item ID |
| `ORGANIZATION_ID` | NUMBER |  | Organization |
| `SAFETY_STOCK_QUANTITY` | NUMBER |  | Safety stock quantity |
| `FORECAST_DESIGNATOR` | VARCHAR2 |  | Forecast designator |
| `PROJECT_ID` | NUMBER |  | Project |
| `SAFETY_STOCK_CODE` | VARCHAR2 |  | Safety stock method |
| `SAFETY_STOCK_PERCENT` | NUMBER |  | Safety stock percentage |
| `SERVICE_LEVEL` | VARCHAR2 |  | Service level |
| `TASK_ID` | NUMBER |  | Task |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `INVENTORY_ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | matches INVENTORY_ITEM_ID |
| `PROJECT_ID` | [`PA_PROJECTS_ALL`](19-proje.md#pa_projects_all) | matches PROJECT_ID |
| `TASK_ID` | [`PA_TASKS`](19-proje.md#pa_tasks) | matches TASK_ID |

## MTL_INTERORG_PARAMETERS

Shipping network between organizations

> Fields seen in queries, without a description: `ELEMENTAL_VISIBILITY_ENABLED`, `MANUAL_RECEIPT_EXPENSE`, `MATL_INTERORG_TRANSFER_CODE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `FROM_ORGANIZATION_ID` | NUMBER |  | From organization |
| `TO_ORGANIZATION_ID` | NUMBER |  | To organization |
| `FOB_POINT` | VARCHAR2 |  | FOB point |
| `INTRANSIT_INV_ACCOUNT` | NUMBER |  | In-transit inventory account |
| `INTRANSIT_TYPE` | VARCHAR2 |  | In-transit type |
| `INTERNAL_ORDER_REQUIRED_FLAG` | VARCHAR2 |  | Is an internal order required? |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `FROM_ORGANIZATION_ID` | [`MTL_PARAMETERS`](13-stok-tanim.md#mtl_parameters) | matches ORGANIZATION_ID |
| `TO_ORGANIZATION_ID` | [`MTL_PARAMETERS`](13-stok-tanim.md#mtl_parameters) | matches ORGANIZATION_ID |

## WMS_LICENSE_PLATE_NUMBERS

License plate numbers (LPN)

**Primary key:** `LPN_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LPN_ID` | NUMBER |  | LPN |
| `LICENSE_PLATE_NUMBER` | VARCHAR2 |  | License plate number |
| `PARENT_LPN_ID` | NUMBER |  | Parent LPN * |
| `ORGANIZATION_ID` | NUMBER |  | Organization * |
| `SUBINVENTORY_CODE` | VARCHAR2 |  | Subinventory code * |
| `LOCATOR_ID` | NUMBER |  | Locator * |
| `LPN_CONTEXT` | NUMBER |  | State of the license plate * |
| `INVENTORY_ITEM_ID` | NUMBER |  | Inventory item ID * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PARENT_LPN_ID` | [`WMS_LICENSE_PLATE_NUMBERS`](#wms_license_plate_numbers) | matches LPN_ID (same table) |
| `LOCATOR_ID` | [`MTL_ITEM_LOCATIONS`](13-stok-tanim.md#mtl_item_locations) | matches INVENTORY_LOCATION_ID |
| `INVENTORY_ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | matches INVENTORY_ITEM_ID |

## CSI_ITEM_INSTANCES

Item instances (installed base)

> Fields seen in queries, without a description: `INSTALL_LOCATION_ID`, `INV_MASTER_ORGANIZATION_ID`, `INV_ORGANIZATION_ID`, `INV_SUBINVENTORY_NAME`

**Primary key:** `INSTANCE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `INSTANCE_ID` | NUMBER |  | Instance |
| `INSTANCE_NUMBER` | VARCHAR2 |  | Instance number |
| `INVENTORY_ITEM_ID` | NUMBER |  | Inventory item ID |
| `LAST_VLD_ORGANIZATION_ID` | NUMBER |  | Last validating organization |
| `SERIAL_NUMBER` | VARCHAR2 |  | Serial number |
| `ACTIVE_END_DATE` | DATE |  | Active end date |
| `ACTIVE_START_DATE` | DATE |  | Active start date |
| `INSTANCE_DESCRIPTION` | VARCHAR2 |  | Instance description |
| `INSTANCE_STATUS_ID` | NUMBER |  | Instance status |
| `LOCATION_TYPE_CODE` | VARCHAR2 |  | Location type |
| `OWNER_PARTY_ID` | NUMBER |  | Owner party |
| `CATEGORY_ID` | NUMBER |  | Category |
| `LOCATION_ID` | NUMBER |  | Location |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `INVENTORY_ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | matches INVENTORY_ITEM_ID |
