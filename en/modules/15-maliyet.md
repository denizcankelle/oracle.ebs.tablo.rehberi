# Cost Management (CST)

[← Home](../README.md) · [Türkçe](../../moduller/15-maliyet.md) · 14 tables

| Table | Description |
|---|---|
| [`CST_ITEM_COSTS`](#cst_item_costs) | Item costs |
| [`CST_ITEM_COST_DETAILS`](#cst_item_cost_details) | Components of item costs |
| [`CST_COST_TYPES`](#cst_cost_types) | Cost types |
| [`CST_COST_ELEMENTS`](#cst_cost_elements) | Cost elements (material, labour) |
| [`CST_COST_GROUPS`](#cst_cost_groups) | Cost groups |
| [`CST_COST_UPDATES`](#cst_cost_updates) | Standard cost updates |
| [`CST_ELEMENTAL_COSTS`](#cst_elemental_costs) | Current cost by element |
| [`CST_QUANTITY_LAYERS`](#cst_quantity_layers) | Average cost layers |
| [`CST_INV_LAYERS`](#cst_inv_layers) | FIFO and LIFO cost layers |
| [`CST_PERIOD_CLOSE_SUMMARY`](#cst_period_close_summary) | Inventory values at period close |
| [`CST_RESOURCE_COSTS`](#cst_resource_costs) | Resource costs |
| [`MTL_CST_ACTUAL_COST_DETAILS`](#mtl_cst_actual_cost_details) | Actual cost details of a transaction |
| [`WIP_TRANSACTION_ACCOUNTS`](#wip_transaction_accounts) | Accounting entries of WIP transactions |
| [`WIP_PERIOD_BALANCES`](#wip_period_balances) | Period cost balances of jobs |

## CST_ITEM_COSTS

Item costs

> Fields seen in queries, without a description: `PL_MATERIAL`, `PL_MATERIAL_OVERHEAD`, `PL_OUTSIDE_PROCESSING`, `PL_OVERHEAD`, `PL_RESOURCE`, `TL_MATERIAL`

**Primary key:** `INVENTORY_ITEM_ID, ORGANIZATION_ID, COST_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `INVENTORY_ITEM_ID` | NUMBER |  | Inventory item ID |
| `ORGANIZATION_ID` | NUMBER |  | Organization |
| `COST_TYPE_ID` | NUMBER |  | Cost type |
| `ITEM_COST` | NUMBER |  | Item cost |
| `BASED_ON_ROLLUP_FLAG` | VARCHAR2 |  | Based on rollup flag |
| `MATERIAL_COST` | NUMBER |  | Material cost |
| `MATERIAL_OVERHEAD_COST` | NUMBER |  | Material overhead cost |
| `OUTSIDE_PROCESSING_COST` | NUMBER |  | Outside processing cost |
| `OVERHEAD_COST` | NUMBER |  | Overhead cost |
| `RESOURCE_COST` | NUMBER |  | Resource cost |
| `LOT_SIZE` | NUMBER |  | Lot size |
| `SHRINKAGE_RATE` | NUMBER |  | Shrinkage rate |
| `INVENTORY_ASSET_FLAG` | VARCHAR2 |  | Is its value tracked? |
| `DEFAULTED_FLAG` | VARCHAR2 |  | Defaulted flag |
| `TL_MATERIAL_OVERHEAD` | NUMBER |  | This level material overhead |
| `TL_OUTSIDE_PROCESSING` | NUMBER |  | This level outside processing |
| `TL_OVERHEAD` | NUMBER |  | This level overhead |
| `TL_RESOURCE` | NUMBER |  | This level resource |
| `UNBURDENED_COST` | NUMBER |  | Unburdened cost |
| `CREATION_DATE` | DATE |  | Creation date |
| `LAST_UPDATE_DATE` | DATE |  | Last update date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `INVENTORY_ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | matches INVENTORY_ITEM_ID |
| `COST_TYPE_ID` | [`CST_COST_TYPES`](#cst_cost_types) | matches COST_TYPE_ID |

## CST_ITEM_COST_DETAILS

Components of item costs

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ORGANIZATION_ID` | NUMBER |  | Organization |
| `COST_TYPE_ID` | NUMBER |  | Cost type |
| `INVENTORY_ITEM_ID` | NUMBER |  | Inventory item ID |
| `ITEM_COST` | NUMBER |  | Item cost |
| `RESOURCE_ID` | NUMBER |  | Resource (person, machine or labour) |
| `COST_ELEMENT_ID` | NUMBER |  | Cost element (1 material, 2 material overhead, 3 resource, 4 outside processing, 5 overhead) |
| `ROLLUP_SOURCE_TYPE` | VARCHAR2 |  | Rollup source type |
| `BASIS_TYPE` | VARCHAR2 |  | Basis type (item, lot) |
| `LEVEL_TYPE` | VARCHAR2 |  | Level type |
| `USAGE_RATE_OR_AMOUNT` | NUMBER |  | Usage rate or amount |
| `BASIS_FACTOR` | NUMBER |  | Basis factor |
| `OPERATION_SEQ_NUM` | NUMBER |  | Operation sequence number |
| `RESOURCE_RATE` | NUMBER |  | Resource rate |
| `ACTIVITY_UNITS` | NUMBER |  | Activity units |
| `DEPARTMENT_ID` | NUMBER |  | Department |
| `ITEM_UNITS` | NUMBER |  | Item units |
| `NET_YIELD_OR_SHRINKAGE_FACTOR` | NUMBER |  | Net yield or shrinkage factor |
| `ACTIVITY_ID` | NUMBER |  | Activity |
| `RESOURCE_SEQ_NUM` | NUMBER |  | Resource sequence number |
| `SOURCE_ORGANIZATION_ID` | NUMBER |  | Source organization |
| `CREATION_DATE` | DATE |  | Creation date |
| `LAST_UPDATE_DATE` | DATE |  | Last update date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `COST_TYPE_ID` | [`CST_COST_TYPES`](#cst_cost_types) | matches COST_TYPE_ID |
| `INVENTORY_ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | matches INVENTORY_ITEM_ID |
| `RESOURCE_ID` | [`BOM_RESOURCES`](16-uretim.md#bom_resources) | matches RESOURCE_ID |
| `COST_ELEMENT_ID` | [`CST_COST_ELEMENTS`](#cst_cost_elements) | matches COST_ELEMENT_ID |
| `DEPARTMENT_ID` | [`BOM_DEPARTMENTS`](16-uretim.md#bom_departments) | matches DEPARTMENT_ID |
| `SOURCE_ORGANIZATION_ID` | [`MTL_PARAMETERS`](13-stok-tanim.md#mtl_parameters) | matches ORGANIZATION_ID |

## CST_COST_TYPES

Cost types

**Primary key:** `COST_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `COST_TYPE_ID` | NUMBER |  | Cost type |
| `COST_TYPE` | VARCHAR2 |  | Cost type |
| `DESCRIPTION` | VARCHAR2 |  | Description |
| `FROZEN_STANDARD_FLAG` | VARCHAR2 |  | Is it the frozen standard cost? * |
| `DEFAULT_COST_TYPE_ID` | NUMBER |  | Default cost type * |
| `COSTING_METHOD_TYPE` | VARCHAR2 |  | Costing method * |
| `ORGANIZATION_ID` | NUMBER |  | Organization * |
| `DISABLE_DATE` | DATE |  | Disable date * |

## CST_COST_ELEMENTS

Cost elements (material, labour)

**Primary key:** `COST_ELEMENT_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `COST_ELEMENT_ID` | NUMBER |  | Cost element |
| `COST_ELEMENT` | VARCHAR2 |  | Cost element |
| `DESCRIPTION` | VARCHAR2 |  | Description * |

## CST_COST_GROUPS

Cost groups

**Primary key:** `COST_GROUP_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `COST_GROUP_ID` | NUMBER |  | Cost group |
| `COST_GROUP` | VARCHAR2 |  | Cost group |
| `COST_GROUP_TYPE` | VARCHAR2 |  | Cost group type |
| `ORGANIZATION_ID` | NUMBER |  | Organization |
| `DESCRIPTION` | VARCHAR2 |  | Description * |
| `DISABLE_DATE` | DATE |  | Disable date * |

## CST_COST_UPDATES

Standard cost updates

**Primary key:** `COST_UPDATE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `COST_UPDATE_ID` | NUMBER |  | Cost update |
| `DESCRIPTION` | VARCHAR2 |  | Description |
| `ORGANIZATION_ID` | NUMBER |  | Organization |
| `COST_TYPE_ID` | NUMBER |  | Cost type |
| `RANGE_OPTION` | NUMBER |  | Range option |
| `STATUS` | VARCHAR2 |  | Status |
| `CATEGORY_ID` | NUMBER |  | Category |
| `CATEGORY_SET_ID` | NUMBER |  | Category set |
| `INV_ADJUSTMENT_ACCOUNT` | NUMBER |  | Inventory adjustment account |
| `ITEM_RANGE_HIGH` | VARCHAR2 |  | Item range high |
| `ITEM_RANGE_LOW` | VARCHAR2 |  | Item range low |
| `REQUEST_ID` | NUMBER |  | Request |
| `SINGLE_ITEM` | VARCHAR2 |  | Single item |
| `SNAPSHOT_SAVED_FLAG` | VARCHAR2 |  | Snapshot saved flag |
| `UPDATE_ACTIVITY_FLAG` | VARCHAR2 |  | Update activity flag |
| `UPDATE_DATE` | DATE |  | Update date |
| `UPDATE_RESOURCE_OVHD_FLAG` | VARCHAR2 |  | Update resource overhead flag |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `COST_TYPE_ID` | [`CST_COST_TYPES`](#cst_cost_types) | matches COST_TYPE_ID |
| `CATEGORY_SET_ID` | [`MTL_CATEGORY_SETS_B`](13-stok-tanim.md#mtl_category_sets_b) | matches CATEGORY_SET_ID |

## CST_ELEMENTAL_COSTS

Current cost by element

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `COST_UPDATE_ID` | NUMBER |  | Cost update * |
| `ORGANIZATION_ID` | NUMBER |  | Organization * |
| `INVENTORY_ITEM_ID` | NUMBER |  | Inventory item ID * |
| `COST_ELEMENT_ID` | NUMBER |  | Cost element * |
| `STANDARD_COST` | NUMBER |  | Standard cost * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `COST_UPDATE_ID` | [`CST_COST_UPDATES`](#cst_cost_updates) | matches COST_UPDATE_ID |
| `INVENTORY_ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | matches INVENTORY_ITEM_ID |
| `COST_ELEMENT_ID` | [`CST_COST_ELEMENTS`](#cst_cost_elements) | matches COST_ELEMENT_ID |

## CST_QUANTITY_LAYERS

Average cost layers

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LAYER_ID` | NUMBER |  | Average cost layer * |
| `ORGANIZATION_ID` | NUMBER |  | Organization * |
| `INVENTORY_ITEM_ID` | NUMBER |  | Inventory item ID * |
| `COST_GROUP_ID` | NUMBER |  | Cost group * |
| `LAYER_QUANTITY` | NUMBER |  | Layer quantity * |
| `ITEM_COST` | NUMBER |  | Item cost * |
| `MATERIAL_COST` | NUMBER |  | Material cost * |
| `RESOURCE_COST` | NUMBER |  | Resource cost * |
| `OVERHEAD_COST` | NUMBER |  | Overhead cost * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `INVENTORY_ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | matches INVENTORY_ITEM_ID |
| `COST_GROUP_ID` | [`CST_COST_GROUPS`](#cst_cost_groups) | matches COST_GROUP_ID |

## CST_INV_LAYERS

FIFO and LIFO cost layers

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CREATE_TRANSACTION_ID` | NUMBER |  | Create transaction |
| `ORGANIZATION_ID` | NUMBER |  | Organization |
| `INVENTORY_ITEM_ID` | NUMBER |  | Inventory item ID |
| `LAYER_QUANTITY` | NUMBER |  | Layer quantity |
| `INV_LAYER_ID` | NUMBER |  | Cost layer |
| `LAYER_COST` | NUMBER |  | Layer cost |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `INVENTORY_ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | matches INVENTORY_ITEM_ID |

## CST_PERIOD_CLOSE_SUMMARY

Inventory values at period close

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ACCT_PERIOD_ID` | NUMBER |  | Account period |
| `ORGANIZATION_ID` | NUMBER |  | Organization |
| `ROLLBACK_QUANTITY` | NUMBER |  | Rollback quantity |
| `INVENTORY_ITEM_ID` | NUMBER |  | Inventory item ID |
| `SUBINVENTORY_CODE` | VARCHAR2 |  | Subinventory code |
| `ROLLBACK_VALUE` | NUMBER |  | Rollback value |
| `COST_GROUP_ID` | NUMBER |  | Cost group |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `INVENTORY_ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | matches INVENTORY_ITEM_ID |
| `COST_GROUP_ID` | [`CST_COST_GROUPS`](#cst_cost_groups) | matches COST_GROUP_ID |

## CST_RESOURCE_COSTS

Resource costs

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `RESOURCE_RATE` | NUMBER |  | Resource rate |
| `COST_TYPE_ID` | NUMBER |  | Cost type |
| `RESOURCE_ID` | NUMBER |  | Resource (person, machine or labour) |
| `ORGANIZATION_ID` | NUMBER |  | Organization |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `COST_TYPE_ID` | [`CST_COST_TYPES`](#cst_cost_types) | matches COST_TYPE_ID |
| `RESOURCE_ID` | [`BOM_RESOURCES`](16-uretim.md#bom_resources) | matches RESOURCE_ID |

## MTL_CST_ACTUAL_COST_DETAILS

Actual cost details of a transaction

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ACTUAL_COST` | NUMBER |  | Actual cost |
| `COST_ELEMENT_ID` | NUMBER |  | Cost element |
| `TRANSACTION_ID` | NUMBER |  | Transaction |
| `ORGANIZATION_ID` | NUMBER |  | Organization * |
| `LAYER_ID` | NUMBER |  | Average cost layer * |
| `LEVEL_TYPE` | VARCHAR2 |  | Level type * |
| `TRANSACTION_ACTION_ID` | NUMBER |  | Transaction action (1 issue, 2 subinventory transfer, 3 direct organization transfer, 21 intransit shipment, 27 receipt) * |
| `NEW_COST` | NUMBER |  | New cost * |
| `PRIOR_COST` | NUMBER |  | Prior cost * |
| `VARIANCE_AMOUNT` | NUMBER |  | Variance amount * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `COST_ELEMENT_ID` | [`CST_COST_ELEMENTS`](#cst_cost_elements) | matches COST_ELEMENT_ID |
| `TRANSACTION_ID` | [`MTL_MATERIAL_TRANSACTIONS`](14-stok-hareket.md#mtl_material_transactions) | matches TRANSACTION_ID |

## WIP_TRANSACTION_ACCOUNTS

Accounting entries of WIP transactions

> Fields seen in queries, without a description: `BASIS_RESOURCE_ID`, `OVERHEAD_BASIS_FACTOR`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ORGANIZATION_ID` | NUMBER |  | Organization |
| `WIP_ENTITY_ID` | NUMBER |  | Job (work order) |
| `WIP_SUB_LEDGER_ID` | NUMBER |  | WIP sub ledger |
| `TRANSACTION_ID` | NUMBER |  | Transaction |
| `ACCOUNTING_LINE_TYPE` | VARCHAR2 |  | Accounting line type |
| `BASE_TRANSACTION_VALUE` | NUMBER |  | Transaction value (ledger currency) |
| `REFERENCE_ACCOUNT` | NUMBER |  | Offset account |
| `TRANSACTION_DATE` | DATE |  | Transaction date |
| `RATE_OR_AMOUNT` | VARCHAR2 |  | Rate or amount |
| `RESOURCE_ID` | NUMBER |  | Resource (person, machine or labour) |
| `BASIS_TYPE` | VARCHAR2 |  | Basis type (item, lot) |
| `CURRENCY_CODE` | VARCHAR2 |  | Currency |
| `CURRENCY_CONVERSION_RATE` | NUMBER |  | Currency conversion rate |
| `PRIMARY_QUANTITY` | NUMBER |  | Quantity (primary unit) |
| `CURRENCY_CONVERSION_DATE` | DATE |  | Currency conversion date |
| `ACTIVITY_ID` | NUMBER |  | Activity |
| `COST_ELEMENT_ID` | NUMBER |  | Cost element |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `WIP_ENTITY_ID` | [`WIP_ENTITIES`](16-uretim.md#wip_entities) | matches WIP_ENTITY_ID |
| `TRANSACTION_ID` | [`WIP_TRANSACTIONS`](16-uretim.md#wip_transactions) | matches TRANSACTION_ID |
| `REFERENCE_ACCOUNT` | [`GL_CODE_COMBINATIONS`](01-genel-muhasebe.md#gl_code_combinations) | matches CODE_COMBINATION_ID |
| `CURRENCY_CODE` | [`FND_CURRENCIES`](21-kurulus.md#fnd_currencies) | matches CURRENCY_CODE |
| `COST_ELEMENT_ID` | [`CST_COST_ELEMENTS`](#cst_cost_elements) | matches COST_ELEMENT_ID |

## WIP_PERIOD_BALANCES

Period cost balances of jobs

> Fields seen in queries, without a description: `WIP_COSTS_IN`, `WIP_COSTS_IN_UNROUNDED`, `WIP_VALUE`, `WIP_VALUE_UNROUNDED`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PL_MATERIAL_IN` | NUMBER |  | Previous level material in |
| `PL_MATERIAL_OUT` | NUMBER |  | Previous level material out |
| `PL_MATERIAL_OVERHEAD_IN` | NUMBER |  | Previous level material overhead in |
| `PL_MATERIAL_OVERHEAD_OUT` | NUMBER |  | Previous level material overhead out |
| `PL_MATERIAL_OVERHEAD_VAR` | NUMBER |  | Previous level material overhead variance |
| `PL_MATERIAL_VAR` | NUMBER |  | Previous level material variance |
| `PL_OUTSIDE_PROCESSING_IN` | NUMBER |  | Previous level outside processing in |
| `PL_OUTSIDE_PROCESSING_OUT` | NUMBER |  | Previous level outside processing out |
| `PL_OUTSIDE_PROCESSING_VAR` | NUMBER |  | Previous level outside processing variance |
| `PL_OVERHEAD_IN` | NUMBER |  | Previous level overhead in |
| `PL_OVERHEAD_OUT` | NUMBER |  | Previous level overhead out |
| `PL_OVERHEAD_VAR` | NUMBER |  | Previous level overhead variance |
| `PL_RESOURCE_IN` | NUMBER |  | Previous level resource in |
| `PL_RESOURCE_OUT` | NUMBER |  | Previous level resource out |
| `PL_RESOURCE_VAR` | NUMBER |  | Previous level resource variance |
| `TL_MATERIAL_OUT` | NUMBER |  | This level material out |
| `TL_MATERIAL_OVERHEAD_OUT` | NUMBER |  | This level material overhead out |
| `TL_MATERIAL_OVERHEAD_VAR` | NUMBER |  | This level material overhead variance |
| `TL_MATERIAL_VAR` | NUMBER |  | This level material variance |
| `TL_OUTSIDE_PROCESSING_IN` | NUMBER |  | This level outside processing in |
| `TL_OUTSIDE_PROCESSING_OUT` | NUMBER |  | This level outside processing out |
| `TL_OUTSIDE_PROCESSING_VAR` | NUMBER |  | This level outside processing variance |
| `TL_OVERHEAD_IN` | NUMBER |  | This level overhead in |
| `TL_OVERHEAD_OUT` | NUMBER |  | This level overhead out |
| `TL_OVERHEAD_VAR` | NUMBER |  | This level overhead variance |
| `TL_RESOURCE_IN` | NUMBER |  | This level resource in |
| `TL_RESOURCE_OUT` | NUMBER |  | This level resource out |
| `TL_RESOURCE_VAR` | NUMBER |  | This level resource variance |
| `TL_SCRAP_IN` | NUMBER |  | This level scrap in |
| `TL_SCRAP_OUT` | NUMBER |  | This level scrap out |
| `TL_SCRAP_VAR` | NUMBER |  | This level scrap variance |
| `WIP_ENTITY_ID` | NUMBER |  | Job (work order) |
| `ACCT_PERIOD_ID` | NUMBER |  | Account period |
| `ORGANIZATION_ID` | NUMBER |  | Organization |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `WIP_ENTITY_ID` | [`WIP_ENTITIES`](16-uretim.md#wip_entities) | matches WIP_ENTITY_ID |
