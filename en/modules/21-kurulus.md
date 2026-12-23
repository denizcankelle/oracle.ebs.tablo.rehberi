# Organizations and Company Structure

[← Home](../README.md) · [Türkçe](../../moduller/21-kurulus.md) · 8 tables

| Table | Description |
|---|---|
| [`HR_ALL_ORGANIZATION_UNITS`](#hr_all_organization_units) | Organization units (operating unit, inventory org, department) |
| [`HR_ALL_ORGANIZATION_UNITS_TL`](#hr_all_organization_units_tl) | Organization unit names |
| [`HR_ORGANIZATION_INFORMATION`](#hr_organization_information) | Classifications and extra information of organizations |
| [`HR_OPERATING_UNITS`](#hr_operating_units) | Operating units (org_id) |
| [`HR_LOCATIONS_ALL`](#hr_locations_all) | Work locations and addresses |
| [`XLE_ENTITY_PROFILES`](#xle_entity_profiles) | Legal entities |
| [`FND_CURRENCIES`](#fnd_currencies) | Currencies |
| [`FND_TERRITORIES_TL`](#fnd_territories_tl) | Countries |

## HR_ALL_ORGANIZATION_UNITS

Organization units (operating unit, inventory org, department)

**Primary key:** `ORGANIZATION_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ORGANIZATION_ID` | NUMBER |  | Organization unit ID |
| `NAME` | VARCHAR2 |  | Name |
| `DATE_TO` | DATE |  | Valid to |
| `LOCATION_ID` | NUMBER |  | Location |
| `BUSINESS_GROUP_ID` | NUMBER |  | Business group |
| `DATE_FROM` | DATE |  | Valid from |
| `TYPE` | VARCHAR2 |  | Type |
| `ATTRIBUTE_CATEGORY` | VARCHAR2 |  | Attribute category |
| `COST_ALLOCATION_KEYFLEX_ID` | NUMBER |  | Cost allocation key flexfield |
| `CREATED_BY` | NUMBER |  | Created by |
| `CREATION_DATE` | DATE |  | Creation date |
| `LAST_UPDATED_BY` | NUMBER |  | Last updated by |
| `LAST_UPDATE_DATE` | DATE |  | Last update date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `LOCATION_ID` | [`HR_LOCATIONS_ALL`](#hr_locations_all) | matches LOCATION_ID |
| `COST_ALLOCATION_KEYFLEX_ID` | [`PAY_COST_ALLOCATION_KEYFLEX`](20-insan-kaynaklari.md#pay_cost_allocation_keyflex) | matches COST_ALLOCATION_KEYFLEX_ID |

## HR_ALL_ORGANIZATION_UNITS_TL

Organization unit names

> There is one row per language: filter on `LANGUAGE = USERENV('LANG')`.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `NAME` | VARCHAR2 |  | Name |
| `ORGANIZATION_ID` | NUMBER |  | Organization unit ID |
| `LANGUAGE` | VARCHAR2 |  | Language |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ORGANIZATION_ID` | [`HR_ALL_ORGANIZATION_UNITS`](#hr_all_organization_units) | matches ORGANIZATION_ID |

## HR_ORGANIZATION_INFORMATION

Classifications and extra information of organizations

> Fields seen in queries, without a description: `ORG_INFORMATION10`, `ORG_INFORMATION11`, `ORG_INFORMATION12`, `ORG_INFORMATION13`, `ORG_INFORMATION14`, `ORG_INFORMATION15`, `ORG_INFORMATION16`, `ORG_INFORMATION17`, `ORG_INFORMATION18`, `ORG_INFORMATION19`, `ORG_INFORMATION20`, `ORG_INFORMATION4`, `ORG_INFORMATION7`, `ORG_INFORMATION8`, `ORG_INFORMATION9`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ORGANIZATION_ID` | NUMBER |  | Organization |
| `ORG_INFORMATION_CONTEXT` | VARCHAR2 |  | Organization information context |
| `ORG_INFORMATION3` | VARCHAR2 |  | Organization information 3 |
| `ORG_INFORMATION1` | VARCHAR2 |  | Organization information 1 |
| `ORG_INFORMATION2` | VARCHAR2 |  | Organization information 2 |
| `ORG_INFORMATION5` | VARCHAR2 |  | Organization information 5 |
| `ORG_INFORMATION6` | VARCHAR2 |  | Organization information 6 |
| `CREATION_DATE` | DATE |  | Creation date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ORGANIZATION_ID` | [`HR_ALL_ORGANIZATION_UNITS`](#hr_all_organization_units) | matches ORGANIZATION_ID |

## HR_OPERATING_UNITS

Operating units (org_id)

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ORGANIZATION_ID` | NUMBER |  | Operating unit ID (org_id) |
| `NAME` | VARCHAR2 |  | Name |
| `SET_OF_BOOKS_ID` | NUMBER |  | Set of books (11i) |
| `SHORT_CODE` | VARCHAR2 |  | Short code |
| `BUSINESS_GROUP_ID` | NUMBER |  | Business group |
| `USABLE_FLAG` | VARCHAR2 |  | Usable flag |
| `DATE_TO` | DATE |  | Valid to |
| `DEFAULT_LEGAL_CONTEXT_ID` | NUMBER |  | Default legal context |
| `DATE_FROM` | DATE |  | Valid from |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `SET_OF_BOOKS_ID` | [`GL_LEDGERS`](01-genel-muhasebe.md#gl_ledgers) | matches LEDGER_ID |

## HR_LOCATIONS_ALL

Work locations and addresses

> Fields seen in queries, without a description: `BILL_TO_SITE_FLAG`, `IN_ORGANIZATION_FLAG`, `OFFICE_SITE_FLAG`, `RECEIVING_SITE_FLAG`, `REGION_3`, `SHIP_TO_SITE_FLAG`

**Primary key:** `LOCATION_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOCATION_ID` | NUMBER |  | Location |
| `LOCATION_CODE` | VARCHAR2 |  | Location code |
| `COUNTRY` | VARCHAR2 |  | Country |
| `ADDRESS_LINE_2` | VARCHAR2 |  | Address, second line |
| `ADDRESS_LINE_3` | VARCHAR2 |  | Address, third line |
| `DESCRIPTION` | VARCHAR2 |  | Description |
| `POSTAL_CODE` | VARCHAR2 |  | Postal code |
| `TOWN_OR_CITY` | VARCHAR2 |  | Town or city |
| `REGION_2` | VARCHAR2 |  | Region 2 |
| `INACTIVE_DATE` | DATE |  | Inactive date |
| `INVENTORY_ORGANIZATION_ID` | NUMBER |  | Inventory organization |
| `BUSINESS_GROUP_ID` | NUMBER |  | Business group |
| `SHIP_TO_LOCATION_ID` | NUMBER |  | Ship to location |
| `CREATED_BY` | NUMBER |  | Created by |
| `CREATION_DATE` | DATE |  | Creation date |
| `LAST_UPDATED_BY` | NUMBER |  | Last updated by |
| `LAST_UPDATE_DATE` | DATE |  | Last update date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `INVENTORY_ORGANIZATION_ID` | [`MTL_PARAMETERS`](13-stok-tanim.md#mtl_parameters) | matches ORGANIZATION_ID |
| `SHIP_TO_LOCATION_ID` | [`HR_LOCATIONS_ALL`](#hr_locations_all) | matches LOCATION_ID (same table) |

## XLE_ENTITY_PROFILES

Legal entities

**Primary key:** `LEGAL_ENTITY_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LEGAL_ENTITY_ID` | NUMBER |  | Legal entity |
| `NAME` | VARCHAR2 |  | Name |
| `LEGAL_ENTITY_IDENTIFIER` | VARCHAR2 |  | Legal entity number |
| `PARTY_ID` | NUMBER |  | Party |
| `TRANSACTING_ENTITY_FLAG` | VARCHAR2 |  | Is it a transacting entity? |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PARTY_ID` | [`HZ_PARTIES`](06-musteri.md#hz_parties) | matches PARTY_ID |

## FND_CURRENCIES

Currencies

**Primary key:** `CURRENCY_CODE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CURRENCY_CODE` | VARCHAR2 |  | Currency |
| `PRECISION` | NUMBER |  | Precision |
| `EXTENDED_PRECISION` | NUMBER |  | Extended precision |
| `MINIMUM_ACCOUNTABLE_UNIT` | NUMBER |  | Minimum accountable unit |
| `ENABLED_FLAG` | VARCHAR2 |  | Enabled flag |

## FND_TERRITORIES_TL

Countries

> There is one row per language: filter on `LANGUAGE = USERENV('LANG')`.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `TERRITORY_SHORT_NAME` | VARCHAR2 |  | Territory short name |
| `TERRITORY_CODE` | VARCHAR2 |  | Territory code |
| `LANGUAGE` | VARCHAR2 |  | Language |
| `DESCRIPTION` | VARCHAR2 |  | Description * |
