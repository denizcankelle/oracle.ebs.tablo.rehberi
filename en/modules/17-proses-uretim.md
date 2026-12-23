# Process Manufacturing (OPM)

[← Home](../README.md) · [Türkçe](../../moduller/17-proses-uretim.md) · 10 tables

| Table | Description |
|---|---|
| [`GME_BATCH_HEADER`](#gme_batch_header) | Process batches |
| [`GME_MATERIAL_DETAILS`](#gme_material_details) | Materials of a process batch |
| [`GME_BATCH_STEPS`](#gme_batch_steps) | Steps of a process batch |
| [`GME_BATCH_STEP_RESOURCES`](#gme_batch_step_resources) | Resources of a batch step |
| [`GMD_RECIPES_B`](#gmd_recipes_b) | Recipes |
| [`GMD_RECIPE_VALIDITY_RULES`](#gmd_recipe_validity_rules) | Recipe validity rules |
| [`FM_FORM_MST_B`](#fm_form_mst_b) | Formula headers |
| [`FM_MATL_DTL`](#fm_matl_dtl) | Formula materials |
| [`GMD_ROUTINGS_B`](#gmd_routings_b) | Process routings |
| [`GMF_PERIOD_STATUSES`](#gmf_period_statuses) | Process cost periods |

## GME_BATCH_HEADER

Process batches

> Fields seen in queries, without a description: `BATCH_CLOSE_DATE`

**Primary key:** `BATCH_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BATCH_ID` | NUMBER |  | Process batch |
| `BATCH_NO` | VARCHAR2 |  | Batch no |
| `ACTUAL_CMPLT_DATE` | DATE |  | Actual completion |
| `ORGANIZATION_ID` | NUMBER |  | Organization |
| `BATCH_STATUS` | NUMBER |  | Batch status (-1 cancelled, 1 pending, 2 in process, 3 completed, 4 closed) |
| `ACTUAL_START_DATE` | DATE |  | Actual start date |
| `FORMULA_ID` | NUMBER |  | Formula |
| `PLAN_START_DATE` | DATE |  | Plan start date |
| `RECIPE_VALIDITY_RULE_ID` | NUMBER |  | Recipe validity rule |
| `PLAN_CMPLT_DATE` | DATE |  | Planned completion date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `FORMULA_ID` | [`FM_FORM_MST_B`](#fm_form_mst_b) | matches FORMULA_ID |

## GME_MATERIAL_DETAILS

Materials of a process batch

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ACTUAL_QTY` | NUMBER |  | Actual quantity |
| `BATCH_ID` | NUMBER |  | Process batch |
| `INVENTORY_ITEM_ID` | NUMBER |  | Inventory item ID |
| `LINE_TYPE` | NUMBER |  | Material type (-1 ingredient, 1 product, 2 by-product) |
| `PLAN_QTY` | NUMBER |  | Plan quantity |
| `DTL_UM` | VARCHAR2 |  | Line unit |
| `ORGANIZATION_ID` | NUMBER |  | Organization |
| `ORIGINAL_QTY` | NUMBER |  | Original quantity |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BATCH_ID` | [`GME_BATCH_HEADER`](#gme_batch_header) | matches BATCH_ID |
| `INVENTORY_ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | matches INVENTORY_ITEM_ID |

## GME_BATCH_STEPS

Steps of a process batch

**Primary key:** `BATCHSTEP_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BATCHSTEP_ID` | NUMBER |  | Batch step * |
| `BATCH_ID` | NUMBER |  | Process batch * |
| `BATCHSTEP_NO` | NUMBER |  | Step number * |
| `OPRN_ID` | NUMBER |  | Process operation * |
| `STEP_STATUS` | VARCHAR2 |  | Step status * |
| `PLAN_STEP_QTY` | NUMBER |  | Planned step quantity * |
| `ACTUAL_STEP_QTY` | NUMBER |  | Actual step quantity * |
| `PLAN_START_DATE` | DATE |  | Plan start date * |
| `ACTUAL_START_DATE` | DATE |  | Actual start date * |
| `PLAN_CMPLT_DATE` | DATE |  | Planned completion date * |
| `ACTUAL_CMPLT_DATE` | DATE |  | Actual completion * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BATCH_ID` | [`GME_BATCH_HEADER`](#gme_batch_header) | matches BATCH_ID |

## GME_BATCH_STEP_RESOURCES

Resources of a batch step

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BATCHSTEP_RESOURCE_ID` | NUMBER |  | Batch step resource * |
| `BATCHSTEP_ACTIVITY_ID` | NUMBER |  | Batch step activity * |
| `BATCHSTEP_ID` | NUMBER |  | Batch step * |
| `BATCH_ID` | NUMBER |  | Process batch * |
| `RESOURCES` | VARCHAR2 |  | Process resource * |
| `PLAN_RSRC_USAGE` | NUMBER |  | Planned resource usage * |
| `ACTUAL_RSRC_USAGE` | NUMBER |  | Actual resource usage * |
| `USAGE_UM` | VARCHAR2 |  | Usage unit * |
| `PLAN_RSRC_COUNT` | NUMBER |  | Planned resource count * |
| `ACTUAL_RSRC_COUNT` | NUMBER |  | Actual resource count * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BATCHSTEP_ID` | [`GME_BATCH_STEPS`](#gme_batch_steps) | matches BATCHSTEP_ID |

## GMD_RECIPES_B

Recipes

**Primary key:** `RECIPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `RECIPE_ID` | NUMBER |  | Recipe * |
| `RECIPE_NO` | VARCHAR2 |  | Recipe no * |
| `RECIPE_VERSION` | NUMBER |  | Recipe version * |
| `FORMULA_ID` | NUMBER |  | Formula * |
| `ROUTING_ID` | NUMBER |  | Process routing * |
| `RECIPE_STATUS` | VARCHAR2 |  | Recipe status * |
| `OWNER_ORGANIZATION_ID` | NUMBER |  | Owner organization * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `FORMULA_ID` | [`FM_FORM_MST_B`](#fm_form_mst_b) | matches FORMULA_ID |
| `ROUTING_ID` | [`GMD_ROUTINGS_B`](#gmd_routings_b) | matches ROUTING_ID |

## GMD_RECIPE_VALIDITY_RULES

Recipe validity rules

> Fields seen in queries, without a description: `DETAIL_UOM`, `PREFERENCE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `RECIPE_ID` | NUMBER |  | Recipe |
| `INVENTORY_ITEM_ID` | NUMBER |  | Inventory item ID |
| `ORGANIZATION_ID` | NUMBER |  | Organization |
| `START_DATE` | DATE |  | Start date |
| `STD_QTY` | NUMBER |  | Standard quantity |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `RECIPE_ID` | [`GMD_RECIPES_B`](#gmd_recipes_b) | matches RECIPE_ID |
| `INVENTORY_ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | matches INVENTORY_ITEM_ID |

## FM_FORM_MST_B

Formula headers

**Primary key:** `FORMULA_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `FORMULA_ID` | NUMBER |  | Formula |
| `FORMULA_NO` | VARCHAR2 |  | Formula no * |
| `FORMULA_VERS` | NUMBER |  | Formula version * |
| `FORMULA_STATUS` | VARCHAR2 |  | Formula status * |
| `TOTAL_OUTPUT_QTY` | NUMBER |  | Total output quantity * |
| `YIELD_UOM` | VARCHAR2 |  | Yield unit * |
| `INACTIVE_IND` | VARCHAR2 |  | Inactive indicator * |

## FM_MATL_DTL

Formula materials

> Fields seen in queries, without a description: `CONTRIBUTE_YIELD_IND`, `COST_ALLOC`, `DETAIL_UOM`, `PROD_PERCENT`, `QTY`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `INVENTORY_ITEM_ID` | NUMBER |  | Inventory item ID |
| `LINE_TYPE` | VARCHAR2 |  | Line type |
| `ORGANIZATION_ID` | NUMBER |  | Organization |
| `FORMULA_ID` | NUMBER |  | Formula |
| `LINE_NO` | NUMBER |  | Line position |
| `SCRAP_FACTOR` | NUMBER |  | Scrap factor |
| `FORMULALINE_ID` | NUMBER |  | Formula line |
| `SCALE_TYPE` | VARCHAR2 |  | Scale type |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `INVENTORY_ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | matches INVENTORY_ITEM_ID |
| `FORMULA_ID` | [`FM_FORM_MST_B`](#fm_form_mst_b) | matches FORMULA_ID |

## GMD_ROUTINGS_B

Process routings

**Primary key:** `ROUTING_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ROUTING_ID` | NUMBER |  | Process routing * |
| `ROUTING_NO` | VARCHAR2 |  | Routing no * |
| `ROUTING_VERS` | NUMBER |  | Routing version * |
| `ROUTING_QTY` | NUMBER |  | Routing quantity * |
| `ROUTING_UOM` | VARCHAR2 |  | Routing unit * |
| `ROUTING_STATUS` | VARCHAR2 |  | Routing status * |

## GMF_PERIOD_STATUSES

Process cost periods

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PERIOD_ID` | NUMBER |  | Period |
| `COST_TYPE_ID` | NUMBER |  | Cost type |
| `LEGAL_ENTITY_ID` | NUMBER |  | Legal entity |
| `PERIOD_CODE` | VARCHAR2 |  | Period code |
| `CALENDAR_CODE` | VARCHAR2 |  | Calendar code * |
| `START_DATE` | DATE |  | Start date * |
| `END_DATE` | DATE |  | End date * |
| `PERIOD_STATUS` | VARCHAR2 |  | Period status * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `COST_TYPE_ID` | [`CST_COST_TYPES`](15-maliyet.md#cst_cost_types) | matches COST_TYPE_ID |
| `LEGAL_ENTITY_ID` | [`XLE_ENTITY_PROFILES`](21-kurulus.md#xle_entity_profiles) | matches LEGAL_ENTITY_ID |
