# Shipping (WSH)

[← Home](../README.md) · [Türkçe](../../moduller/12-sevkiyat.md) · 9 tables

| Table | Description |
|---|---|
| [`WSH_DELIVERY_DETAILS`](#wsh_delivery_details) | Delivery detail lines |
| [`WSH_DELIVERY_ASSIGNMENTS`](#wsh_delivery_assignments) | Assignment of lines to deliveries |
| [`WSH_NEW_DELIVERIES`](#wsh_new_deliveries) | Deliveries |
| [`WSH_DELIVERY_LEGS`](#wsh_delivery_legs) | Delivery legs |
| [`WSH_TRIPS`](#wsh_trips) | Trips |
| [`WSH_TRIP_STOPS`](#wsh_trip_stops) | Trip stops |
| [`WSH_CARRIERS`](#wsh_carriers) | Carriers |
| [`WSH_SERIAL_NUMBERS`](#wsh_serial_numbers) | Shipped serial numbers |
| [`WSH_PICKING_BATCHES`](#wsh_picking_batches) | Pick release batches |

## WSH_DELIVERY_DETAILS

Delivery detail lines

> Fields seen in queries, without a description: `DATE_REQUESTED`, `LINE_DIRECTION`, `REQUESTED_QUANTITY_UOM2`, `SHIP_FROM_LOCATION_ID`, `SOURCE_HEADER_TYPE_NAME`, `TOP_MODEL_LINE_ID`, `TRACKING_NUMBER`

**Primary key:** `DELIVERY_DETAIL_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DELIVERY_DETAIL_ID` | NUMBER |  | Delivery detail |
| `SOURCE_LINE_ID` | NUMBER |  | Source line |
| `RELEASED_STATUS` | VARCHAR2 |  | Shipping status (R ready, S released to warehouse, Y staged, C shipped, B backordered, D canceled) |
| `MOVE_ORDER_LINE_ID` | NUMBER |  | Move order line |
| `SOURCE_CODE` | VARCHAR2 |  | Source code |
| `SOURCE_HEADER_NUMBER` | VARCHAR2 |  | Source header number |
| `SOURCE_HEADER_ID` | NUMBER |  | Source header |
| `INVENTORY_ITEM_ID` | NUMBER |  | Inventory item ID |
| `ORGANIZATION_ID` | NUMBER |  | Organization |
| `REQUESTED_QUANTITY_UOM` | VARCHAR2 |  | Requested quantity unit |
| `CONTAINER_FLAG` | VARCHAR2 |  | Is it a container (LPN)? |
| `INV_INTERFACED_FLAG` | VARCHAR2 |  | Inventory interfaced flag |
| `SOURCE_LINE_NUMBER` | VARCHAR2 |  | Source line number |
| `CLIENT_ID` | VARCHAR2 |  | Client |
| `REQUESTED_QUANTITY` | NUMBER |  | Requested quantity |
| `SHIPPING_INSTRUCTIONS` | VARCHAR2 |  | Shipping instructions |
| `SHIP_METHOD_CODE` | VARCHAR2 |  | Ship method |
| `CURRENCY_CODE` | VARCHAR2 |  | Currency |
| `CUST_PO_NUMBER` | VARCHAR2 |  | Customer purchase order number |
| `ITEM_DESCRIPTION` | VARCHAR2 |  | Item description |
| `OE_INTERFACED_FLAG` | VARCHAR2 |  | Order management interfaced flag |
| `REPLENISHMENT_STATUS` | VARCHAR2 |  | Replenishment status |
| `SHIPMENT_PRIORITY_CODE` | VARCHAR2 |  | Shipment priority code |
| `SHIPPED_QUANTITY` | NUMBER |  | Shipped quantity |
| `UNIT_PRICE` | NUMBER |  | Unit price |
| `CUSTOMER_ID` | NUMBER |  | Customer |
| `ORG_ID` | NUMBER |  | Operating unit (org_id) |
| `SHIP_TO_LOCATION_ID` | NUMBER |  | Ship to location |
| `SHIP_TO_SITE_USE_ID` | NUMBER |  | Ship to site use |
| `SOURCE_DOCUMENT_TYPE_ID` | NUMBER |  | Source document type |
| `CREATED_BY` | NUMBER |  | Created by |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `SOURCE_LINE_ID` | [`OE_ORDER_LINES_ALL`](11-siparis.md#oe_order_lines_all) | matches LINE_ID |
| `SOURCE_HEADER_ID` | [`OE_ORDER_HEADERS_ALL`](11-siparis.md#oe_order_headers_all) | matches HEADER_ID |
| `INVENTORY_ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | matches INVENTORY_ITEM_ID |
| `CURRENCY_CODE` | [`FND_CURRENCIES`](21-kurulus.md#fnd_currencies) | matches CURRENCY_CODE |
| `CUSTOMER_ID` | [`HZ_CUST_ACCOUNTS`](06-musteri.md#hz_cust_accounts) | matches CUST_ACCOUNT_ID |
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | matches ORGANIZATION_ID |
| `SHIP_TO_LOCATION_ID` | [`HR_LOCATIONS_ALL`](21-kurulus.md#hr_locations_all) | matches LOCATION_ID |
| `SHIP_TO_SITE_USE_ID` | [`HZ_CUST_SITE_USES_ALL`](06-musteri.md#hz_cust_site_uses_all) | matches SITE_USE_ID |

## WSH_DELIVERY_ASSIGNMENTS

Assignment of lines to deliveries

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DELIVERY_ID` | NUMBER |  | Delivery |
| `DELIVERY_DETAIL_ID` | NUMBER |  | Delivery detail |
| `DELIVERY_ASSIGNMENT_ID` | NUMBER |  | Delivery assignment * |
| `PARENT_DELIVERY_DETAIL_ID` | NUMBER |  | Container line that holds it * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DELIVERY_ID` | [`WSH_NEW_DELIVERIES`](#wsh_new_deliveries) | matches DELIVERY_ID |
| `DELIVERY_DETAIL_ID` | [`WSH_DELIVERY_DETAILS`](#wsh_delivery_details) | matches DELIVERY_DETAIL_ID |

## WSH_NEW_DELIVERIES

Deliveries

**Primary key:** `DELIVERY_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DELIVERY_ID` | NUMBER |  | Delivery |
| `NAME` | VARCHAR2 |  | Name |
| `INITIAL_PICKUP_LOCATION_ID` | NUMBER |  | Initial pickup location |
| `INITIAL_PICKUP_DATE` | DATE |  | Initial pickup date |
| `ORGANIZATION_ID` | NUMBER |  | Organization |
| `SHIP_METHOD_CODE` | VARCHAR2 |  | Ship method |
| `STATUS_CODE` | VARCHAR2 |  | Status (OP open, CO confirmed, IT in transit, CL closed) |
| `WAYBILL` | VARCHAR2 |  | Waybill |
| `CONFIRM_DATE` | DATE |  | Ship confirm date |
| `SHIPMENT_DIRECTION` | VARCHAR2 |  | Shipment direction (O outbound, I inbound) |
| `ULTIMATE_DROPOFF_DATE` | DATE |  | Final delivery date |
| `ULTIMATE_DROPOFF_LOCATION_ID` | NUMBER |  | Final delivery location |

## WSH_DELIVERY_LEGS

Delivery legs

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DELIVERY_ID` | NUMBER |  | Delivery |
| `PICK_UP_STOP_ID` | NUMBER |  | Pick up stop |
| `DELIVERY_LEG_ID` | NUMBER |  | Delivery leg * |
| `DROP_OFF_STOP_ID` | NUMBER |  | Drop-off stop * |
| `SEQUENCE_NUMBER` | NUMBER |  | Sequence (leg) * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DELIVERY_ID` | [`WSH_NEW_DELIVERIES`](#wsh_new_deliveries) | matches DELIVERY_ID |

## WSH_TRIPS

Trips

**Primary key:** `TRIP_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `TRIP_ID` | NUMBER |  | Trip |
| `NAME` | VARCHAR2 |  | Name |
| `STATUS_CODE` | VARCHAR2 |  | Status * |
| `CARRIER_ID` | NUMBER |  | Carrier * |
| `SHIP_METHOD_CODE` | VARCHAR2 |  | Ship method * |
| `VEHICLE_NUM_PREFIX` | VARCHAR2 |  | Vehicle number prefix * |
| `VEHICLE_NUMBER` | VARCHAR2 |  | Vehicle number * |
| `PLANNED_FLAG` | VARCHAR2 |  | Is it planned? * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CARRIER_ID` | [`WSH_CARRIERS`](#wsh_carriers) | matches CARRIER_ID |

## WSH_TRIP_STOPS

Trip stops

**Primary key:** `STOP_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `STOP_ID` | NUMBER |  | Stop |
| `STOP_LOCATION_ID` | NUMBER |  | Stop location |
| `TRIP_ID` | NUMBER |  | Trip |
| `ACTUAL_DEPARTURE_DATE` | DATE |  | Actual departure date |
| `BATCH_ID` | NUMBER |  | Shipping batch |
| `PENDING_INTERFACE_FLAG` | VARCHAR2 |  | Is the interface pending? |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `TRIP_ID` | [`WSH_TRIPS`](#wsh_trips) | matches TRIP_ID |

## WSH_CARRIERS

Carriers

**Primary key:** `CARRIER_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CARRIER_ID` | NUMBER |  | Carrier * |
| `FREIGHT_CODE` | VARCHAR2 |  | Carrier code * |
| `CARRIER_CLASSIFICATION` | VARCHAR2 |  | Carrier classification * |
| `SCAC_CODE` | VARCHAR2 |  | SCAC code * |
| `CURRENCY_CODE` | VARCHAR2 |  | Currency * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CURRENCY_CODE` | [`FND_CURRENCIES`](21-kurulus.md#fnd_currencies) | matches CURRENCY_CODE |

## WSH_SERIAL_NUMBERS

Shipped serial numbers

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DELIVERY_DETAIL_ID` | NUMBER |  | Delivery detail * |
| `FM_SERIAL_NUMBER` | VARCHAR2 |  | From serial number * |
| `TO_SERIAL_NUMBER` | VARCHAR2 |  | To serial number * |
| `QUANTITY` | NUMBER |  | Quantity * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DELIVERY_DETAIL_ID` | [`WSH_DELIVERY_DETAILS`](#wsh_delivery_details) | matches DELIVERY_DETAIL_ID |

## WSH_PICKING_BATCHES

Pick release batches

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BATCH_ID` | NUMBER |  | Batch * |
| `NAME` | VARCHAR2 |  | Name * |
| `ORGANIZATION_ID` | NUMBER |  | Organization * |
| `ORDER_HEADER_ID` | NUMBER |  | Sales order header * |
| `ORDER_TYPE_ID` | NUMBER |  | Order type * |
| `CUSTOMER_ID` | NUMBER |  | Customer * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ORDER_TYPE_ID` | [`OE_TRANSACTION_TYPES_ALL`](11-siparis.md#oe_transaction_types_all) | matches TRANSACTION_TYPE_ID |
| `CUSTOMER_ID` | [`HZ_CUST_ACCOUNTS`](06-musteri.md#hz_cust_accounts) | matches CUST_ACCOUNT_ID |
