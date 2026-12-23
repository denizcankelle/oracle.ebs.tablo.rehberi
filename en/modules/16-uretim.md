# Manufacturing (WIP and BOM)

[← Home](../README.md) · [Türkçe](../../moduller/16-uretim.md) · 34 tables

| Table | Description |
|---|---|
| [`WIP_ENTITIES`](#wip_entities) | Job identifiers |
| [`WIP_DISCRETE_JOBS`](#wip_discrete_jobs) | Discrete jobs |
| [`WIP_REQUIREMENT_OPERATIONS`](#wip_requirement_operations) | Material requirements of a job |
| [`WIP_OPERATIONS`](#wip_operations) | Operations of a job |
| [`WIP_OPERATION_RESOURCES`](#wip_operation_resources) | Resources of an operation |
| [`WIP_TRANSACTIONS`](#wip_transactions) | Resource and cost transactions |
| [`WIP_MOVE_TRANSACTIONS`](#wip_move_transactions) | Move transactions between operations |
| [`WIP_ACCOUNTING_CLASSES`](#wip_accounting_classes) | WIP accounting classes |
| [`WIP_LINES`](#wip_lines) | Production lines |
| [`WIP_FLOW_SCHEDULES`](#wip_flow_schedules) | Flow schedules |
| [`WIP_REPETITIVE_SCHEDULES`](#wip_repetitive_schedules) | Repetitive schedules |
| [`WIP_PARAMETERS`](#wip_parameters) | WIP parameters |
| [`WIP_JOB_SCHEDULE_INTERFACE`](#wip_job_schedule_interface) | Job import interface |
| [`BOM_STRUCTURES_B`](#bom_structures_b) | Bill of materials headers (release 12) |
| [`BOM_COMPONENTS_B`](#bom_components_b) | Bill of materials components (release 12) |
| [`BOM_BILL_OF_MATERIALS`](#bom_bill_of_materials) | Bill of materials headers (older name, view) |
| [`BOM_INVENTORY_COMPONENTS`](#bom_inventory_components) | Bill of materials components (older name, view) |
| [`BOM_SUBSTITUTE_COMPONENTS`](#bom_substitute_components) | Substitute components |
| [`BOM_OPERATIONAL_ROUTINGS`](#bom_operational_routings) | Routings |
| [`BOM_OPERATION_SEQUENCES`](#bom_operation_sequences) | Operations of a routing |
| [`BOM_OPERATION_RESOURCES`](#bom_operation_resources) | Resources of a routing operation |
| [`BOM_STANDARD_OPERATIONS`](#bom_standard_operations) | Standard operations |
| [`BOM_RESOURCES`](#bom_resources) | Resources (machines, labour) |
| [`BOM_DEPARTMENTS`](#bom_departments) | Production departments |
| [`BOM_DEPARTMENT_RESOURCES`](#bom_department_resources) | Resources of a department |
| [`BOM_CALENDAR_DATES`](#bom_calendar_dates) | Dates of the workday calendar |
| [`ENG_REVISED_ITEMS`](#eng_revised_items) | Items on an engineering change order |
| [`ENG_ENGINEERING_CHANGES`](#eng_engineering_changes) | Engineering change orders |
| [`QA_PLANS`](#qa_plans) | Quality collection plans |
| [`QA_RESULTS`](#qa_results) | Quality results |
| [`QA_CHARS`](#qa_chars) | Quality collection elements |
| [`QA_SPECS`](#qa_specs) | Quality specifications |
| [`EAM_PM_SCHEDULINGS`](#eam_pm_schedulings) | Preventive maintenance schedules (eAM) |
| [`WIP_EAM_WORK_REQUESTS`](#wip_eam_work_requests) | Maintenance work requests (eAM) |

## WIP_ENTITIES

Job identifiers

**Primary key:** `WIP_ENTITY_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `WIP_ENTITY_ID` | NUMBER |  | Job (work order) |
| `WIP_ENTITY_NAME` | VARCHAR2 |  | Job number |
| `ORGANIZATION_ID` | NUMBER |  | Organization |
| `ENTITY_TYPE` | NUMBER |  | Entity type (1 discrete job, 2 repetitive, 3 closed job, 4 flow schedule, 6 maintenance) |
| `PRIMARY_ITEM_ID` | NUMBER |  | Assembly (item to make) |
| `DESCRIPTION` | VARCHAR2 |  | Description |
| `CREATED_BY` | NUMBER |  | Created by |
| `CREATION_DATE` | DATE |  | Creation date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PRIMARY_ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | matches INVENTORY_ITEM_ID |

## WIP_DISCRETE_JOBS

Discrete jobs

> Fields seen in queries, without a description: `ACTIVITY_CAUSE`, `ACTIVITY_SOURCE`, `ACTIVITY_TYPE`, `ESTIMATION_STATUS`, `EST_SCRAP_ACCOUNT`, `ISSUE_ZERO_COST_FLAG`, `MAINTENANCE_OBJECT_SOURCE`, `NET_QUANTITY`, `SHUTDOWN_TYPE`, `WORK_ORDER_TYPE`

**Primary key:** `WIP_ENTITY_ID, ORGANIZATION_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `WIP_ENTITY_ID` | NUMBER |  | Job (work order) |
| `ORGANIZATION_ID` | NUMBER |  | Organization |
| `STATUS_TYPE` | NUMBER |  | Status (1 unreleased, 3 released, 4 complete, 5 complete no charges, 6 on hold, 7 cancelled, 12 closed) |
| `PRIMARY_ITEM_ID` | NUMBER |  | Assembly (item to make) |
| `CLASS_CODE` | VARCHAR2 |  | Class |
| `DATE_CLOSED` | DATE |  | Date closed |
| `QUANTITY_COMPLETED` | NUMBER |  | Quantity completed |
| `SCHEDULED_START_DATE` | DATE |  | Scheduled start date |
| `START_QUANTITY` | NUMBER |  | Start quantity |
| `DATE_COMPLETED` | DATE |  | Date completed |
| `DATE_RELEASED` | DATE |  | Date released |
| `SCHEDULED_COMPLETION_DATE` | DATE |  | Scheduled completion date |
| `QUANTITY_SCRAPPED` | NUMBER |  | Quantity scrapped |
| `PROJECT_ID` | NUMBER |  | Project |
| `JOB_TYPE` | NUMBER |  | Job type (1 standard, 3 non-standard) |
| `LOT_NUMBER` | VARCHAR2 |  | Lot number |
| `MATERIAL_ACCOUNT` | NUMBER |  | Material account |
| `OUTSIDE_PROCESSING_ACCOUNT` | NUMBER |  | Outside processing account |
| `OVERHEAD_ACCOUNT` | NUMBER |  | Overhead account |
| `RESOURCE_ACCOUNT` | NUMBER |  | Resource account |
| `COMPLETION_SUBINVENTORY` | VARCHAR2 |  | Completion subinventory |
| `DESCRIPTION` | VARCHAR2 |  | Description |
| `FIRM_PLANNED_FLAG` | VARCHAR2 |  | Firm planned flag |
| `MAINTENANCE_OBJECT_ID` | NUMBER |  | Maintenance object |
| `MAINTENANCE_OBJECT_TYPE` | VARCHAR2 |  | Maintenance object type |
| `MATERIAL_OVERHEAD_ACCOUNT` | NUMBER |  | Material overhead account |
| `SCHEDULE_GROUP_ID` | NUMBER |  | Schedule group |
| `TASK_ID` | NUMBER |  | Task |
| `WIP_SUPPLY_TYPE` | NUMBER |  | WIP supply type |
| `PRIORITY` | NUMBER |  | Priority |
| `ASSET_GROUP_ID` | NUMBER |  | Asset group |
| `ASSET_NUMBER` | VARCHAR2 |  | Asset number |
| `BOM_REVISION` | VARCHAR2 |  | BOM revision |
| `BUILD_SEQUENCE` | NUMBER |  | Build sequence |
| `LINE_ID` | NUMBER |  | Production line |
| `OWNING_DEPARTMENT` | VARCHAR2 |  | Owning department |
| `REBUILD_ITEM_ID` | NUMBER |  | Rebuild item |
| `SERIALIZATION_START_OP` | NUMBER |  | Serialization start operation |
| `COMPLETION_LOCATOR_ID` | NUMBER |  | Completion locator |
| `PM_SCHEDULE_ID` | NUMBER |  | Source product schedule |
| `SOURCE_CODE` | VARCHAR2 |  | Source code |
| `SOURCE_LINE_ID` | NUMBER |  | Source line |
| `CREATED_BY` | NUMBER |  | Created by |
| `CREATION_DATE` | DATE |  | Creation date |
| `LAST_UPDATED_BY` | NUMBER |  | Last updated by |
| `LAST_UPDATE_DATE` | DATE |  | Last update date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `WIP_ENTITY_ID` | [`WIP_ENTITIES`](#wip_entities) | matches WIP_ENTITY_ID |
| `PRIMARY_ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | matches INVENTORY_ITEM_ID |
| `PROJECT_ID` | [`PA_PROJECTS_ALL`](19-proje.md#pa_projects_all) | matches PROJECT_ID |
| `MATERIAL_ACCOUNT` | [`GL_CODE_COMBINATIONS`](01-genel-muhasebe.md#gl_code_combinations) | matches CODE_COMBINATION_ID |
| `TASK_ID` | [`PA_TASKS`](19-proje.md#pa_tasks) | matches TASK_ID |
| `LINE_ID` | [`WIP_LINES`](#wip_lines) | matches LINE_ID |
| `COMPLETION_LOCATOR_ID` | [`MTL_ITEM_LOCATIONS`](13-stok-tanim.md#mtl_item_locations) | matches INVENTORY_LOCATION_ID |

## WIP_REQUIREMENT_OPERATIONS

Material requirements of a job

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ORGANIZATION_ID` | NUMBER |  | Organization |
| `WIP_ENTITY_ID` | NUMBER |  | Job (work order) |
| `INVENTORY_ITEM_ID` | NUMBER |  | Inventory item ID |
| `WIP_SUPPLY_TYPE` | NUMBER |  | WIP supply type |
| `QUANTITY_ISSUED` | NUMBER |  | Quantity issued |
| `OPERATION_SEQ_NUM` | NUMBER |  | Operation sequence number |
| `REQUIRED_QUANTITY` | NUMBER |  | Required quantity |
| `BASIS_TYPE` | VARCHAR2 |  | Basis type (item, lot) |
| `QUANTITY_PER_ASSEMBLY` | NUMBER |  | Quantity per assembly |
| `COMPONENT_YIELD_FACTOR` | NUMBER |  | Component yield factor |
| `DEPARTMENT_ID` | NUMBER |  | Department |
| `SUPPLY_LOCATOR_ID` | NUMBER |  | Supply locator |
| `DATE_REQUIRED` | DATE |  | Date required |
| `SUPPLY_SUBINVENTORY` | VARCHAR2 |  | Supply subinventory |
| `COMPONENT_SEQUENCE_ID` | NUMBER |  | Component sequence |
| `MRP_NET_FLAG` | VARCHAR2 |  | MRP net flag |
| `REPETITIVE_SCHEDULE_ID` | NUMBER |  | Repetitive schedule |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `WIP_ENTITY_ID` | [`WIP_ENTITIES`](#wip_entities) | matches WIP_ENTITY_ID |
| `INVENTORY_ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | matches INVENTORY_ITEM_ID |
| `DEPARTMENT_ID` | [`BOM_DEPARTMENTS`](#bom_departments) | matches DEPARTMENT_ID |
| `COMPONENT_SEQUENCE_ID` | [`BOM_COMPONENTS_B`](#bom_components_b) | matches COMPONENT_SEQUENCE_ID |

## WIP_OPERATIONS

Operations of a job

> Fields seen in queries, without a description: `COMPLETED`, `CUMULATIVE_SCRAP_QUANTITY`, `IN_QUEUE`, `REJECTED`, `RUNNING`, `SCRAPPED`, `TO_MOVE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `WIP_ENTITY_ID` | NUMBER |  | Job (work order) |
| `DEPARTMENT_ID` | NUMBER |  | Department |
| `OPERATION_SEQ_NUM` | NUMBER |  | Operation sequence number |
| `ORGANIZATION_ID` | NUMBER |  | Organization |
| `QUANTITY_COMPLETED` | NUMBER |  | Quantity completed |
| `STANDARD_OPERATION_ID` | NUMBER |  | Standard operation |
| `DESCRIPTION` | VARCHAR2 |  | Description |
| `FIRST_UNIT_START_DATE` | DATE |  | First unit start date |
| `LAST_UNIT_COMPLETION_DATE` | DATE |  | Last unit completion date |
| `QUANTITY_IN_QUEUE` | NUMBER |  | Quantity in queue |
| `QUANTITY_RUNNING` | NUMBER |  | Quantity running |
| `QUANTITY_WAITING_TO_MOVE` | NUMBER |  | Quantity waiting to move |
| `DATE_LAST_MOVED` | DATE |  | Date last moved |
| `QUANTITY_REJECTED` | NUMBER |  | Quantity rejected |
| `QUANTITY_SCRAPPED` | NUMBER |  | Quantity scrapped |
| `REPETITIVE_SCHEDULE_ID` | NUMBER |  | Repetitive schedule |
| `COUNT_POINT_TYPE` | VARCHAR2 |  | Count point type |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `WIP_ENTITY_ID` | [`WIP_ENTITIES`](#wip_entities) | matches WIP_ENTITY_ID |
| `DEPARTMENT_ID` | [`BOM_DEPARTMENTS`](#bom_departments) | matches DEPARTMENT_ID |
| `STANDARD_OPERATION_ID` | [`BOM_STANDARD_OPERATIONS`](#bom_standard_operations) | matches STANDARD_OPERATION_ID |

## WIP_OPERATION_RESOURCES

Resources of an operation

> Fields seen in queries, without a description: `APPLIED_RESOURCE_VALUE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ORGANIZATION_ID` | NUMBER |  | Organization |
| `WIP_ENTITY_ID` | NUMBER |  | Job (work order) |
| `RESOURCE_ID` | NUMBER |  | Resource (person, machine or labour) |
| `RESOURCE_SEQ_NUM` | NUMBER |  | Resource sequence number |
| `OPERATION_SEQ_NUM` | NUMBER |  | Operation sequence number |
| `APPLIED_RESOURCE_UNITS` | NUMBER |  | Applied resource units |
| `BASIS_TYPE` | VARCHAR2 |  | Basis type (item, lot) |
| `AUTOCHARGE_TYPE` | VARCHAR2 |  | Autocharge type |
| `USAGE_RATE_OR_AMOUNT` | NUMBER |  | Usage rate or amount |
| `ASSIGNED_UNITS` | NUMBER |  | Assigned units |
| `COMPLETION_DATE` | DATE |  | Completion date |
| `REPETITIVE_SCHEDULE_ID` | NUMBER |  | Repetitive schedule |
| `START_DATE` | DATE |  | Start date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `WIP_ENTITY_ID` | [`WIP_ENTITIES`](#wip_entities) | matches WIP_ENTITY_ID |
| `RESOURCE_ID` | [`BOM_RESOURCES`](#bom_resources) | matches RESOURCE_ID |

## WIP_TRANSACTIONS

Resource and cost transactions

> Fields seen in queries, without a description: `COMPLETION_TRANSACTION_ID`

**Primary key:** `TRANSACTION_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `TRANSACTION_ID` | NUMBER |  | Transaction |
| `WIP_ENTITY_ID` | NUMBER |  | Job (work order) |
| `OPERATION_SEQ_NUM` | NUMBER |  | Operation sequence number |
| `TRANSACTION_DATE` | DATE |  | Transaction date |
| `TRANSACTION_TYPE` | VARCHAR2 |  | Transaction type |
| `DEPARTMENT_ID` | NUMBER |  | Department |
| `ORGANIZATION_ID` | NUMBER |  | Organization |
| `RESOURCE_SEQ_NUM` | NUMBER |  | Resource sequence number |
| `PO_HEADER_ID` | NUMBER |  | Purchase order header |
| `PRIMARY_QUANTITY` | NUMBER |  | Quantity (primary unit) |
| `RCV_TRANSACTION_ID` | NUMBER |  | Receiving transaction |
| `RESOURCE_ID` | NUMBER |  | Resource (person, machine or labour) |
| `STANDARD_RATE_FLAG` | VARCHAR2 |  | Standard rate flag |
| `ACTUAL_RESOURCE_RATE` | NUMBER |  | Actual resource rate |
| `ACCT_PERIOD_ID` | NUMBER |  | Account period |
| `LINE_ID` | NUMBER |  | Production line |
| `STANDARD_RESOURCE_RATE` | NUMBER |  | Standard resource rate |
| `TRANSACTION_QUANTITY` | NUMBER |  | Transaction quantity |
| `TRANSACTION_UOM` | VARCHAR2 |  | Transaction unit |
| `ACTIVITY_ID` | NUMBER |  | Activity |
| `AUTOCHARGE_TYPE` | VARCHAR2 |  | Autocharge type |
| `PO_LINE_ID` | NUMBER |  | Purchase order line |
| `BASIS_TYPE` | VARCHAR2 |  | Basis type (item, lot) |
| `EMPLOYEE_ID` | NUMBER |  | Employee |
| `MOVE_TRANSACTION_ID` | NUMBER |  | Move transaction |
| `PM_COST_COLLECTED` | VARCHAR2 |  | Source product cost collected |
| `PROJECT_ID` | NUMBER |  | Project |
| `REFERENCE` | VARCHAR2 |  | Reference |
| `SOURCE_CODE` | VARCHAR2 |  | Source code |
| `TASK_ID` | NUMBER |  | Task |
| `USAGE_RATE_OR_AMOUNT` | NUMBER |  | Usage rate or amount |
| `CREATED_BY` | NUMBER |  | Created by |
| `CREATION_DATE` | DATE |  | Creation date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `WIP_ENTITY_ID` | [`WIP_ENTITIES`](#wip_entities) | matches WIP_ENTITY_ID |
| `DEPARTMENT_ID` | [`BOM_DEPARTMENTS`](#bom_departments) | matches DEPARTMENT_ID |
| `PO_HEADER_ID` | [`PO_HEADERS_ALL`](10-satinalma.md#po_headers_all) | matches PO_HEADER_ID |
| `RESOURCE_ID` | [`BOM_RESOURCES`](#bom_resources) | matches RESOURCE_ID |
| `PO_LINE_ID` | [`PO_LINES_ALL`](10-satinalma.md#po_lines_all) | matches PO_LINE_ID |
| `EMPLOYEE_ID` | [`PER_ALL_PEOPLE_F`](20-insan-kaynaklari.md#per_all_people_f) | matches PERSON_ID |
| `PROJECT_ID` | [`PA_PROJECTS_ALL`](19-proje.md#pa_projects_all) | matches PROJECT_ID |
| `TASK_ID` | [`PA_TASKS`](19-proje.md#pa_tasks) | matches TASK_ID |

## WIP_MOVE_TRANSACTIONS

Move transactions between operations

> Fields seen in queries, without a description: `FM_DEPARTMENT_ID`, `FM_INTRAOPERATION_STEP_TYPE`, `FM_OPERATION_CODE`, `OVERCOMPLETION_PRIMARY_QTY`, `OVERCOMPLETION_TRANSACTION_ID`, `OVERCOMPLETION_TRANSACTION_QTY`, `PRIMARY_UOM`, `SCRAP_ACCOUNT_ID`, `TO_DEPARTMENT_ID`, `TO_INTRAOPERATION_STEP_TYPE`, `TO_OPERATION_CODE`

**Primary key:** `TRANSACTION_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `TRANSACTION_ID` | NUMBER |  | Transaction |
| `FM_OPERATION_SEQ_NUM` | NUMBER |  | From operation sequence number |
| `TO_OPERATION_SEQ_NUM` | NUMBER |  | To operation sequence number |
| `WIP_ENTITY_ID` | NUMBER |  | Job (work order) |
| `LINE_ID` | NUMBER |  | Production line |
| `ORGANIZATION_ID` | NUMBER |  | Organization |
| `PRIMARY_ITEM_ID` | NUMBER |  | Assembly (item to make) |
| `PRIMARY_QUANTITY` | NUMBER |  | Quantity (primary unit) |
| `REASON_ID` | NUMBER |  | Reason |
| `REFERENCE` | VARCHAR2 |  | Reference |
| `SOURCE_CODE` | VARCHAR2 |  | Source code |
| `TRANSACTION_DATE` | DATE |  | Transaction date |
| `TRANSACTION_QUANTITY` | NUMBER |  | Transaction quantity |
| `TRANSACTION_UOM` | VARCHAR2 |  | Transaction unit |
| `CREATED_BY` | NUMBER |  | Created by |
| `CREATION_DATE` | DATE |  | Creation date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `WIP_ENTITY_ID` | [`WIP_ENTITIES`](#wip_entities) | matches WIP_ENTITY_ID |
| `PRIMARY_ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | matches INVENTORY_ITEM_ID |
| `REASON_ID` | [`MTL_TRANSACTION_REASONS`](14-stok-hareket.md#mtl_transaction_reasons) | matches REASON_ID |

## WIP_ACCOUNTING_CLASSES

WIP accounting classes

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CLASS_CODE` | VARCHAR2 |  | Class |
| `CLASS_TYPE` | VARCHAR2 |  | Class type |
| `ORGANIZATION_ID` | NUMBER |  | Organization |
| `MATERIAL_ACCOUNT` | NUMBER |  | Material account |
| `MATERIAL_OVERHEAD_ACCOUNT` | NUMBER |  | Material overhead account |
| `OUTSIDE_PROCESSING_ACCOUNT` | NUMBER |  | Outside processing account |
| `OVERHEAD_ACCOUNT` | NUMBER |  | Overhead account |
| `RESOURCE_ACCOUNT` | NUMBER |  | Resource account |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `MATERIAL_ACCOUNT` | [`GL_CODE_COMBINATIONS`](01-genel-muhasebe.md#gl_code_combinations) | matches CODE_COMBINATION_ID |

## WIP_LINES

Production lines

**Primary key:** `LINE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LINE_ID` | NUMBER |  | Production line |
| `LINE_CODE` | VARCHAR2 |  | Line code |
| `ORGANIZATION_ID` | NUMBER |  | Organization |
| `DESCRIPTION` | VARCHAR2 |  | Description |
| `DISABLE_DATE` | DATE |  | Disable date * |

## WIP_FLOW_SCHEDULES

Flow schedules

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CLASS_CODE` | VARCHAR2 |  | Class |
| `PRIMARY_ITEM_ID` | NUMBER |  | Assembly (item to make) |
| `QUANTITY_COMPLETED` | NUMBER |  | Quantity completed |
| `STATUS` | VARCHAR2 |  | Status |
| `WIP_ENTITY_ID` | NUMBER |  | Job (work order) * |
| `ORGANIZATION_ID` | NUMBER |  | Organization * |
| `SCHEDULE_NUMBER` | VARCHAR2 |  | Schedule number * |
| `PLANNED_QUANTITY` | NUMBER |  | Planned quantity * |
| `SCHEDULED_COMPLETION_DATE` | DATE |  | Scheduled completion date * |
| `LINE_ID` | NUMBER |  | Production line * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PRIMARY_ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | matches INVENTORY_ITEM_ID |
| `WIP_ENTITY_ID` | [`WIP_ENTITIES`](#wip_entities) | matches WIP_ENTITY_ID |
| `LINE_ID` | [`WIP_LINES`](#wip_lines) | matches LINE_ID |

## WIP_REPETITIVE_SCHEDULES

Repetitive schedules

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `FIRST_UNIT_START_DATE` | DATE |  | First unit start date |
| `STATUS_TYPE` | VARCHAR2 |  | Status (1 unreleased, 3 released, 4 complete, 5 complete no charges, 6 on hold, 7 cancelled, 12 closed) |
| `LINE_ID` | NUMBER |  | Production line |
| `ORGANIZATION_ID` | NUMBER |  | Organization |
| `REPETITIVE_SCHEDULE_ID` | NUMBER |  | Repetitive schedule |
| `WIP_ENTITY_ID` | NUMBER |  | Job (work order) |
| `BOM_REVISION` | VARCHAR2 |  | BOM revision |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `LINE_ID` | [`WIP_LINES`](#wip_lines) | matches LINE_ID |
| `WIP_ENTITY_ID` | [`WIP_ENTITIES`](#wip_entities) | matches WIP_ENTITY_ID |

## WIP_PARAMETERS

WIP parameters

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `MANDATORY_SCRAP_FLAG` | VARCHAR2 |  | Is a scrap account required? |
| `ORGANIZATION_ID` | NUMBER |  | Organization |
| `DEFAULT_DISCRETE_CLASS` | VARCHAR2 |  | Default job class * |
| `DEFAULT_PULL_SUPPLY_SUBINV` | VARCHAR2 |  | Default supply subinventory * |

## WIP_JOB_SCHEDULE_INTERFACE

Job import interface

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `INTERFACE_ID` | NUMBER |  | Interface record * |
| `GROUP_ID` | NUMBER |  | Import group * |
| `LOAD_TYPE` | VARCHAR2 |  | Load type * |
| `PROCESS_PHASE` | NUMBER |  | Processing phase * |
| `PROCESS_STATUS` | VARCHAR2 |  | Processing state * |
| `ORGANIZATION_ID` | NUMBER |  | Organization * |
| `JOB_NAME` | VARCHAR2 |  | Job name * |
| `PRIMARY_ITEM_ID` | NUMBER |  | Assembly (item to make) * |
| `START_QUANTITY` | NUMBER |  | Start quantity * |
| `FIRST_UNIT_START_DATE` | DATE |  | First unit start date * |
| `LAST_UNIT_COMPLETION_DATE` | DATE |  | Last unit completion date * |
| `STATUS_TYPE` | VARCHAR2 |  | Status (1 unreleased, 3 released, 4 complete, 5 complete no charges, 6 on hold, 7 cancelled, 12 closed) * |
| `CLASS_CODE` | VARCHAR2 |  | Class * |
| `WIP_ENTITY_ID` | NUMBER |  | Job (work order) * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PRIMARY_ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | matches INVENTORY_ITEM_ID |
| `WIP_ENTITY_ID` | [`WIP_ENTITIES`](#wip_entities) | matches WIP_ENTITY_ID |

## BOM_STRUCTURES_B

Bill of materials headers (release 12)

**Primary key:** `BILL_SEQUENCE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BILL_SEQUENCE_ID` | NUMBER |  | Bill of materials |
| `ALTERNATE_BOM_DESIGNATOR` | VARCHAR2 |  | Alternate BOM designator |
| `ORGANIZATION_ID` | NUMBER |  | Organization |
| `ASSEMBLY_ITEM_ID` | NUMBER |  | Assembly item |
| `ASSEMBLY_TYPE` | VARCHAR2 |  | Assembly type |
| `COMMON_ASSEMBLY_ITEM_ID` | NUMBER |  | Common assembly item |
| `IMPLEMENTATION_DATE` | DATE |  | Implementation date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ASSEMBLY_ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | matches INVENTORY_ITEM_ID |

## BOM_COMPONENTS_B

Bill of materials components (release 12)

**Primary key:** `COMPONENT_SEQUENCE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `COMPONENT_SEQUENCE_ID` | NUMBER |  | Component sequence |
| `ITEM_NUM` | NUMBER |  | Line (item) number |
| `BILL_SEQUENCE_ID` | NUMBER |  | Bill of materials |
| `COMPONENT_ITEM_ID` | NUMBER |  | Component item |
| `DISABLE_DATE` | DATE |  | Disable date |
| `EFFECTIVITY_DATE` | DATE |  | Effectivity date |
| `INCLUDE_IN_COST_ROLLUP` | NUMBER |  | Included in the cost rollup? |
| `WIP_SUPPLY_TYPE` | NUMBER |  | WIP supply type |
| `COMPONENT_QUANTITY` | NUMBER |  | Component quantity |
| `COMPONENT_YIELD_FACTOR` | NUMBER |  | Component yield factor |
| `OPERATION_SEQ_NUM` | NUMBER |  | Operation sequence number |
| `PLANNING_FACTOR` | NUMBER |  | Planning percentage |
| `SUPPLY_SUBINVENTORY` | VARCHAR2 |  | Supply subinventory |
| `BASIS_TYPE` | VARCHAR2 |  | Basis type (item, lot) |
| `SUPPLY_LOCATOR_ID` | NUMBER |  | Supply locator |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BILL_SEQUENCE_ID` | [`BOM_STRUCTURES_B`](#bom_structures_b) | matches BILL_SEQUENCE_ID |
| `COMPONENT_ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | matches INVENTORY_ITEM_ID |

## BOM_BILL_OF_MATERIALS

Bill of materials headers (older name, view)

> In release 12 the records are in `BOM_STRUCTURES_B`; this name is kept for backward compatibility.

> Fields seen in queries, without a description: `SPECIFIC_ASSEMBLY_COMMENT`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ASSEMBLY_ITEM_ID` | NUMBER |  | Assembly item |
| `BILL_SEQUENCE_ID` | NUMBER |  | Bill of materials |
| `ORGANIZATION_ID` | NUMBER |  | Organization |
| `ALTERNATE_BOM_DESIGNATOR` | VARCHAR2 |  | Alternate BOM designator |
| `ASSEMBLY_TYPE` | VARCHAR2 |  | Assembly type |
| `COMMON_ASSEMBLY_ITEM_ID` | NUMBER |  | Common assembly item |
| `COMMON_BILL_SEQUENCE_ID` | NUMBER |  | Common bill |
| `COMMON_ORGANIZATION_ID` | NUMBER |  | Organization of the common bill |
| `EFFECTIVITY_CONTROL` | NUMBER |  | Effectivity control (date, unit) |
| `IMPLEMENTATION_DATE` | DATE |  | Implementation date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ASSEMBLY_ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | matches INVENTORY_ITEM_ID |
| `BILL_SEQUENCE_ID` | [`BOM_STRUCTURES_B`](#bom_structures_b) | matches BILL_SEQUENCE_ID |

## BOM_INVENTORY_COMPONENTS

Bill of materials components (older name, view)

> In release 12 the records are in `BOM_COMPONENTS_B`; this name is kept for backward compatibility.

> Fields seen in queries, without a description: `ECO_FOR_PRODUCTION`, `FROM_END_ITEM_UNIT_NUMBER`, `OLD_COMPONENT_SEQUENCE_ID`, `TO_END_ITEM_UNIT_NUMBER`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BASIS_TYPE` | VARCHAR2 |  | Basis type (item, lot) |
| `BILL_SEQUENCE_ID` | NUMBER |  | Bill of materials |
| `COMPONENT_ITEM_ID` | NUMBER |  | Component item |
| `COMPONENT_QUANTITY` | NUMBER |  | Component quantity |
| `COMPONENT_SEQUENCE_ID` | NUMBER |  | Component sequence |
| `DISABLE_DATE` | DATE |  | Disable date |
| `OPERATION_SEQ_NUM` | NUMBER |  | Operation sequence number |
| `COMPONENT_YIELD_FACTOR` | NUMBER |  | Component yield factor |
| `EFFECTIVITY_DATE` | DATE |  | Effectivity date |
| `IMPLEMENTATION_DATE` | DATE |  | Implementation date |
| `ITEM_NUM` | NUMBER |  | Line (item) number |
| `PLANNING_FACTOR` | NUMBER |  | Planning percentage |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BILL_SEQUENCE_ID` | [`BOM_STRUCTURES_B`](#bom_structures_b) | matches BILL_SEQUENCE_ID |
| `COMPONENT_ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | matches INVENTORY_ITEM_ID |
| `COMPONENT_SEQUENCE_ID` | [`BOM_COMPONENTS_B`](#bom_components_b) | matches COMPONENT_SEQUENCE_ID |

## BOM_SUBSTITUTE_COMPONENTS

Substitute components

> Fields seen in queries, without a description: `ENFORCE_INT_REQUIREMENTS`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ACD_TYPE` | VARCHAR2 |  | Change type (1 add, 2 change, 3 disable) |
| `COMPONENT_SEQUENCE_ID` | NUMBER |  | Component sequence |
| `SUBSTITUTE_COMPONENT_ID` | NUMBER |  | Substitute item |
| `SUBSTITUTE_ITEM_QUANTITY` | NUMBER |  | Substitute quantity |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `COMPONENT_SEQUENCE_ID` | [`BOM_COMPONENTS_B`](#bom_components_b) | matches COMPONENT_SEQUENCE_ID |
| `SUBSTITUTE_COMPONENT_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | matches INVENTORY_ITEM_ID |

## BOM_OPERATIONAL_ROUTINGS

Routings

> Fields seen in queries, without a description: `CFM_ROUTING_FLAG`, `CTP_FLAG`, `MIXED_MODEL_MAP_FLAG`, `ROUTING_COMMENT`, `TOTAL_PRODUCT_CYCLE_TIME`

**Primary key:** `ROUTING_SEQUENCE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ROUTING_SEQUENCE_ID` | NUMBER |  | Routing sequence |
| `ORGANIZATION_ID` | NUMBER |  | Organization |
| `ALTERNATE_ROUTING_DESIGNATOR` | VARCHAR2 |  | Alternate routing designator |
| `ASSEMBLY_ITEM_ID` | NUMBER |  | Assembly item |
| `ROUTING_TYPE` | VARCHAR2 |  | Routing type |
| `COMMON_ASSEMBLY_ITEM_ID` | NUMBER |  | Common assembly item |
| `COMPLETION_LOCATOR_ID` | NUMBER |  | Completion locator |
| `COMPLETION_SUBINVENTORY` | VARCHAR2 |  | Completion subinventory |
| `LINE_ID` | NUMBER |  | Production line |
| `ORIGINAL_SYSTEM_REFERENCE` | VARCHAR2 |  | Original system reference |
| `PRIORITY` | NUMBER |  | Priority |
| `SERIALIZATION_START_OP` | NUMBER |  | Serialization start operation |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ASSEMBLY_ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | matches INVENTORY_ITEM_ID |
| `COMPLETION_LOCATOR_ID` | [`MTL_ITEM_LOCATIONS`](13-stok-tanim.md#mtl_item_locations) | matches INVENTORY_LOCATION_ID |

## BOM_OPERATION_SEQUENCES

Operations of a routing

> Fields seen in queries, without a description: `BACKFLUSH_FLAG`, `CHECK_SKILL`, `CUMULATIVE_YIELD`, `INCLUDE_IN_ROLLUP`, `LABOR_TIME_CALC`, `LABOR_TIME_USER`, `LINE_OP_SEQ_ID`, `MACHINE_TIME_CALC`, `MACHINE_TIME_USER`, `MINIMUM_TRANSFER_QUANTITY`, `NET_PLANNING_PERCENT`, `OPERATION_LEAD_TIME_PERCENT`, `OPTION_DEPENDENT_FLAG`, `PROCESS_OP_SEQ_ID`, `REFERENCE_FLAG`, `REVERSE_CUMULATIVE_YIELD`, `TOTAL_TIME_CALC`, `TOTAL_TIME_USER`, `YIELD`

**Primary key:** `OPERATION_SEQUENCE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `OPERATION_SEQUENCE_ID` | NUMBER |  | Operation sequence |
| `OPERATION_SEQ_NUM` | NUMBER |  | Operation sequence number |
| `ROUTING_SEQUENCE_ID` | NUMBER |  | Routing sequence |
| `DEPARTMENT_ID` | NUMBER |  | Department |
| `DISABLE_DATE` | DATE |  | Disable date |
| `EFFECTIVITY_DATE` | DATE |  | Effectivity date |
| `OPERATION_DESCRIPTION` | VARCHAR2 |  | Operation description |
| `CHANGE_NOTICE` | VARCHAR2 |  | Change notice |
| `COUNT_POINT_TYPE` | VARCHAR2 |  | Count point type |
| `IMPLEMENTATION_DATE` | DATE |  | Implementation date |
| `OPERATION_TYPE` | VARCHAR2 |  | Operation type |
| `ORIGINAL_SYSTEM_REFERENCE` | VARCHAR2 |  | Original system reference |
| `STANDARD_OPERATION_ID` | NUMBER |  | Standard operation |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ROUTING_SEQUENCE_ID` | [`BOM_OPERATIONAL_ROUTINGS`](#bom_operational_routings) | matches ROUTING_SEQUENCE_ID |
| `DEPARTMENT_ID` | [`BOM_DEPARTMENTS`](#bom_departments) | matches DEPARTMENT_ID |
| `STANDARD_OPERATION_ID` | [`BOM_STANDARD_OPERATIONS`](#bom_standard_operations) | matches STANDARD_OPERATION_ID |

## BOM_OPERATION_RESOURCES

Resources of a routing operation

> Fields seen in queries, without a description: `PRINCIPLE_FLAG`, `RESOURCE_OFFSET_PERCENT`, `SCHEDULE_FLAG`, `SCHEDULE_SEQ_NUM`, `SETUP_ID`, `SUBSTITUTE_GROUP_NUM`, `USAGE_RATE_OR_AMOUNT_INVERSE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BASIS_TYPE` | VARCHAR2 |  | Basis type (item, lot) |
| `RESOURCE_ID` | NUMBER |  | Resource (person, machine or labour) |
| `RESOURCE_SEQ_NUM` | NUMBER |  | Resource sequence number |
| `USAGE_RATE_OR_AMOUNT` | NUMBER |  | Usage rate or amount |
| `ACTIVITY_ID` | NUMBER |  | Activity |
| `ASSIGNED_UNITS` | NUMBER |  | Assigned units |
| `AUTOCHARGE_TYPE` | VARCHAR2 |  | Autocharge type |
| `OPERATION_SEQUENCE_ID` | NUMBER |  | Operation sequence |
| `ORIGINAL_SYSTEM_REFERENCE` | VARCHAR2 |  | Original system reference |
| `STANDARD_RATE_FLAG` | VARCHAR2 |  | Standard rate flag |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `RESOURCE_ID` | [`BOM_RESOURCES`](#bom_resources) | matches RESOURCE_ID |
| `OPERATION_SEQUENCE_ID` | [`BOM_OPERATION_SEQUENCES`](#bom_operation_sequences) | matches OPERATION_SEQUENCE_ID |

## BOM_STANDARD_OPERATIONS

Standard operations

**Primary key:** `STANDARD_OPERATION_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `STANDARD_OPERATION_ID` | NUMBER |  | Standard operation |
| `OPERATION_CODE` | VARCHAR2 |  | Operation code |
| `LINE_ID` | NUMBER |  | Production line |
| `OPERATION_TYPE` | VARCHAR2 |  | Operation type |
| `ORGANIZATION_ID` | NUMBER |  | Organization |
| `OPERATION_DESCRIPTION` | VARCHAR2 |  | Operation description |

## BOM_RESOURCES

Resources (machines, labour)

> Fields seen in queries, without a description: `RATE_VARIANCE_ACCOUNT`

**Primary key:** `RESOURCE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `RESOURCE_ID` | NUMBER |  | Resource (person, machine or labour) |
| `RESOURCE_CODE` | VARCHAR2 |  | Resource code |
| `UNIT_OF_MEASURE` | VARCHAR2 |  | Unit of measure |
| `COST_ELEMENT_ID` | NUMBER |  | Cost element |
| `DESCRIPTION` | VARCHAR2 |  | Description |
| `ORGANIZATION_ID` | NUMBER |  | Organization |
| `ALLOW_COSTS_FLAG` | VARCHAR2 |  | Allow costs flag |
| `DISABLE_DATE` | DATE |  | Disable date |
| `PURCHASE_ITEM_ID` | NUMBER |  | Purchased item |
| `RESOURCE_TYPE` | VARCHAR2 |  | Resource type |
| `ABSORPTION_ACCOUNT` | NUMBER |  | Absorption account |
| `DEFAULT_ACTIVITY_ID` | NUMBER |  | Default activity |
| `DEFAULT_BASIS_TYPE` | VARCHAR2 |  | Default basis type |
| `AUTOCHARGE_TYPE` | VARCHAR2 |  | Autocharge type |
| `FUNCTIONAL_CURRENCY_FLAG` | VARCHAR2 |  | Functional currency flag |
| `COST_CODE_TYPE` | VARCHAR2 |  | Cost code type |
| `STANDARD_RATE_FLAG` | VARCHAR2 |  | Standard rate flag |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `COST_ELEMENT_ID` | [`CST_COST_ELEMENTS`](15-maliyet.md#cst_cost_elements) | matches COST_ELEMENT_ID |

## BOM_DEPARTMENTS

Production departments

**Primary key:** `DEPARTMENT_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DEPARTMENT_ID` | NUMBER |  | Department |
| `DEPARTMENT_CODE` | VARCHAR2 |  | Department code |
| `DESCRIPTION` | VARCHAR2 |  | Description |
| `ORGANIZATION_ID` | NUMBER |  | Organization |
| `DEPARTMENT_CLASS_CODE` | VARCHAR2 |  | Department class |
| `DISABLE_DATE` | DATE |  | Disable date |

## BOM_DEPARTMENT_RESOURCES

Resources of a department

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DEPARTMENT_ID` | NUMBER |  | Department |
| `RESOURCE_ID` | NUMBER |  | Resource (person, machine or labour) |
| `AVAILABLE_24_HOURS_FLAG` | VARCHAR2 |  | Is it available 24 hours? |
| `CAPACITY_UNITS` | NUMBER |  | Number of capacity units * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DEPARTMENT_ID` | [`BOM_DEPARTMENTS`](#bom_departments) | matches DEPARTMENT_ID |
| `RESOURCE_ID` | [`BOM_RESOURCES`](#bom_resources) | matches RESOURCE_ID |

## BOM_CALENDAR_DATES

Dates of the workday calendar

> Fields seen in queries, without a description: `ORGANIZATION`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CALENDAR_CODE` | VARCHAR2 |  | Calendar code |
| `CALENDAR_DATE` | DATE |  | Calendar date |
| `EXCEPTION_SET_ID` | NUMBER |  | Exception set |
| `NEXT_SEQ_NUM` | NUMBER |  | Next sequence number |
| `SEQ_NUM` | NUMBER |  | Sequence no. |
| `PRIOR_SEQ_NUM` | NUMBER |  | Previous workday sequence |

## ENG_REVISED_ITEMS

Items on an engineering change order

> Fields seen in queries, without a description: `DESCRIPTIVE_TEXT`, `EARLY_SCHEDULE_DATE`, `MRP_ACTIVE`, `NEW_ROUTING_REVISION`, `UPDATE_WIP`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DISPOSITION_TYPE` | VARCHAR2 |  | Disposition of existing stock |
| `IMPLEMENTATION_DATE` | DATE |  | Implementation date |
| `NEW_ITEM_REVISION` | VARCHAR2 |  | New item revision |
| `ORGANIZATION_ID` | NUMBER |  | Organization |
| `REVISED_ITEM_ID` | NUMBER |  | Revised item |
| `REVISED_ITEM_SEQUENCE_ID` | NUMBER |  | Revised item record |
| `SCHEDULED_DATE` | DATE |  | Scheduled effective date |
| `STATUS_TYPE` | VARCHAR2 |  | Status of the revised item |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `REVISED_ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | matches INVENTORY_ITEM_ID |

## ENG_ENGINEERING_CHANGES

Engineering change orders

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `APPROVAL_STATUS_TYPE` | VARCHAR2 |  | Approval status code |
| `CHANGE_NOTICE` | VARCHAR2 |  | Change notice |
| `CHANGE_ORDER_TYPE_ID` | NUMBER |  | Change order type |
| `DESCRIPTION` | VARCHAR2 |  | Description |
| `ESTIMATED_ENG_COST` | NUMBER |  | Estimated engineering cost |
| `ESTIMATED_MFG_COST` | NUMBER |  | Estimated manufacturing cost |
| `ORGANIZATION_ID` | NUMBER |  | Organization |
| `PRIORITY_CODE` | VARCHAR2 |  | Priority code |
| `REASON_CODE` | VARCHAR2 |  | Reason |
| `REQUESTOR_ID` | NUMBER |  | Requester |
| `RESPONSIBLE_ORGANIZATION_ID` | NUMBER |  | Responsible department |
| `STATUS_TYPE` | VARCHAR2 |  | Status of the change order |

## QA_PLANS

Quality collection plans

**Primary key:** `PLAN_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PLAN_ID` | NUMBER |  | Plan |
| `NAME` | VARCHAR2 |  | Name |
| `DESCRIPTION` | VARCHAR2 |  | Description |
| `ORGANIZATION_ID` | NUMBER |  | Organization |
| `PLAN_TYPE_CODE` | VARCHAR2 |  | Plan type |
| `EFFECTIVE_FROM` | DATE |  | Effective from |
| `EFFECTIVE_TO` | DATE |  | Effective to |

## QA_RESULTS

Quality results

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `OCCURRENCE` | NUMBER |  | Occurrence |
| `PLAN_ID` | NUMBER |  | Plan |
| `COLLECTION_ID` | NUMBER |  | Quality collection |
| `ORGANIZATION_ID` | NUMBER |  | Organization |
| `ITEM_ID` | NUMBER |  | Item (ID) * |
| `LOT_NUMBER` | VARCHAR2 |  | Lot number * |
| `CREATION_DATE` | DATE |  | Creation date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PLAN_ID` | [`QA_PLANS`](#qa_plans) | matches PLAN_ID |
| `ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | matches INVENTORY_ITEM_ID |

## QA_CHARS

Quality collection elements

> Fields seen in queries, without a description: `SQL_VALIDATION_STRING`

**Primary key:** `CHAR_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CHAR_ID` | NUMBER |  | Collection element |
| `NAME` | VARCHAR2 |  | Name |
| `DATATYPE` | VARCHAR2 |  | Data type |
| `CHAR_CONTEXT_FLAG` | VARCHAR2 |  | Is it context? |
| `CHAR_TYPE_CODE` | VARCHAR2 |  | Collection element type |
| `UOM_CODE` | VARCHAR2 |  | Unit code |
| `DATA_ENTRY_HINT` | VARCHAR2 |  | Data entry hint |
| `DECIMAL_PRECISION` | NUMBER |  | Decimal precision |
| `DEFAULT_VALUE` | VARCHAR2 |  | Default value |
| `DISPLAY_LENGTH` | NUMBER |  | Display length |
| `PROMPT` | VARCHAR2 |  | Prompt |

## QA_SPECS

Quality specifications

**Primary key:** `SPEC_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `SPEC_ID` | NUMBER |  | Specification * |
| `SPEC_NAME` | VARCHAR2 |  | Specification name * |
| `ORGANIZATION_ID` | NUMBER |  | Organization * |
| `ITEM_ID` | NUMBER |  | Item (ID) * |
| `ITEM_REVISION` | VARCHAR2 |  | Item revision * |
| `VENDOR_ID` | NUMBER |  | Vendor * |
| `CUSTOMER_ID` | NUMBER |  | Customer * |
| `EFFECTIVE_FROM` | DATE |  | Effective from * |
| `EFFECTIVE_TO` | DATE |  | Effective to * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | matches INVENTORY_ITEM_ID |
| `VENDOR_ID` | [`AP_SUPPLIERS`](04-tedarikci.md#ap_suppliers) | matches VENDOR_ID |
| `CUSTOMER_ID` | [`HZ_CUST_ACCOUNTS`](06-musteri.md#hz_cust_accounts) | matches CUST_ACCOUNT_ID |

## EAM_PM_SCHEDULINGS

Preventive maintenance schedules (eAM)

> Fields seen in queries, without a description: `ACTIVITY_ASSOCIATION_ID`, `AUTO_INSTANTIATION_FLAG`, `DEFAULT_IMPLEMENT`, `FROM_EFFECTIVE_DATE`, `GENERATE_WO_STATUS`, `INCLUDE_MANUAL`, `NON_SCHEDULED_FLAG`, `RESCHEDULING_POINT`, `SCHEDULING_METHOD_CODE`, `SET_NAME_ID`, `TMPL_FLAG`, `TO_EFFECTIVE_DATE`, `WHICHEVER_FIRST`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `NAME` | VARCHAR2 |  | Name |
| `DAY_TOLERANCE` | NUMBER |  | Day tolerance |
| `LEAD_TIME` | NUMBER |  | Lead time (days) |
| `PM_SCHEDULE_ID` | NUMBER |  | Source product schedule |
| `TYPE_CODE` | VARCHAR2 |  | Type |

## WIP_EAM_WORK_REQUESTS

Maintenance work requests (eAM)

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `WORK_REQUEST_ID` | NUMBER |  | Work request * |
| `WORK_REQUEST_NUMBER` | VARCHAR2 |  | Work request number * |
| `ASSET_NUMBER` | VARCHAR2 |  | Asset number * |
| `ORGANIZATION_ID` | NUMBER |  | Organization * |
| `WORK_REQUEST_STATUS_ID` | NUMBER |  | Work request status * |
| `WORK_REQUEST_TYPE_ID` | NUMBER |  | Work request type * |
| `WORK_REQUEST_OWNING_DEPT` | VARCHAR2 |  | Department that owns the request * |
| `WIP_ENTITY_ID` | NUMBER |  | Job (work order) * |
| `DESCRIPTION` | VARCHAR2 |  | Description * |
| `CREATED_BY` | NUMBER |  | Created by |
| `CREATION_DATE` | DATE |  | Creation date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `WIP_ENTITY_ID` | [`WIP_ENTITIES`](#wip_entities) | matches WIP_ENTITY_ID |
