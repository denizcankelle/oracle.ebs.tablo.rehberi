# Projects (PA)

[← Home](../README.md) · [Türkçe](../../moduller/19-proje.md) · 28 tables

| Table | Description |
|---|---|
| [`PA_PROJECTS_ALL`](#pa_projects_all) | Projects |
| [`PA_TASKS`](#pa_tasks) | Project tasks |
| [`PA_PROJECT_TYPES_ALL`](#pa_project_types_all) | Project types |
| [`PA_PROJECT_STATUSES`](#pa_project_statuses) | Project and document statuses |
| [`PA_PROJECT_CUSTOMERS`](#pa_project_customers) | Customers of a project |
| [`PA_PROJECT_PLAYERS`](#pa_project_players) | Team members of a project |
| [`PA_PROJECT_PARTIES`](#pa_project_parties) | Parties and roles of a project |
| [`PA_PROJECT_CLASSES`](#pa_project_classes) | Project classifications |
| [`PA_EXPENDITURES_ALL`](#pa_expenditures_all) | Expenditures |
| [`PA_EXPENDITURE_ITEMS_ALL`](#pa_expenditure_items_all) | Expenditure items |
| [`PA_EXPENDITURE_TYPES`](#pa_expenditure_types) | Expenditure types |
| [`PA_EXPENDITURE_CATEGORIES`](#pa_expenditure_categories) | Expenditure categories |
| [`PA_COST_DISTRIBUTION_LINES_ALL`](#pa_cost_distribution_lines_all) | Cost distribution lines |
| [`PA_TRANSACTION_SOURCES`](#pa_transaction_sources) | Transaction sources |
| [`PA_TRANSACTION_INTERFACE_ALL`](#pa_transaction_interface_all) | Project transaction import interface |
| [`PA_BUDGET_VERSIONS`](#pa_budget_versions) | Project budget versions |
| [`PA_BUDGET_LINES`](#pa_budget_lines) | Project budget lines |
| [`PA_BUDGET_TYPES`](#pa_budget_types) | Budget types |
| [`PA_RESOURCE_ASSIGNMENTS`](#pa_resource_assignments) | Resource assignments in budgets |
| [`PA_AGREEMENTS_ALL`](#pa_agreements_all) | Project agreements |
| [`PA_PROJECT_FUNDINGS`](#pa_project_fundings) | Project funding |
| [`PA_EVENTS`](#pa_events) | Project events (billing, revenue) |
| [`PA_DRAFT_INVOICES_ALL`](#pa_draft_invoices_all) | Draft project invoices |
| [`PA_DRAFT_INVOICE_ITEMS`](#pa_draft_invoice_items) | Draft invoice lines |
| [`PA_DRAFT_REVENUES_ALL`](#pa_draft_revenues_all) | Draft project revenues |
| [`PA_CUST_REV_DIST_LINES_ALL`](#pa_cust_rev_dist_lines_all) | Revenue distribution lines |
| [`PA_PROJECT_ASSETS_ALL`](#pa_project_assets_all) | Project assets |
| [`PA_PERIODS_ALL`](#pa_periods_all) | Project periods |

## PA_PROJECTS_ALL

Projects

> Holds all operating units together: filter on `ORG_ID`.

> Fields seen in queries, without a description: `ENABLE_TOP_TASK_CUSTOMER_FLAG`, `OUTPUT_TAX_CODE`, `PROJFUNC_CURRENCY_CODE`

**Primary key:** `PROJECT_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PROJECT_ID` | NUMBER |  | Project |
| `NAME` | VARCHAR2 |  | Name |
| `ORG_ID` | NUMBER |  | Operating unit (org_id) |
| `PROJECT_STATUS_CODE` | VARCHAR2 |  | Project status |
| `CARRYING_OUT_ORGANIZATION_ID` | NUMBER |  | Carrying out organization |
| `PROJECT_TYPE` | VARCHAR2 |  | Project type |
| `COMPLETION_DATE` | DATE |  | Completion date |
| `START_DATE` | DATE |  | Start date |
| `DISTRIBUTION_RULE` | VARCHAR2 |  | Distribution rule |
| `CREATED_FROM_PROJECT_ID` | NUMBER |  | Source project template |
| `PROJECT_NUMBER` | VARCHAR2 |  | Project number |
| `DESCRIPTION` | VARCHAR2 |  | Description |
| `COST_IND_RATE_SCH_ID` | NUMBER |  | Burden rate schedule for costs |
| `PROJECT_CURRENCY_CODE` | VARCHAR2 |  | Project currency |
| `TEMPLATE_FLAG` | VARCHAR2 |  | Template flag |
| `LONG_NAME` | VARCHAR2 |  | Long name |
| `SEGMENT1` | VARCHAR2 |  | Number of the project |
| `CREATED_BY` | NUMBER |  | Created by |
| `CREATION_DATE` | DATE |  | Creation date |
| `LAST_UPDATED_BY` | NUMBER |  | Last updated by |
| `LAST_UPDATE_DATE` | DATE |  | Last update date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | matches ORGANIZATION_ID |
| `PROJECT_STATUS_CODE` | [`PA_PROJECT_STATUSES`](#pa_project_statuses) | matches PROJECT_STATUS_CODE |
| `PROJECT_CURRENCY_CODE` | [`FND_CURRENCIES`](21-kurulus.md#fnd_currencies) | matches CURRENCY_CODE |

## PA_TASKS

Project tasks

> Fields seen in queries, without a description: `LABOR_SCH_TYPE`, `NON_LABOR_SCH_TYPE`, `READY_TO_BILL_FLAG`, `READY_TO_DISTRIBUTE_FLAG`, `TASK_MANAGER_PERSON_ID`

**Primary key:** `TASK_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `TASK_ID` | NUMBER |  | Task |
| `TASK_NUMBER` | VARCHAR2 |  | Task number |
| `TASK_NAME` | VARCHAR2 |  | Task name |
| `PROJECT_ID` | NUMBER |  | Project |
| `COMPLETION_DATE` | DATE |  | Completion date |
| `START_DATE` | DATE |  | Start date |
| `CARRYING_OUT_ORGANIZATION_ID` | NUMBER |  | Carrying out organization |
| `CHARGEABLE_FLAG` | VARCHAR2 |  | Chargeable flag |
| `PARENT_TASK_ID` | NUMBER |  | Parent task |
| `SERVICE_TYPE_CODE` | VARCHAR2 |  | Service type |
| `BILLABLE_FLAG` | VARCHAR2 |  | Billable flag |
| `COST_IND_RATE_SCH_ID` | NUMBER |  | Burden rate schedule for costs |
| `CUSTOMER_ID` | NUMBER |  | Customer |
| `DESCRIPTION` | VARCHAR2 |  | Description |
| `TOP_TASK_ID` | NUMBER |  | Top task |
| `CREATED_BY` | NUMBER |  | Created by |
| `CREATION_DATE` | DATE |  | Creation date |
| `LAST_UPDATED_BY` | NUMBER |  | Last updated by |
| `LAST_UPDATE_DATE` | DATE |  | Last update date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PROJECT_ID` | [`PA_PROJECTS_ALL`](#pa_projects_all) | matches PROJECT_ID |
| `PARENT_TASK_ID` | [`PA_TASKS`](#pa_tasks) | matches TASK_ID (same table) |
| `CUSTOMER_ID` | [`HZ_CUST_ACCOUNTS`](06-musteri.md#hz_cust_accounts) | matches CUST_ACCOUNT_ID |
| `TOP_TASK_ID` | [`PA_TASKS`](#pa_tasks) | matches TASK_ID (same table) |

## PA_PROJECT_TYPES_ALL

Project types

> Holds all operating units together: filter on `ORG_ID`.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PROJECT_TYPE` | VARCHAR2 |  | Project type |
| `ORG_ID` | NUMBER |  | Operating unit (org_id) |
| `PROJECT_TYPE_CLASS_CODE` | VARCHAR2 |  | Project type class (indirect, capital, contract) |
| `BURDEN_COST_FLAG` | VARCHAR2 |  | Is burden applied? * |
| `END_DATE_ACTIVE` | DATE |  | End date active * |
| `SERVICE_TYPE_CODE` | VARCHAR2 |  | Service type * |
| `START_DATE_ACTIVE` | DATE |  | Start date active * |
| `CREATED_BY` | NUMBER |  | Created by |
| `CREATION_DATE` | DATE |  | Creation date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | matches ORGANIZATION_ID |

## PA_PROJECT_STATUSES

Project and document statuses

**Primary key:** `PROJECT_STATUS_CODE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PROJECT_STATUS_CODE` | VARCHAR2 |  | Project status |
| `PROJECT_STATUS_NAME` | VARCHAR2 |  | Project status name |
| `PROJECT_SYSTEM_STATUS_CODE` | VARCHAR2 |  | Project system status |
| `STATUS_TYPE` | VARCHAR2 |  | Status type * |

## PA_PROJECT_CUSTOMERS

Customers of a project

> Fields seen in queries, without a description: `DEFAULT_TOP_TASK_CUST_FLAG`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CUSTOMER_ID` | NUMBER |  | Customer |
| `PROJECT_ID` | NUMBER |  | Project |
| `PROJECT_RELATIONSHIP_CODE` | VARCHAR2 |  | Relationship of the customer to the project |
| `BILL_TO_ADDRESS_ID` | NUMBER |  | Bill to address * |
| `CUSTOMER_BILL_SPLIT` | NUMBER |  | Customer billing share (percent) * |
| `RECEIVER_TASK_ID` | NUMBER |  | Receiver task * |
| `CREATION_DATE` | DATE |  | Creation date |
| `LAST_UPDATED_BY` | NUMBER |  | Last updated by |
| `LAST_UPDATE_DATE` | DATE |  | Last update date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CUSTOMER_ID` | [`HZ_CUST_ACCOUNTS`](06-musteri.md#hz_cust_accounts) | matches CUST_ACCOUNT_ID |
| `PROJECT_ID` | [`PA_PROJECTS_ALL`](#pa_projects_all) | matches PROJECT_ID |

## PA_PROJECT_PLAYERS

Team members of a project

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `END_DATE_ACTIVE` | DATE |  | End date active |
| `PERSON_ID` | NUMBER |  | Person |
| `PROJECT_ID` | NUMBER |  | Project |
| `PROJECT_ROLE_TYPE` | VARCHAR2 |  | Project role type |
| `START_DATE_ACTIVE` | DATE |  | Start date active |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PERSON_ID` | [`PER_ALL_PEOPLE_F`](20-insan-kaynaklari.md#per_all_people_f) | matches PERSON_ID |
| `PROJECT_ID` | [`PA_PROJECTS_ALL`](#pa_projects_all) | matches PROJECT_ID |

## PA_PROJECT_PARTIES

Parties and roles of a project

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `RESOURCE_SOURCE_ID` | NUMBER |  | Resource source |
| `END_DATE_ACTIVE` | DATE |  | End date active * |
| `OBJECT_ID` | NUMBER |  | Object * |
| `PROJECT_ROLE_ID` | NUMBER |  | Project role * |
| `START_DATE_ACTIVE` | DATE |  | Start date active * |
| `CREATED_BY` | NUMBER |  | Created by |
| `CREATION_DATE` | DATE |  | Creation date |
| `LAST_UPDATED_BY` | NUMBER |  | Last updated by |
| `LAST_UPDATE_DATE` | DATE |  | Last update date |

## PA_PROJECT_CLASSES

Project classifications

> Fields seen in queries, without a description: `CODE_PERCENTAGE`, `RECORD_VERSION_NUMBER`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CLASS_CATEGORY` | VARCHAR2 |  | Class category |
| `CLASS_CODE` | VARCHAR2 |  | Class |
| `PROJECT_ID` | NUMBER |  | Project |
| `ATTRIBUTE_CATEGORY` | VARCHAR2 |  | Attribute category * |
| `OBJECT_ID` | NUMBER |  | Object * |
| `OBJECT_TYPE` | VARCHAR2 |  | Object type * |
| `CREATED_BY` | NUMBER |  | Created by |
| `CREATION_DATE` | DATE |  | Creation date |
| `LAST_UPDATED_BY` | NUMBER |  | Last updated by |
| `LAST_UPDATE_DATE` | DATE |  | Last update date |
| `LAST_UPDATE_LOGIN` | NUMBER |  | Last update login |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PROJECT_ID` | [`PA_PROJECTS_ALL`](#pa_projects_all) | matches PROJECT_ID |

## PA_EXPENDITURES_ALL

Expenditures

> Holds all operating units together: filter on `ORG_ID`.

**Primary key:** `EXPENDITURE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `EXPENDITURE_ID` | NUMBER |  | Expenditure |
| `INCURRED_BY_PERSON_ID` | NUMBER |  | Incurred by person |
| `EXPENDITURE_GROUP` | VARCHAR2 |  | Expenditure group |
| `EXPENDITURE_CLASS_CODE` | VARCHAR2 |  | Expenditure class |
| `EXPENDITURE_STATUS_CODE` | VARCHAR2 |  | Expenditure status |
| `EXPENDITURE_ENDING_DATE` | DATE |  | Expenditure ending date |
| `INCURRED_BY_ORGANIZATION_ID` | NUMBER |  | Incurred by organization |
| `ORG_ID` | NUMBER |  | Operating unit (org_id) |
| `REQUEST_ID` | NUMBER |  | Request |
| `CREATED_BY` | NUMBER |  | Created by |
| `CREATION_DATE` | DATE |  | Creation date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | matches ORGANIZATION_ID |

## PA_EXPENDITURE_ITEMS_ALL

Expenditure items

> Holds all operating units together: filter on `ORG_ID`.

> Fields seen in queries, without a description: `ACCT_CURRENCY_CODE`, `ADJUSTED_EXPENDITURE_ITEM_ID`, `BILL_RATE`, `CAPITAL_EVENT_ID`, `COST_DISTRIBUTED_FLAG`, `COST_DIST_REJECTION_CODE`, `DENOM_CURRENCY_CODE`, `DENOM_RAW_COST`, `NET_ZERO_ADJUSTMENT_FLAG`, `OVERRIDE_TO_ORGANIZATION_ID`, `PROJECT_RAW_COST`, `RAW_COST_RATE`, `REVENUE_HOLD_FLAG`, `TRANSFERRED_FROM_EXP_ITEM_ID`

**Primary key:** `EXPENDITURE_ITEM_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `EXPENDITURE_ITEM_ID` | NUMBER |  | Expenditure item |
| `PROJECT_ID` | NUMBER |  | Project |
| `EXPENDITURE_TYPE` | VARCHAR2 |  | Expenditure type |
| `TASK_ID` | NUMBER |  | Task |
| `QUANTITY` | NUMBER |  | Quantity |
| `EXPENDITURE_ID` | NUMBER |  | Expenditure |
| `EXPENDITURE_ITEM_DATE` | DATE |  | Expenditure item date |
| `TRANSACTION_SOURCE` | VARCHAR2 |  | Transaction source |
| `SYSTEM_LINKAGE_FUNCTION` | VARCHAR2 |  | Expenditure function |
| `RAW_COST` | NUMBER |  | Raw cost |
| `ORG_ID` | NUMBER |  | Operating unit (org_id) |
| `ORIG_TRANSACTION_REFERENCE` | VARCHAR2 |  | Original transaction reference |
| `DOCUMENT_HEADER_ID` | NUMBER |  | Document header |
| `BILLABLE_FLAG` | VARCHAR2 |  | Billable flag |
| `BURDEN_COST` | NUMBER |  | Burden cost |
| `DOCUMENT_DISTRIBUTION_ID` | NUMBER |  | Document distribution |
| `ORGANIZATION_ID` | NUMBER |  | Organization |
| `REQUEST_ID` | NUMBER |  | Request |
| `UNIT_OF_MEASURE` | VARCHAR2 |  | Unit of measure |
| `ATTRIBUTE_CATEGORY` | VARCHAR2 |  | Attribute category * |
| `BILL_HOLD_FLAG` | VARCHAR2 |  | Bill hold flag * |
| `INVENTORY_ITEM_ID` | NUMBER |  | Inventory item ID * |
| `CREATED_BY` | NUMBER |  | Created by |
| `CREATION_DATE` | DATE |  | Creation date |
| `LAST_UPDATED_BY` | NUMBER |  | Last updated by |
| `LAST_UPDATE_DATE` | DATE |  | Last update date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PROJECT_ID` | [`PA_PROJECTS_ALL`](#pa_projects_all) | matches PROJECT_ID |
| `EXPENDITURE_TYPE` | [`PA_EXPENDITURE_TYPES`](#pa_expenditure_types) | matches EXPENDITURE_TYPE |
| `TASK_ID` | [`PA_TASKS`](#pa_tasks) | matches TASK_ID |
| `EXPENDITURE_ID` | [`PA_EXPENDITURES_ALL`](#pa_expenditures_all) | matches EXPENDITURE_ID |
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | matches ORGANIZATION_ID |
| `INVENTORY_ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | matches INVENTORY_ITEM_ID |

## PA_EXPENDITURE_TYPES

Expenditure types

> Fields seen in queries, without a description: `REVENUE_CATEGORY_CODE`

**Primary key:** `EXPENDITURE_TYPE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `EXPENDITURE_TYPE` | VARCHAR2 |  | Expenditure type |
| `EXPENDITURE_CATEGORY` | VARCHAR2 |  | Expenditure category |
| `DESCRIPTION` | VARCHAR2 |  | Description |
| `UNIT_OF_MEASURE` | VARCHAR2 |  | Unit of measure |
| `END_DATE_ACTIVE` | DATE |  | End date active |
| `START_DATE_ACTIVE` | DATE |  | Start date active |
| `CREATED_BY` | NUMBER |  | Created by |
| `CREATION_DATE` | DATE |  | Creation date |
| `LAST_UPDATED_BY` | NUMBER |  | Last updated by |
| `LAST_UPDATE_DATE` | DATE |  | Last update date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `EXPENDITURE_CATEGORY` | [`PA_EXPENDITURE_CATEGORIES`](#pa_expenditure_categories) | matches EXPENDITURE_CATEGORY |

## PA_EXPENDITURE_CATEGORIES

Expenditure categories

**Primary key:** `EXPENDITURE_CATEGORY`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `EXPENDITURE_CATEGORY` | VARCHAR2 |  | Expenditure category * |
| `DESCRIPTION` | VARCHAR2 |  | Description * |
| `START_DATE_ACTIVE` | DATE |  | Start date active * |
| `END_DATE_ACTIVE` | DATE |  | End date active * |

## PA_COST_DISTRIBUTION_LINES_ALL

Cost distribution lines

> Fields seen in queries, without a description: `ACCT_BURDENED_COST`, `CR_CODE_COMBINATION_ID`, `PA_PERIOD_NAME`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `EXPENDITURE_ITEM_ID` | NUMBER |  | Expenditure item |
| `AMOUNT` | NUMBER |  | Amount |
| `DR_CODE_COMBINATION_ID` | NUMBER |  | Debit account |
| `LINE_TYPE` | VARCHAR2 |  | Line type |
| `TRANSFER_STATUS_CODE` | VARCHAR2 |  | Transfer status |
| `BURDENED_COST` | NUMBER |  | Burdened cost |
| `GL_DATE` | DATE |  | Accounting (GL) date |
| `LINE_NUM` | NUMBER |  | Line number |
| `TRANSFERRED_DATE` | DATE |  | Transferred date |
| `REQUEST_ID` | NUMBER |  | Request * |
| `TRANSFER_REJECTION_REASON` | VARCHAR2 |  | Transfer rejection reason * |
| `CREATED_BY` | NUMBER |  | Created by |
| `CREATION_DATE` | DATE |  | Creation date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `EXPENDITURE_ITEM_ID` | [`PA_EXPENDITURE_ITEMS_ALL`](#pa_expenditure_items_all) | matches EXPENDITURE_ITEM_ID |

## PA_TRANSACTION_SOURCES

Transaction sources

> Fields seen in queries, without a description: `ALLOW_ADJUSTMENTS_FLAG`, `ALLOW_DUPLICATE_REFERENCE_FLAG`, `CC_PROCESS_FLAG`, `PURGEABLE_FLAG`, `SKIP_TC_VALIDATION_FLAG`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `TRANSACTION_SOURCE` | VARCHAR2 |  | Transaction source |
| `USER_TRANSACTION_SOURCE` | VARCHAR2 |  | User transaction source |
| `BATCH_SIZE` | NUMBER |  | Batch size |
| `GL_ACCOUNTED_FLAG` | VARCHAR2 |  | GL accounted flag |
| `MODIFY_INTERFACE_FLAG` | VARCHAR2 |  | Can the interface record be changed? |
| `CREATED_BY` | NUMBER |  | Created by |
| `CREATION_DATE` | DATE |  | Creation date |
| `LAST_UPDATED_BY` | NUMBER |  | Last updated by |
| `LAST_UPDATE_DATE` | DATE |  | Last update date |

## PA_TRANSACTION_INTERFACE_ALL

Project transaction import interface

> Holds all operating units together: filter on `ORG_ID`.

> Fields seen in queries, without a description: `ACCT_RAW_COST`, `EXPENDITURE_COMMENT`, `TRANSACTION_REJECTION_CODE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `EXPENDITURE_ITEM_DATE` | DATE |  | Expenditure item date |
| `TRANSACTION_SOURCE` | VARCHAR2 |  | Transaction source |
| `BATCH_NAME` | VARCHAR2 |  | Batch name |
| `EXPENDITURE_TYPE` | VARCHAR2 |  | Expenditure type |
| `ORG_ID` | NUMBER |  | Operating unit (org_id) |
| `ORIG_TRANSACTION_REFERENCE` | VARCHAR2 |  | Original transaction reference |
| `PROJECT_NUMBER` | VARCHAR2 |  | Project number |
| `TASK_NUMBER` | VARCHAR2 |  | Task number |
| `TRANSACTION_STATUS_CODE` | VARCHAR2 |  | Transaction status |
| `EXPENDITURE_ID` | NUMBER |  | Expenditure * |
| `RAW_COST` | NUMBER |  | Raw cost * |
| `CREATED_BY` | NUMBER |  | Created by |
| `CREATION_DATE` | DATE |  | Creation date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `EXPENDITURE_TYPE` | [`PA_EXPENDITURE_TYPES`](#pa_expenditure_types) | matches EXPENDITURE_TYPE |
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | matches ORGANIZATION_ID |
| `EXPENDITURE_ID` | [`PA_EXPENDITURES_ALL`](#pa_expenditures_all) | matches EXPENDITURE_ID |

## PA_BUDGET_VERSIONS

Project budget versions

> Fields seen in queries, without a description: `BASELINED_DATE`, `CURRENT_ORIGINAL_FLAG`, `FIN_PLAN_TYPE_ID`, `FIRST_BUDGET_PERIOD`, `ORIGINAL_FLAG`, `RESOURCE_LIST_ID`, `WF_STATUS_CODE`, `WP_VERSION_FLAG`

**Primary key:** `BUDGET_VERSION_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BUDGET_VERSION_ID` | NUMBER |  | Budget version |
| `PROJECT_ID` | NUMBER |  | Project |
| `BUDGET_STATUS_CODE` | VARCHAR2 |  | Budget status |
| `BUDGET_TYPE_CODE` | VARCHAR2 |  | Budget type |
| `BUDGET_ENTRY_METHOD_CODE` | VARCHAR2 |  | Budget entry method |
| `BURDENED_COST` | NUMBER |  | Burdened cost |
| `CHANGE_REASON_CODE` | VARCHAR2 |  | Change reason |
| `CURRENT_FLAG` | VARCHAR2 |  | Current flag |
| `DESCRIPTION` | VARCHAR2 |  | Description |
| `VERSION_NAME` | VARCHAR2 |  | Version name |
| `VERSION_NUMBER` | NUMBER |  | Version number |
| `REVENUE` | NUMBER |  | Revenue |
| `PM_PRODUCT_CODE` | VARCHAR2 |  | Source product product code * |
| `RAW_COST` | NUMBER |  | Raw cost * |
| `CREATED_BY` | NUMBER |  | Created by |
| `CREATION_DATE` | DATE |  | Creation date |
| `LAST_UPDATE_DATE` | DATE |  | Last update date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PROJECT_ID` | [`PA_PROJECTS_ALL`](#pa_projects_all) | matches PROJECT_ID |
| `BUDGET_TYPE_CODE` | [`PA_BUDGET_TYPES`](#pa_budget_types) | matches BUDGET_TYPE_CODE |

## PA_BUDGET_LINES

Project budget lines

> Fields seen in queries, without a description: `BUDGET_LINE_ID`, `BURDEN_COST_RATE`, `BURDEN_COST_RATE_OVERRIDE`, `PROJECT_COST_EXCHANGE_RATE`, `PROJECT_COST_RATE_DATE`, `PROJECT_COST_RATE_DATE_TYPE`, `PROJECT_COST_RATE_TYPE`, `PROJECT_REV_EXCHANGE_RATE`, `PROJECT_REV_RATE_DATE`, `PROJECT_REV_RATE_DATE_TYPE`, `PROJECT_REV_RATE_TYPE`, `PROJFUNC_COST_EXCHANGE_RATE`, `PROJFUNC_COST_RATE_DATE`, `PROJFUNC_COST_RATE_DATE_TYPE`, `PROJFUNC_COST_RATE_TYPE`, `PROJFUNC_REV_EXCHANGE_RATE`, `PROJFUNC_REV_RATE_DATE`, `PROJFUNC_REV_RATE_DATE_TYPE`, `PROJFUNC_REV_RATE_TYPE`, `TRANSFER_PRICE_RATE`, `TXN_BILL_RATE_OVERRIDE`, `TXN_COST_RATE_OVERRIDE`, `TXN_STANDARD_BILL_RATE`, `TXN_STANDARD_COST_RATE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BURDENED_COST` | NUMBER |  | Burdened cost |
| `REVENUE` | NUMBER |  | Revenue |
| `BUDGET_VERSION_ID` | NUMBER |  | Budget version |
| `END_DATE` | DATE |  | End date |
| `PERIOD_NAME` | VARCHAR2 |  | Period name |
| `RAW_COST` | NUMBER |  | Raw cost |
| `START_DATE` | DATE |  | Start date |
| `DESCRIPTION` | VARCHAR2 |  | Description |
| `QUANTITY` | NUMBER |  | Quantity |
| `RESOURCE_ASSIGNMENT_ID` | NUMBER |  | Resource assignment |
| `PM_PRODUCT_CODE` | VARCHAR2 |  | Source product product code * |
| `CREATION_DATE` | DATE |  | Creation date |
| `LAST_UPDATE_DATE` | DATE |  | Last update date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BUDGET_VERSION_ID` | [`PA_BUDGET_VERSIONS`](#pa_budget_versions) | matches BUDGET_VERSION_ID |
| `RESOURCE_ASSIGNMENT_ID` | [`PA_RESOURCE_ASSIGNMENTS`](#pa_resource_assignments) | matches RESOURCE_ASSIGNMENT_ID |

## PA_BUDGET_TYPES

Budget types

**Primary key:** `BUDGET_TYPE_CODE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BUDGET_TYPE_CODE` | VARCHAR2 |  | Budget type |
| `BUDGET_TYPE` | VARCHAR2 |  | Budget type |
| `BUDGET_AMOUNT_CODE` | VARCHAR2 |  | Budget amount type (cost, revenue) |
| `DESCRIPTION` | VARCHAR2 |  | Description * |

## PA_RESOURCE_ASSIGNMENTS

Resource assignments in budgets

**Primary key:** `RESOURCE_ASSIGNMENT_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `RESOURCE_ASSIGNMENT_ID` | NUMBER |  | Resource assignment |
| `TASK_ID` | NUMBER |  | Task |
| `RESOURCE_LIST_MEMBER_ID` | NUMBER |  | Resource list member |
| `UNIT_OF_MEASURE` | VARCHAR2 |  | Unit of measure |
| `BUDGET_VERSION_ID` | NUMBER |  | Budget version |
| `PROJECT_ID` | NUMBER |  | Project * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `TASK_ID` | [`PA_TASKS`](#pa_tasks) | matches TASK_ID |
| `BUDGET_VERSION_ID` | [`PA_BUDGET_VERSIONS`](#pa_budget_versions) | matches BUDGET_VERSION_ID |
| `PROJECT_ID` | [`PA_PROJECTS_ALL`](#pa_projects_all) | matches PROJECT_ID |

## PA_AGREEMENTS_ALL

Project agreements

**Primary key:** `AGREEMENT_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AGREEMENT_ID` | NUMBER |  | Agreement |
| `CUSTOMER_ID` | NUMBER |  | Customer |
| `AGREEMENT_NUM` | VARCHAR2 |  | Agreement number |
| `AMOUNT` | NUMBER |  | Amount * |
| `INVOICE_LIMIT_FLAG` | VARCHAR2 |  | Are invoices limited by the agreement? * |
| `REVENUE_LIMIT_FLAG` | VARCHAR2 |  | Is revenue limited by the agreement? * |
| `CREATION_DATE` | DATE |  | Creation date |
| `LAST_UPDATE_DATE` | DATE |  | Last update date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CUSTOMER_ID` | [`HZ_CUST_ACCOUNTS`](06-musteri.md#hz_cust_accounts) | matches CUST_ACCOUNT_ID |

## PA_PROJECT_FUNDINGS

Project funding

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PROJECT_ID` | NUMBER |  | Project |
| `TASK_ID` | NUMBER |  | Task |
| `AGREEMENT_ID` | NUMBER |  | Agreement * |
| `ALLOCATED_AMOUNT` | NUMBER |  | Allocated amount * |
| `DATE_ALLOCATED` | DATE |  | Allocation date * |
| `FUNDING_CATEGORY` | VARCHAR2 |  | Funding category * |
| `PROJECT_ALLOCATED_AMOUNT` | NUMBER |  | Amount allocated to the project * |
| `CREATED_BY` | NUMBER |  | Created by |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PROJECT_ID` | [`PA_PROJECTS_ALL`](#pa_projects_all) | matches PROJECT_ID |
| `TASK_ID` | [`PA_TASKS`](#pa_tasks) | matches TASK_ID |
| `AGREEMENT_ID` | [`PA_AGREEMENTS_ALL`](#pa_agreements_all) | matches AGREEMENT_ID |

## PA_EVENTS

Project events (billing, revenue)

> Fields seen in queries, without a description: `BILLED_FLAG`, `BILL_AMOUNT`, `BILL_TRANS_BILL_AMOUNT`, `BILL_TRANS_CURRENCY_CODE`, `BILL_TRANS_REV_AMOUNT`, `CALLING_PLACE`, `CALLING_PROCESS`, `FUNDING_RATE_TYPE`, `REVENUE_DISTRIBUTED_FLAG`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DESCRIPTION` | VARCHAR2 |  | Description |
| `EVENT_ID` | NUMBER |  | Event |
| `EVENT_NUM` | NUMBER |  | Event sequence |
| `EVENT_TYPE` | VARCHAR2 |  | Event type |
| `PROJECT_ID` | NUMBER |  | Project |
| `TASK_ID` | NUMBER |  | Task |
| `BILL_HOLD_FLAG` | VARCHAR2 |  | Bill hold flag |
| `COMPLETION_DATE` | DATE |  | Completion date |
| `REVENUE_AMOUNT` | NUMBER |  | Revenue amount |
| `REQUEST_ID` | NUMBER |  | Request * |
| `CREATED_BY` | NUMBER |  | Created by |
| `CREATION_DATE` | DATE |  | Creation date |
| `LAST_UPDATE_DATE` | DATE |  | Last update date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PROJECT_ID` | [`PA_PROJECTS_ALL`](#pa_projects_all) | matches PROJECT_ID |
| `TASK_ID` | [`PA_TASKS`](#pa_tasks) | matches TASK_ID |

## PA_DRAFT_INVOICES_ALL

Draft project invoices

> Holds all operating units together: filter on `ORG_ID`.

> Fields seen in queries, without a description: `BILL_THROUGH_DATE`, `CANCELED_FLAG`, `CONCESSION_FLAG`, `CREDIT_MEMO_REASON_CODE`, `DRAFT_INVOICE_NUM_CREDITED`, `RA_INVOICE_NUMBER`, `RELEASED_BY_PERSON_ID`, `WRITE_OFF_FLAG`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DRAFT_INVOICE_NUM` | NUMBER |  | Draft invoice number |
| `PROJECT_ID` | NUMBER |  | Project |
| `RELEASED_DATE` | DATE |  | Released date |
| `APPROVED_DATE` | DATE |  | Approved date |
| `GL_DATE` | DATE |  | Accounting (GL) date |
| `INVOICE_DATE` | DATE |  | Invoice date |
| `UNBILLED_RECEIVABLE_DR` | NUMBER |  | Unbilled receivable debit |
| `UNEARNED_REVENUE_CR` | NUMBER |  | Unearned revenue credit |
| `AGREEMENT_ID` | NUMBER |  | Agreement * |
| `CUSTOMER_ID` | NUMBER |  | Customer * |
| `ORG_ID` | NUMBER |  | Operating unit (org_id) * |
| `PA_DATE` | DATE |  | Projects date * |
| `PROGRAM_UPDATE_DATE` | DATE |  | Program update date * |
| `REQUEST_ID` | NUMBER |  | Request * |
| `TRANSFER_REJECTION_REASON` | VARCHAR2 |  | Transfer rejection reason * |
| `TRANSFER_STATUS_CODE` | VARCHAR2 |  | Transfer status * |
| `CREATED_BY` | NUMBER |  | Created by |
| `CREATION_DATE` | DATE |  | Creation date |
| `LAST_UPDATED_BY` | NUMBER |  | Last updated by |
| `LAST_UPDATE_DATE` | DATE |  | Last update date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PROJECT_ID` | [`PA_PROJECTS_ALL`](#pa_projects_all) | matches PROJECT_ID |
| `AGREEMENT_ID` | [`PA_AGREEMENTS_ALL`](#pa_agreements_all) | matches AGREEMENT_ID |
| `CUSTOMER_ID` | [`HZ_CUST_ACCOUNTS`](06-musteri.md#hz_cust_accounts) | matches CUST_ACCOUNT_ID |
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | matches ORGANIZATION_ID |

## PA_DRAFT_INVOICE_ITEMS

Draft invoice lines

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PROJECT_ID` | NUMBER |  | Project |
| `AMOUNT` | NUMBER |  | Amount |
| `DRAFT_INVOICE_NUM` | NUMBER |  | Draft invoice number |
| `TASK_ID` | NUMBER |  | Task |
| `EVENT_NUM` | NUMBER |  | Event sequence |
| `LINE_NUM` | NUMBER |  | Line number |
| `TEXT` | VARCHAR2 |  | Text |
| `INVOICE_LINE_TYPE` | VARCHAR2 |  | Invoice line type * |
| `INV_AMOUNT` | NUMBER |  | Invoice amount (project) * |
| `INV_EXCHANGE_RATE` | NUMBER |  | Invoice exchange rate * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PROJECT_ID` | [`PA_PROJECTS_ALL`](#pa_projects_all) | matches PROJECT_ID |
| `TASK_ID` | [`PA_TASKS`](#pa_tasks) | matches TASK_ID |

## PA_DRAFT_REVENUES_ALL

Draft project revenues

> Holds all operating units together: filter on `ORG_ID`.

> Fields seen in queries, without a description: `ACCRUE_THROUGH_DATE`, `GENERATION_ERROR_FLAG`, `UNBILLED_CODE_COMBINATION_ID`, `UNEARNED_CODE_COMBINATION_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AGREEMENT_ID` | NUMBER |  | Agreement |
| `PROJECT_ID` | NUMBER |  | Project |
| `DRAFT_REVENUE_NUM` | NUMBER |  | Draft revenue number |
| `ORG_ID` | NUMBER |  | Operating unit (org_id) |
| `PA_DATE` | DATE |  | Projects date |
| `RELEASED_DATE` | DATE |  | Released date |
| `UNBILLED_RECEIVABLE_DR` | NUMBER |  | Unbilled receivable debit |
| `UNEARNED_REVENUE_CR` | NUMBER |  | Unearned revenue credit |
| `EVENT_ID` | NUMBER |  | Event * |
| `PROGRAM_UPDATE_DATE` | DATE |  | Program update date * |
| `TRANSFERRED_DATE` | DATE |  | Transferred date * |
| `TRANSFER_REJECTION_REASON` | VARCHAR2 |  | Transfer rejection reason * |
| `TRANSFER_STATUS_CODE` | VARCHAR2 |  | Transfer status * |
| `CREATED_BY` | NUMBER |  | Created by |
| `CREATION_DATE` | DATE |  | Creation date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PROJECT_ID` | [`PA_PROJECTS_ALL`](#pa_projects_all) | matches PROJECT_ID |
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | matches ORGANIZATION_ID |
| `EVENT_ID` | [`XLA_EVENTS`](02-alt-defter.md#xla_events) | matches EVENT_ID |

## PA_CUST_REV_DIST_LINES_ALL

Revenue distribution lines

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `EXPENDITURE_ITEM_ID` | NUMBER |  | Expenditure item |
| `PROJECT_ID` | NUMBER |  | Project |
| `DRAFT_REVENUE_NUM` | NUMBER |  | Draft revenue number |
| `DRAFT_INVOICE_ITEM_LINE_NUM` | NUMBER |  | Draft invoice line * |
| `DRAFT_INVOICE_NUM` | NUMBER |  | Draft invoice number * |
| `DRAFT_REVENUE_ITEM_LINE_NUM` | NUMBER |  | Draft revenue line * |
| `LINE_NUM` | NUMBER |  | Line number * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `EXPENDITURE_ITEM_ID` | [`PA_EXPENDITURE_ITEMS_ALL`](#pa_expenditure_items_all) | matches EXPENDITURE_ITEM_ID |
| `PROJECT_ID` | [`PA_PROJECTS_ALL`](#pa_projects_all) | matches PROJECT_ID |

## PA_PROJECT_ASSETS_ALL

Project assets

> Fields seen in queries, without a description: `ASSET_DESCRIPTION`, `ASSET_NAME`, `ASSET_UNITS`, `CAPITALIZED_FLAG`, `CAPITAL_HOLD_FLAG`, `ESTIMATED_ASSET_UNITS`, `ESTIMATED_COST`, `ESTIMATED_IN_SERVICE_DATE`, `FA_ASSET_ID`, `PROJECT_ASSET_TYPE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PROJECT_ASSET_ID` | NUMBER |  | Project asset |
| `PROJECT_ID` | NUMBER |  | Project |
| `ASSET_NUMBER` | VARCHAR2 |  | Asset number |
| `BOOK_TYPE_CODE` | VARCHAR2 |  | Book type |
| `DATE_PLACED_IN_SERVICE` | DATE |  | Date placed in service |
| `MANUFACTURER_NAME` | VARCHAR2 |  | Manufacturer name |
| `MODEL_NUMBER` | VARCHAR2 |  | Model number |
| `SERIAL_NUMBER` | VARCHAR2 |  | Serial number |
| `TAG_NUMBER` | VARCHAR2 |  | Tag number |
| `CREATION_DATE` | DATE |  | Creation date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PROJECT_ID` | [`PA_PROJECTS_ALL`](#pa_projects_all) | matches PROJECT_ID |
| `BOOK_TYPE_CODE` | [`FA_BOOK_CONTROLS`](09-duran-varlik.md#fa_book_controls) | matches BOOK_TYPE_CODE |

## PA_PERIODS_ALL

Project periods

> Holds all operating units together: filter on `ORG_ID`.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `END_DATE` | DATE |  | End date * |
| `ORG_ID` | NUMBER |  | Operating unit (org_id) * |
| `PERIOD_NAME` | VARCHAR2 |  | Period name * |
| `START_DATE` | DATE |  | Start date * |
| `STATUS` | VARCHAR2 |  | Period status (projects) * |
| `LAST_UPDATE_DATE` | DATE |  | Last update date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | matches ORGANIZATION_ID |
