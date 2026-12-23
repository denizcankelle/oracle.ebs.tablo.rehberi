# Items and Setup (INV)

[← Home](../README.md) · [Türkçe](../../moduller/13-stok-tanim.md) · 27 tables

| Table | Description |
|---|---|
| [`MTL_SYSTEM_ITEMS_B`](#mtl_system_items_b) | Items (by inventory organization) |
| [`MTL_SYSTEM_ITEMS_TL`](#mtl_system_items_tl) | Item descriptions by language |
| [`MTL_PARAMETERS`](#mtl_parameters) | Inventory organizations and their settings |
| [`MTL_SECONDARY_INVENTORIES`](#mtl_secondary_inventories) | Subinventories |
| [`MTL_ITEM_LOCATIONS`](#mtl_item_locations) | Stock locators |
| [`MTL_ITEM_CATEGORIES`](#mtl_item_categories) | Categories of an item |
| [`MTL_CATEGORIES_B`](#mtl_categories_b) | Categories |
| [`MTL_CATEGORIES_TL`](#mtl_categories_tl) | Category names |
| [`MTL_CATEGORY_SETS_B`](#mtl_category_sets_b) | Category sets |
| [`MTL_CATEGORY_SETS_TL`](#mtl_category_sets_tl) | Category set names |
| [`MTL_DEFAULT_CATEGORY_SETS`](#mtl_default_category_sets) | Default category sets of applications |
| [`MTL_ITEM_STATUS_TL`](#mtl_item_status_tl) | Item status codes |
| [`MTL_ITEM_REVISIONS_B`](#mtl_item_revisions_b) | Item revisions |
| [`MTL_CROSS_REFERENCES_B`](#mtl_cross_references_b) | Item cross-references |
| [`MTL_CUSTOMER_ITEMS`](#mtl_customer_items) | Customer item numbers |
| [`MTL_CUSTOMER_ITEM_XREFS`](#mtl_customer_item_xrefs) | Cross-reference of customer items to our items |
| [`MTL_MFG_PART_NUMBERS`](#mtl_mfg_part_numbers) | Manufacturer part numbers |
| [`MTL_MANUFACTURERS`](#mtl_manufacturers) | Manufacturers |
| [`MTL_UNITS_OF_MEASURE_TL`](#mtl_units_of_measure_tl) | Units of measure |
| [`MTL_UOM_CONVERSIONS`](#mtl_uom_conversions) | Unit conversions |
| [`MTL_UOM_CLASSES_TL`](#mtl_uom_classes_tl) | Unit classes |
| [`MTL_PLANNERS`](#mtl_planners) | Planners |
| [`MTL_ITEM_SUB_INVENTORIES`](#mtl_item_sub_inventories) | Subinventory settings of an item (min, max) |
| [`MTL_SYSTEM_ITEMS_INTERFACE`](#mtl_system_items_interface) | Item import interface |
| [`MTL_INTERFACE_ERRORS`](#mtl_interface_errors) | Item import errors |
| [`ORG_ORGANIZATION_DEFINITIONS`](#org_organization_definitions) | Inventory organization summary view |
| [`ORG_ACCT_PERIODS`](#org_acct_periods) | Inventory accounting periods |

## MTL_SYSTEM_ITEMS_B

Items (by inventory organization)

> The same item has one row in every inventory organization: join on `INVENTORY_ITEM_ID` and `ORGANIZATION_ID` together.

> Fields seen in queries, without a description: `COST_OF_SALES_ACCOUNT`, `LOCATION_CONTROL_CODE`, `PURCHASING_ENABLED_FLAG`, `SALES_ACCOUNT`, `UNIT_OF_ISSUE`

**Primary key:** `INVENTORY_ITEM_ID, ORGANIZATION_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `INVENTORY_ITEM_ID` | NUMBER |  | Inventory item ID |
| `ORGANIZATION_ID` | NUMBER |  | Organization |
| `DESCRIPTION` | VARCHAR2 |  | Description |
| `ITEM_TYPE` | VARCHAR2 |  | Item or workflow type |
| `INVENTORY_ITEM_STATUS_CODE` | VARCHAR2 |  | Inventory item status |
| `PRIMARY_UNIT_OF_MEASURE` | VARCHAR2 |  | Primary unit of measure |
| `PRIMARY_UOM_CODE` | VARCHAR2 |  | Primary unit code |
| `LIST_PRICE_PER_UNIT` | NUMBER |  | List price per unit |
| `ENABLED_FLAG` | VARCHAR2 |  | Enabled flag |
| `INVENTORY_ASSET_FLAG` | VARCHAR2 |  | Is its value tracked? |
| `PLANNER_CODE` | VARCHAR2 |  | Planner code |
| `SOURCE_ORGANIZATION_ID` | NUMBER |  | Source organization |
| `EXPENSE_ACCOUNT` | NUMBER |  | Expense account * |
| `SEGMENT1` | VARCHAR2 |  | Item number (when set up as one segment) |
| `CREATED_BY` | NUMBER |  | Created by |
| `CREATION_DATE` | DATE |  | Creation date |
| `LAST_UPDATED_BY` | NUMBER |  | Last updated by |
| `LAST_UPDATE_DATE` | DATE |  | Last update date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `SOURCE_ORGANIZATION_ID` | [`MTL_PARAMETERS`](#mtl_parameters) | matches ORGANIZATION_ID |
| `EXPENSE_ACCOUNT` | [`GL_CODE_COMBINATIONS`](01-genel-muhasebe.md#gl_code_combinations) | matches CODE_COMBINATION_ID |

## MTL_SYSTEM_ITEMS_TL

Item descriptions by language

> There is one row per language: filter on `LANGUAGE = USERENV('LANG')`.

> The same item has one row in every inventory organization: join on `INVENTORY_ITEM_ID` and `ORGANIZATION_ID` together.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DESCRIPTION` | VARCHAR2 |  | Description |
| `LANGUAGE` | VARCHAR2 |  | Language |
| `INVENTORY_ITEM_ID` | NUMBER |  | Inventory item ID |
| `ORGANIZATION_ID` | NUMBER |  | Organization |
| `LONG_DESCRIPTION` | VARCHAR2 |  | Long description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `INVENTORY_ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](#mtl_system_items_b) | matches INVENTORY_ITEM_ID |

## MTL_PARAMETERS

Inventory organizations and their settings

> Fields seen in queries, without a description: `DEFAULT_MATERIAL_COST_ID`, `STOCK_LOCATOR_CONTROL_CODE`

**Primary key:** `ORGANIZATION_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ORGANIZATION_ID` | NUMBER |  | Inventory organization ID |
| `ORGANIZATION_CODE` | VARCHAR2 |  | Organization code |
| `MASTER_ORGANIZATION_ID` | NUMBER |  | Master organization |
| `PRIMARY_COST_METHOD` | NUMBER |  | Primary cost method (1 standard, 2 average, 5 FIFO, 6 LIFO) |
| `PROCESS_ENABLED_FLAG` | VARCHAR2 |  | Process enabled flag |
| `COST_ORGANIZATION_ID` | NUMBER |  | Cost organization |
| `DEFAULT_COST_GROUP_ID` | NUMBER |  | Default cost group |
| `COST_GROUP_ACCOUNTING` | NUMBER |  | Cost group accounting |
| `MATERIAL_ACCOUNT` | NUMBER |  | Material account |
| `AVG_RATES_COST_TYPE_ID` | NUMBER |  | Average rates cost type |
| `CALENDAR_CODE` | VARCHAR2 |  | Calendar code |
| `EAM_ENABLED_FLAG` | VARCHAR2 |  | Is asset maintenance (eAM) enabled? |
| `MAINT_ORGANIZATION_ID` | NUMBER |  | Maintenance organization |
| `WMS_ENABLED_FLAG` | VARCHAR2 |  | Warehouse management (WMS) enabled flag |
| `LCM_ENABLED_FLAG` | VARCHAR2 |  | Landed cost enabled flag |
| `MATERIAL_OVERHEAD_ACCOUNT` | NUMBER |  | Material overhead account |
| `OUTSIDE_PROCESSING_ACCOUNT` | NUMBER |  | Outside processing account |
| `OVERHEAD_ACCOUNT` | NUMBER |  | Overhead account |
| `RESOURCE_ACCOUNT` | NUMBER |  | Resource account |
| `EXPENSE_ACCOUNT` | NUMBER |  | Expense account |
| `INTRANSIT_INV_ACCOUNT` | NUMBER |  | In-transit inventory account |
| `CREATION_DATE` | DATE |  | Creation date |
| `LAST_UPDATE_DATE` | DATE |  | Last update date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ORGANIZATION_ID` | [`HR_ALL_ORGANIZATION_UNITS`](21-kurulus.md#hr_all_organization_units) | matches ORGANIZATION_ID |
| `MATERIAL_ACCOUNT` | [`GL_CODE_COMBINATIONS`](01-genel-muhasebe.md#gl_code_combinations) | matches CODE_COMBINATION_ID |
| `EXPENSE_ACCOUNT` | [`GL_CODE_COMBINATIONS`](01-genel-muhasebe.md#gl_code_combinations) | matches CODE_COMBINATION_ID |

## MTL_SECONDARY_INVENTORIES

Subinventories

> Fields seen in queries, without a description: `DEPRECIABLE_FLAG`, `INVENTORY_ATP_CODE`

**Primary key:** `SECONDARY_INVENTORY_NAME, ORGANIZATION_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `SECONDARY_INVENTORY_NAME` | VARCHAR2 |  | Secondary inventory name |
| `ORGANIZATION_ID` | NUMBER |  | Organization |
| `DESCRIPTION` | VARCHAR2 |  | Description |
| `ASSET_INVENTORY` | NUMBER |  | Is it an asset subinventory? |
| `MATERIAL_ACCOUNT` | NUMBER |  | Material account |
| `DEFAULT_COST_GROUP_ID` | NUMBER |  | Default cost group |
| `AVAILABILITY_TYPE` | VARCHAR2 |  | Availability type |
| `DISABLE_DATE` | DATE |  | Disable date |
| `MATERIAL_OVERHEAD_ACCOUNT` | NUMBER |  | Material overhead account |
| `OUTSIDE_PROCESSING_ACCOUNT` | NUMBER |  | Outside processing account |
| `OVERHEAD_ACCOUNT` | NUMBER |  | Overhead account |
| `QUANTITY_TRACKED` | NUMBER |  | Quantity tracked |
| `RESOURCE_ACCOUNT` | NUMBER |  | Resource account |
| `EXPENSE_ACCOUNT` | NUMBER |  | Expense account |
| `LOCATOR_TYPE` | VARCHAR2 |  | Locator type |
| `RESERVABLE_TYPE` | VARCHAR2 |  | Reservable type |
| `STATUS_ID` | NUMBER |  | Status |
| `SUBINVENTORY_TYPE` | VARCHAR2 |  | Subinventory type |
| `CREATED_BY` | NUMBER |  | Created by |
| `CREATION_DATE` | DATE |  | Creation date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `MATERIAL_ACCOUNT` | [`GL_CODE_COMBINATIONS`](01-genel-muhasebe.md#gl_code_combinations) | matches CODE_COMBINATION_ID |
| `EXPENSE_ACCOUNT` | [`GL_CODE_COMBINATIONS`](01-genel-muhasebe.md#gl_code_combinations) | matches CODE_COMBINATION_ID |

## MTL_ITEM_LOCATIONS

Stock locators

**Primary key:** `INVENTORY_LOCATION_ID, ORGANIZATION_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `INVENTORY_LOCATION_ID` | NUMBER |  | Inventory location |
| `ORGANIZATION_ID` | NUMBER |  | Organization |
| `SUBINVENTORY_CODE` | VARCHAR2 |  | Subinventory code |
| `DESCRIPTION` | VARCHAR2 |  | Description |
| `PROJECT_ID` | NUMBER |  | Project |
| `STATUS_ID` | NUMBER |  | Status |
| `SEGMENT1` | VARCHAR2 |  | First segment |
| `SEGMENT2` | VARCHAR2 |  | Second segment * |
| `SEGMENT3` | VARCHAR2 |  | Third segment * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PROJECT_ID` | [`PA_PROJECTS_ALL`](19-proje.md#pa_projects_all) | matches PROJECT_ID |

## MTL_ITEM_CATEGORIES

Categories of an item

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CATEGORY_ID` | NUMBER |  | Category |
| `INVENTORY_ITEM_ID` | NUMBER |  | Inventory item ID |
| `ORGANIZATION_ID` | NUMBER |  | Organization |
| `CATEGORY_SET_ID` | NUMBER |  | Category set |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CATEGORY_ID` | [`MTL_CATEGORIES_B`](#mtl_categories_b) | matches CATEGORY_ID |
| `INVENTORY_ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](#mtl_system_items_b) | matches INVENTORY_ITEM_ID |
| `CATEGORY_SET_ID` | [`MTL_CATEGORY_SETS_B`](#mtl_category_sets_b) | matches CATEGORY_SET_ID |

## MTL_CATEGORIES_B

Categories

**Primary key:** `CATEGORY_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CATEGORY_ID` | NUMBER |  | Category |
| `STRUCTURE_ID` | NUMBER |  | Structure |
| `DISABLE_DATE` | DATE |  | Disable date * |
| `ENABLED_FLAG` | VARCHAR2 |  | Enabled flag * |
| `SEGMENT1` | VARCHAR2 |  | First segment |
| `SEGMENT2` | VARCHAR2 |  | Second segment |
| `CREATED_BY` | NUMBER |  | Created by |
| `CREATION_DATE` | DATE |  | Creation date |

## MTL_CATEGORIES_TL

Category names

> There is one row per language: filter on `LANGUAGE = USERENV('LANG')`.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CATEGORY_ID` | NUMBER |  | Category |
| `DESCRIPTION` | VARCHAR2 |  | Description |
| `LANGUAGE` | VARCHAR2 |  | Language |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CATEGORY_ID` | [`MTL_CATEGORIES_B`](#mtl_categories_b) | matches CATEGORY_ID |

## MTL_CATEGORY_SETS_B

Category sets

**Primary key:** `CATEGORY_SET_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CATEGORY_SET_ID` | NUMBER |  | Category set |
| `STRUCTURE_ID` | NUMBER |  | Structure |
| `DEFAULT_CATEGORY_ID` | NUMBER |  | Default category * |
| `VALIDATE_FLAG` | VARCHAR2 |  | Is the category list enforced? * |
| `CONTROL_LEVEL` | NUMBER |  | Control level (1 master, 2 organization) * |
| `MULT_ITEM_CAT_ASSIGN_FLAG` | VARCHAR2 |  | Can an item have several categories? * |

## MTL_CATEGORY_SETS_TL

Category set names

> There is one row per language: filter on `LANGUAGE = USERENV('LANG')`.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CATEGORY_SET_ID` | NUMBER |  | Category set |
| `CATEGORY_SET_NAME` | VARCHAR2 |  | Category set name |
| `DESCRIPTION` | VARCHAR2 |  | Description * |
| `LANGUAGE` | VARCHAR2 |  | Language * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CATEGORY_SET_ID` | [`MTL_CATEGORY_SETS_B`](#mtl_category_sets_b) | matches CATEGORY_SET_ID |

## MTL_DEFAULT_CATEGORY_SETS

Default category sets of applications

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CATEGORY_SET_ID` | NUMBER |  | Category set |
| `FUNCTIONAL_AREA_ID` | NUMBER |  | Functional area |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CATEGORY_SET_ID` | [`MTL_CATEGORY_SETS_B`](#mtl_category_sets_b) | matches CATEGORY_SET_ID |

## MTL_ITEM_STATUS_TL

Item status codes

> There is one row per language: filter on `LANGUAGE = USERENV('LANG')`.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `INVENTORY_ITEM_STATUS_CODE` | VARCHAR2 |  | Inventory item status * |
| `INVENTORY_ITEM_STATUS_CODE_TL` | VARCHAR2 |  | Item status name * |
| `DESCRIPTION` | VARCHAR2 |  | Description * |
| `LANGUAGE` | VARCHAR2 |  | Language * |

## MTL_ITEM_REVISIONS_B

Item revisions

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `REVISION` | VARCHAR2 |  | Revision |
| `EFFECTIVITY_DATE` | DATE |  | Effectivity date |
| `INVENTORY_ITEM_ID` | NUMBER |  | Inventory item ID |
| `ORGANIZATION_ID` | NUMBER |  | Organization |
| `REVISION_ID` | NUMBER |  | Revision record * |
| `REVISION_LABEL` | VARCHAR2 |  | Revision label * |
| `IMPLEMENTATION_DATE` | DATE |  | Implementation date * |
| `CHANGE_NOTICE` | VARCHAR2 |  | Change notice * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `INVENTORY_ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](#mtl_system_items_b) | matches INVENTORY_ITEM_ID |

## MTL_CROSS_REFERENCES_B

Item cross-references

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CROSS_REFERENCE_ID` | NUMBER |  | Cross-reference record * |
| `INVENTORY_ITEM_ID` | NUMBER |  | Inventory item ID * |
| `ORGANIZATION_ID` | NUMBER |  | Organization * |
| `CROSS_REFERENCE_TYPE` | VARCHAR2 |  | Cross-reference type * |
| `CROSS_REFERENCE` | VARCHAR2 |  | Cross-reference value (such as a barcode) * |
| `ORG_INDEPENDENT_FLAG` | VARCHAR2 |  | Valid in all organizations? * |
| `UOM_CODE` | VARCHAR2 |  | Unit code * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `INVENTORY_ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](#mtl_system_items_b) | matches INVENTORY_ITEM_ID |

## MTL_CUSTOMER_ITEMS

Customer item numbers

> Fields seen in queries, without a description: `COMMODITY_CODE_ID`, `CONTAINER_ITEM_ORG_ID`, `DEMAND_TOLERANCE_NEGATIVE`, `DEMAND_TOLERANCE_POSITIVE`, `DEP_PLAN_PRIOR_BLD_FLAG`, `DEP_PLAN_REQUIRED_FLAG`, `DETAIL_CONTAINER_ITEM_ID`, `MASTER_CONTAINER_ITEM_ID`, `MIN_FILL_PERCENTAGE`, `MODEL_CUSTOMER_ITEM_ID`

**Primary key:** `CUSTOMER_ITEM_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CUSTOMER_ITEM_ID` | NUMBER |  | Customer item |
| `CUSTOMER_ITEM_NUMBER` | VARCHAR2 |  | Customer item number |
| `ADDRESS_ID` | NUMBER |  | Address |
| `CUSTOMER_CATEGORY_CODE` | VARCHAR2 |  | Customer category |
| `CUSTOMER_ID` | NUMBER |  | Customer |
| `CUSTOMER_ITEM_DESC` | VARCHAR2 |  | Customer item description |
| `INACTIVE_FLAG` | VARCHAR2 |  | Inactive flag |
| `ITEM_DEFINITION_LEVEL` | VARCHAR2 |  | Definition level (customer, address) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CUSTOMER_ID` | [`HZ_CUST_ACCOUNTS`](06-musteri.md#hz_cust_accounts) | matches CUST_ACCOUNT_ID |

## MTL_CUSTOMER_ITEM_XREFS

Cross-reference of customer items to our items

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `INACTIVE_FLAG` | VARCHAR2 |  | Inactive flag |
| `INVENTORY_ITEM_ID` | NUMBER |  | Inventory item ID |
| `MASTER_ORGANIZATION_ID` | NUMBER |  | Master organization |
| `PREFERENCE_NUMBER` | NUMBER |  | Preference order |
| `CUSTOMER_ITEM_ID` | NUMBER |  | Customer item * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `INVENTORY_ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](#mtl_system_items_b) | matches INVENTORY_ITEM_ID |
| `CUSTOMER_ITEM_ID` | [`MTL_CUSTOMER_ITEMS`](#mtl_customer_items) | matches CUSTOMER_ITEM_ID |

## MTL_MFG_PART_NUMBERS

Manufacturer part numbers

> Fields seen in queries, without a description: `ROW_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ATTRIBUTE_CATEGORY` | VARCHAR2 |  | Attribute category |
| `MANUFACTURER_ID` | NUMBER |  | Manufacturer |
| `MFG_PART_NUM` | VARCHAR2 |  | Manufacturer part number |
| `ORGANIZATION_ID` | NUMBER |  | Organization |
| `INVENTORY_ITEM_ID` | NUMBER |  | Inventory item ID * |
| `DESCRIPTION` | VARCHAR2 |  | Description * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `MANUFACTURER_ID` | [`MTL_MANUFACTURERS`](#mtl_manufacturers) | matches MANUFACTURER_ID |
| `INVENTORY_ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](#mtl_system_items_b) | matches INVENTORY_ITEM_ID |

## MTL_MANUFACTURERS

Manufacturers

**Primary key:** `MANUFACTURER_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `MANUFACTURER_ID` | NUMBER |  | Manufacturer |
| `MANUFACTURER_NAME` | VARCHAR2 |  | Manufacturer name |
| `DESCRIPTION` | VARCHAR2 |  | Description * |

## MTL_UNITS_OF_MEASURE_TL

Units of measure

> There is one row per language: filter on `LANGUAGE = USERENV('LANG')`.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `UNIT_OF_MEASURE_TL` | VARCHAR2 |  | Unit of measure this level |
| `UOM_CODE` | VARCHAR2 |  | Unit code |
| `UNIT_OF_MEASURE` | VARCHAR2 |  | Unit of measure |
| `LANGUAGE` | VARCHAR2 |  | Language |
| `BASE_UOM_FLAG` | VARCHAR2 |  | Is it the base unit of the class? * |
| `DESCRIPTION` | VARCHAR2 |  | Description * |
| `CREATED_BY` | NUMBER |  | Created by |
| `CREATION_DATE` | DATE |  | Creation date |

## MTL_UOM_CONVERSIONS

Unit conversions

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `UOM_CLASS` | VARCHAR2 |  | Unit class |
| `UNIT_OF_MEASURE` | VARCHAR2 |  | Unit of measure |
| `UOM_CODE` | VARCHAR2 |  | Unit code |
| `CONVERSION_RATE` | NUMBER |  | Exchange rate |
| `INVENTORY_ITEM_ID` | NUMBER |  | Inventory item ID * |
| `DISABLE_DATE` | DATE |  | Disable date * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `INVENTORY_ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](#mtl_system_items_b) | matches INVENTORY_ITEM_ID |

## MTL_UOM_CLASSES_TL

Unit classes

> There is one row per language: filter on `LANGUAGE = USERENV('LANG')`.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `UOM_CLASS` | VARCHAR2 |  | Unit class * |
| `UOM_CLASS_TL` | VARCHAR2 |  | Unit class name * |
| `DESCRIPTION` | VARCHAR2 |  | Description * |
| `DISABLE_DATE` | DATE |  | Disable date * |
| `LANGUAGE` | VARCHAR2 |  | Language * |

## MTL_PLANNERS

Planners

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DESCRIPTION` | VARCHAR2 |  | Description |
| `ORGANIZATION_ID` | NUMBER |  | Organization |
| `PLANNER_CODE` | VARCHAR2 |  | Planner code |
| `ELECTRONIC_MAIL_ADDRESS` | VARCHAR2 |  | Email of the planner * |
| `DISABLE_DATE` | DATE |  | Disable date * |
| `EMPLOYEE_ID` | NUMBER |  | Employee * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `EMPLOYEE_ID` | [`PER_ALL_PEOPLE_F`](20-insan-kaynaklari.md#per_all_people_f) | matches PERSON_ID |

## MTL_ITEM_SUB_INVENTORIES

Subinventory settings of an item (min, max)

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `INVENTORY_ITEM_ID` | NUMBER |  | Inventory item ID * |
| `ORGANIZATION_ID` | NUMBER |  | Organization * |
| `SECONDARY_INVENTORY` | VARCHAR2 |  | Subinventory (setup) * |
| `MIN_MINMAX_QUANTITY` | NUMBER |  | Minimum quantity (min-max) * |
| `MAX_MINMAX_QUANTITY` | NUMBER |  | Maximum quantity (min-max) * |
| `MINIMUM_ORDER_QUANTITY` | NUMBER |  | Minimum order quantity * |
| `MAXIMUM_ORDER_QUANTITY` | NUMBER |  | Maximum order quantity * |
| `PRIMARY_SUBINVENTORY_FLAG` | VARCHAR2 |  | Is it the primary subinventory? * |
| `SOURCE_TYPE` | VARCHAR2 |  | Source type * |
| `SOURCE_ORGANIZATION_ID` | NUMBER |  | Source organization * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `INVENTORY_ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](#mtl_system_items_b) | matches INVENTORY_ITEM_ID |
| `SOURCE_ORGANIZATION_ID` | [`MTL_PARAMETERS`](#mtl_parameters) | matches ORGANIZATION_ID |

## MTL_SYSTEM_ITEMS_INTERFACE

Item import interface

> The same item has one row in every inventory organization: join on `INVENTORY_ITEM_ID` and `ORGANIZATION_ID` together.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DESCRIPTION` | VARCHAR2 |  | Description * |
| `ENABLED_FLAG` | VARCHAR2 |  | Enabled flag * |
| `INVENTORY_ITEM_ID` | NUMBER |  | Inventory item ID * |
| `INVENTORY_ITEM_STATUS_CODE` | VARCHAR2 |  | Inventory item status * |
| `ORGANIZATION_ID` | NUMBER |  | Organization * |
| `PRIMARY_UNIT_OF_MEASURE` | VARCHAR2 |  | Primary unit of measure * |
| `PRIMARY_UOM_CODE` | VARCHAR2 |  | Primary unit code * |
| `TRANSACTION_ID` | NUMBER |  | Transaction * |
| `CREATION_DATE` | DATE |  | Creation date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `INVENTORY_ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](#mtl_system_items_b) | matches INVENTORY_ITEM_ID |

## MTL_INTERFACE_ERRORS

Item import errors

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ERROR_MESSAGE` | VARCHAR2 |  | Error message * |
| `MESSAGE_NAME` | VARCHAR2 |  | Message name * |
| `TRANSACTION_ID` | NUMBER |  | Transaction * |
| `TABLE_NAME` | VARCHAR2 |  | Table name * |
| `COLUMN_NAME` | VARCHAR2 |  | Column name * |
| `ORGANIZATION_ID` | NUMBER |  | Organization * |
| `REQUEST_ID` | NUMBER |  | Request * |

## ORG_ORGANIZATION_DEFINITIONS

Inventory organization summary view

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ORGANIZATION_ID` | NUMBER |  | Organization |
| `ORGANIZATION_CODE` | VARCHAR2 |  | Organization code |
| `ORGANIZATION_NAME` | VARCHAR2 |  | Organization name |
| `SET_OF_BOOKS_ID` | NUMBER |  | Set of books (11i) |
| `OPERATING_UNIT` | VARCHAR2 |  | Operating unit name |
| `DISABLE_DATE` | DATE |  | Disable date |
| `CHART_OF_ACCOUNTS_ID` | NUMBER |  | Chart of accounts |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `SET_OF_BOOKS_ID` | [`GL_LEDGERS`](01-genel-muhasebe.md#gl_ledgers) | matches LEDGER_ID |

## ORG_ACCT_PERIODS

Inventory accounting periods

**Primary key:** `ACCT_PERIOD_ID, ORGANIZATION_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ACCT_PERIOD_ID` | NUMBER |  | Account period |
| `ORGANIZATION_ID` | NUMBER |  | Organization |
| `PERIOD_NAME` | VARCHAR2 |  | Period name |
| `SCHEDULE_CLOSE_DATE` | DATE |  | Scheduled close date (period end) |
| `PERIOD_START_DATE` | DATE |  | Period start date |
| `OPEN_FLAG` | VARCHAR2 |  | Open flag |
| `SUMMARIZED_FLAG` | VARCHAR2 |  | Is it summarized? |
| `PERIOD_CLOSE_DATE` | DATE |  | Period close date |
| `PERIOD_NUM` | NUMBER |  | Period number |
| `PERIOD_YEAR` | NUMBER |  | Period year |
| `CREATED_BY` | NUMBER |  | Created by |
| `CREATION_DATE` | DATE |  | Creation date |
| `LAST_UPDATED_BY` | NUMBER |  | Last updated by |
| `LAST_UPDATE_DATE` | DATE |  | Last update date |
