# Planning (MRP and ASCP)

[← Home](../README.md) · [Türkçe](../../moduller/18-planlama.md) · 14 tables

| Table | Description |
|---|---|
| [`MRP_SOURCING_RULES`](#mrp_sourcing_rules) | Sourcing rules |
| [`MRP_SR_ASSIGNMENTS`](#mrp_sr_assignments) | Sourcing rule assignments |
| [`MRP_ASSIGNMENT_SETS`](#mrp_assignment_sets) | Sourcing assignment sets |
| [`MRP_SR_RECEIPT_ORG`](#mrp_sr_receipt_org) | Receiving organization of a sourcing rule |
| [`MRP_SR_SOURCE_ORG`](#mrp_sr_source_org) | Source of a sourcing rule |
| [`MRP_GROSS_REQUIREMENTS`](#mrp_gross_requirements) | Gross requirements |
| [`MRP_RECOMMENDATIONS`](#mrp_recommendations) | Planning recommendations |
| [`MRP_FORECAST_DATES`](#mrp_forecast_dates) | Forecast entries |
| [`MRP_FORECAST_DESIGNATORS`](#mrp_forecast_designators) | Forecast definitions |
| [`MRP_SCHEDULE_DATES`](#mrp_schedule_dates) | Master schedule entries |
| [`MSC_PLANS`](#msc_plans) | ASCP plans |
| [`MSC_SUPPLIES`](#msc_supplies) | ASCP supplies |
| [`MSC_DEMANDS`](#msc_demands) | ASCP demands |
| [`MSC_SYSTEM_ITEMS`](#msc_system_items) | Items in planning |

## MRP_SOURCING_RULES

Sourcing rules

**Primary key:** `SOURCING_RULE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `SOURCING_RULE_ID` | NUMBER |  | Sourcing rule |
| `SOURCING_RULE_NAME` | VARCHAR2 |  | Sourcing rule name |
| `ORGANIZATION_ID` | NUMBER |  | Organization |
| `DESCRIPTION` | VARCHAR2 |  | Description |
| `PLANNING_ACTIVE` | NUMBER |  | Is planning active? |
| `SOURCING_RULE_TYPE` | VARCHAR2 |  | Sourcing rule type |

## MRP_SR_ASSIGNMENTS

Sourcing rule assignments

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ORGANIZATION_ID` | NUMBER |  | Organization |
| `SOURCING_RULE_ID` | NUMBER |  | Sourcing rule |
| `ASSIGNMENT_SET_ID` | NUMBER |  | Assignment set |
| `INVENTORY_ITEM_ID` | NUMBER |  | Inventory item ID |
| `ASSIGNMENT_ID` | NUMBER |  | Assignment * |
| `ASSIGNMENT_TYPE` | VARCHAR2 |  | Assignment type * |
| `SOURCING_RULE_TYPE` | VARCHAR2 |  | Sourcing rule type * |
| `CATEGORY_ID` | NUMBER |  | Category * |
| `CATEGORY_SET_ID` | NUMBER |  | Category set * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `SOURCING_RULE_ID` | [`MRP_SOURCING_RULES`](#mrp_sourcing_rules) | matches SOURCING_RULE_ID |
| `ASSIGNMENT_SET_ID` | [`MRP_ASSIGNMENT_SETS`](#mrp_assignment_sets) | matches ASSIGNMENT_SET_ID |
| `INVENTORY_ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | matches INVENTORY_ITEM_ID |
| `CATEGORY_SET_ID` | [`MTL_CATEGORY_SETS_B`](13-stok-tanim.md#mtl_category_sets_b) | matches CATEGORY_SET_ID |

## MRP_ASSIGNMENT_SETS

Sourcing assignment sets

**Primary key:** `ASSIGNMENT_SET_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ASSIGNMENT_SET_ID` | NUMBER |  | Assignment set |
| `ASSIGNMENT_SET_NAME` | VARCHAR2 |  | Assignment set name |
| `DESCRIPTION` | VARCHAR2 |  | Description |

## MRP_SR_RECEIPT_ORG

Receiving organization of a sourcing rule

**Primary key:** `SR_RECEIPT_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `SR_RECEIPT_ID` | NUMBER |  | Receiving organization record |
| `SOURCING_RULE_ID` | NUMBER |  | Sourcing rule |
| `RECEIPT_ORGANIZATION_ID` | NUMBER |  | Receiving organization |
| `EFFECTIVE_DATE` | DATE |  | Effective date * |
| `DISABLE_DATE` | DATE |  | Disable date * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `SOURCING_RULE_ID` | [`MRP_SOURCING_RULES`](#mrp_sourcing_rules) | matches SOURCING_RULE_ID |
| `RECEIPT_ORGANIZATION_ID` | [`MTL_PARAMETERS`](13-stok-tanim.md#mtl_parameters) | matches ORGANIZATION_ID |

## MRP_SR_SOURCE_ORG

Source of a sourcing rule

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `SR_RECEIPT_ID` | NUMBER |  | Receiving organization record |
| `SOURCE_ORGANIZATION_ID` | NUMBER |  | Source organization |
| `SR_SOURCE_ID` | NUMBER |  | Sourcing source record * |
| `SOURCE_TYPE` | VARCHAR2 |  | Source type * |
| `VENDOR_ID` | NUMBER |  | Vendor * |
| `VENDOR_SITE_ID` | NUMBER |  | Vendor site * |
| `ALLOCATION_PERCENT` | NUMBER |  | Allocation percentage * |
| `RANK` | NUMBER |  | Rank * |
| `SHIP_METHOD` | VARCHAR2 |  | Ship method * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `SR_RECEIPT_ID` | [`MRP_SR_RECEIPT_ORG`](#mrp_sr_receipt_org) | matches SR_RECEIPT_ID |
| `SOURCE_ORGANIZATION_ID` | [`MTL_PARAMETERS`](13-stok-tanim.md#mtl_parameters) | matches ORGANIZATION_ID |
| `VENDOR_ID` | [`AP_SUPPLIERS`](04-tedarikci.md#ap_suppliers) | matches VENDOR_ID |
| `VENDOR_SITE_ID` | [`AP_SUPPLIER_SITES_ALL`](04-tedarikci.md#ap_supplier_sites_all) | matches VENDOR_SITE_ID |

## MRP_GROSS_REQUIREMENTS

Gross requirements

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ORIGINATION_TYPE` | VARCHAR2 |  | Origination type |
| `DISPOSITION_ID` | NUMBER |  | Account alias |
| `DEMAND_ID` | NUMBER |  | Demand |
| `RESERVATION_ID` | NUMBER |  | Reservation |
| `PROJECT_ID` | NUMBER |  | Project |
| `TASK_ID` | NUMBER |  | Task |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `RESERVATION_ID` | [`MTL_RESERVATIONS`](14-stok-hareket.md#mtl_reservations) | matches RESERVATION_ID |
| `PROJECT_ID` | [`PA_PROJECTS_ALL`](19-proje.md#pa_projects_all) | matches PROJECT_ID |
| `TASK_ID` | [`PA_TASKS`](19-proje.md#pa_tasks) | matches TASK_ID |

## MRP_RECOMMENDATIONS

Planning recommendations

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DISPOSITION_ID` | NUMBER |  | Account alias |
| `ORDER_TYPE` | VARCHAR2 |  | Order type |
| `NEW_ORDER_QUANTITY` | NUMBER |  | New order quantity |
| `NEW_SCHEDULE_DATE` | DATE |  | New schedule date |
| `NEW_WIP_START_DATE` | DATE |  | New production start date |
| `TRANSACTION_ID` | NUMBER |  | Transaction |

## MRP_FORECAST_DATES

Forecast entries

> Fields seen in queries, without a description: `CONFIDENCE_PERCENTAGE`, `FORECAST_DATE`, `ORIGINAL_FORECAST_QUANTITY`, `RATE_END_DATE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CURRENT_FORECAST_QUANTITY` | NUMBER |  | Current forecast quantity |
| `FORECAST_DESIGNATOR` | VARCHAR2 |  | Forecast designator |
| `INVENTORY_ITEM_ID` | NUMBER |  | Inventory item ID |
| `ORGANIZATION_ID` | NUMBER |  | Organization |
| `BUCKET_TYPE` | VARCHAR2 |  | Bucket type (day, week, period) |
| `COMMENTS` | VARCHAR2 |  | Comments |
| `LINE_ID` | NUMBER |  | Production line |
| `PROJECT_ID` | NUMBER |  | Project |
| `TASK_ID` | NUMBER |  | Task |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `INVENTORY_ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | matches INVENTORY_ITEM_ID |
| `PROJECT_ID` | [`PA_PROJECTS_ALL`](19-proje.md#pa_projects_all) | matches PROJECT_ID |
| `TASK_ID` | [`PA_TASKS`](19-proje.md#pa_tasks) | matches TASK_ID |

## MRP_FORECAST_DESIGNATORS

Forecast definitions

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `FORECAST_DESIGNATOR` | VARCHAR2 |  | Forecast designator |
| `ORGANIZATION_ID` | NUMBER |  | Organization |
| `DESCRIPTION` | VARCHAR2 |  | Description |
| `FORECAST_SET` | VARCHAR2 |  | Forecast set |
| `DISABLE_DATE` | DATE |  | Disable date * |
| `BUCKET_TYPE` | VARCHAR2 |  | Bucket type (day, week, period) * |

## MRP_SCHEDULE_DATES

Master schedule entries

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `MPS_TRANSACTION_ID` | NUMBER |  | Schedule entry * |
| `SCHEDULE_DESIGNATOR` | VARCHAR2 |  | Schedule name * |
| `ORGANIZATION_ID` | NUMBER |  | Organization * |
| `INVENTORY_ITEM_ID` | NUMBER |  | Inventory item ID * |
| `SCHEDULE_LEVEL` | NUMBER |  | Schedule level * |
| `SCHEDULE_DATE` | DATE |  | Schedule date * |
| `SCHEDULE_QUANTITY` | NUMBER |  | Schedule quantity * |
| `ORIGINAL_SCHEDULE_QUANTITY` | NUMBER |  | Original schedule quantity * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `INVENTORY_ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | matches INVENTORY_ITEM_ID |

## MSC_PLANS

ASCP plans

**Primary key:** `PLAN_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PLAN_ID` | NUMBER |  | Plan * |
| `COMPILE_DESIGNATOR` | VARCHAR2 |  | Plan name * |
| `SR_INSTANCE_ID` | NUMBER |  | Source instance * |
| `ORGANIZATION_ID` | NUMBER |  | Organization * |
| `PLAN_TYPE` | VARCHAR2 |  | Kind of plan * |
| `PLAN_START_DATE` | DATE |  | Plan start date * |
| `PLAN_COMPLETION_DATE` | DATE |  | Time the plan run finished * |
| `CUTOFF_DATE` | DATE |  | End of the planning horizon * |
| `DESCRIPTION` | VARCHAR2 |  | Description * |

## MSC_SUPPLIES

ASCP supplies

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PLAN_ID` | NUMBER |  | Plan * |
| `TRANSACTION_ID` | NUMBER |  | Transaction * |
| `SR_INSTANCE_ID` | NUMBER |  | Source instance * |
| `ORGANIZATION_ID` | NUMBER |  | Organization * |
| `INVENTORY_ITEM_ID` | NUMBER |  | Inventory item ID * |
| `ORDER_TYPE` | VARCHAR2 |  | Order type * |
| `NEW_SCHEDULE_DATE` | DATE |  | New schedule date * |
| `NEW_ORDER_QUANTITY` | NUMBER |  | New order quantity * |
| `ORDER_NUMBER` | NUMBER |  | Order number * |
| `FIRM_PLANNED_TYPE` | VARCHAR2 |  | Firm planned state * |
| `SUPPLIER_ID` | NUMBER |  | Supplier (planning) * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PLAN_ID` | [`MSC_PLANS`](#msc_plans) | matches PLAN_ID |

## MSC_DEMANDS

ASCP demands

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PLAN_ID` | NUMBER |  | Plan * |
| `DEMAND_ID` | NUMBER |  | Demand * |
| `SR_INSTANCE_ID` | NUMBER |  | Source instance * |
| `ORGANIZATION_ID` | NUMBER |  | Organization * |
| `INVENTORY_ITEM_ID` | NUMBER |  | Inventory item ID * |
| `ORIGINATION_TYPE` | VARCHAR2 |  | Origination type * |
| `USING_ASSEMBLY_DEMAND_DATE` | DATE |  | Demand date * |
| `USING_REQUIREMENT_QUANTITY` | NUMBER |  | Demand quantity * |
| `ORDER_NUMBER` | NUMBER |  | Order number * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PLAN_ID` | [`MSC_PLANS`](#msc_plans) | matches PLAN_ID |

## MSC_SYSTEM_ITEMS

Items in planning

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PLAN_ID` | NUMBER |  | Plan * |
| `SR_INSTANCE_ID` | NUMBER |  | Source instance * |
| `ORGANIZATION_ID` | NUMBER |  | Organization * |
| `INVENTORY_ITEM_ID` | NUMBER |  | Inventory item ID * |
| `SR_INVENTORY_ITEM_ID` | NUMBER |  | Item ID in the source instance * |
| `ITEM_NAME` | VARCHAR2 |  | Item number * |
| `DESCRIPTION` | VARCHAR2 |  | Description * |
| `ORGANIZATION_CODE` | VARCHAR2 |  | Organization code * |
| `PLANNER_CODE` | VARCHAR2 |  | Planner code * |
| `FULL_LEAD_TIME` | NUMBER |  | Full lead time * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PLAN_ID` | [`MSC_PLANS`](#msc_plans) | matches PLAN_ID |
