# Sevkiyat (WSH) Modülü

[← Ana sayfa](../README.md) · 9 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`WSH_DELIVERY_DETAILS`](#wsh_delivery_details) | Sevkiyat ayrıntı satırları | 31 |
| [`WSH_DELIVERY_ASSIGNMENTS`](#wsh_delivery_assignments) | Satırların sevkiyata atanması | 4 |
| [`WSH_NEW_DELIVERIES`](#wsh_new_deliveries) | Sevkiyatlar (irsaliye) | 12 |
| [`WSH_DELIVERY_LEGS`](#wsh_delivery_legs) | Sevkiyat bacakları | 5 |
| [`WSH_TRIPS`](#wsh_trips) | Seferler | 8 |
| [`WSH_TRIP_STOPS`](#wsh_trip_stops) | Sefer durakları | 6 |
| [`WSH_CARRIERS`](#wsh_carriers) | Taşıyıcılar | 5 |
| [`WSH_SERIAL_NUMBERS`](#wsh_serial_numbers) | Sevk edilen seri numaraları | 4 |
| [`WSH_PICKING_BATCHES`](#wsh_picking_batches) | Toplama (pick release) toplu işleri | 6 |

## WSH_DELIVERY_DETAILS

Sevkiyat ayrıntı satırları

> Sorgularda görülen, açıklaması yazılmayan alanlar: `DATE_REQUESTED`, `LINE_DIRECTION`, `REQUESTED_QUANTITY_UOM2`, `SHIP_FROM_LOCATION_ID`, `SOURCE_HEADER_TYPE_NAME`, `TOP_MODEL_LINE_ID`, `TRACKING_NUMBER`

**Birincil anahtar:** `DELIVERY_DETAIL_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DELIVERY_DETAIL_ID` | NUMBER |  | Sevkiyat satırı |
| `SOURCE_LINE_ID` | NUMBER |  | Kaynak satır |
| `RELEASED_STATUS` | VARCHAR2 |  | Sevk durumu (R hazır, S ambara verildi, Y hazırlandı, C sevk edildi, B bekliyor, D iptal) |
| `MOVE_ORDER_LINE_ID` | NUMBER |  | Taşıma emri satırı |
| `SOURCE_CODE` | VARCHAR2 |  | Kaynak kodu |
| `SOURCE_HEADER_NUMBER` | VARCHAR2 |  | Kaynak sipariş numarası |
| `SOURCE_HEADER_ID` | NUMBER |  | Kaynak sipariş başlığı |
| `INVENTORY_ITEM_ID` | NUMBER |  | Stok kimliği |
| `ORGANIZATION_ID` | NUMBER |  | Organizasyon |
| `REQUESTED_QUANTITY_UOM` | VARCHAR2 |  | İstenen miktar birimi |
| `CONTAINER_FLAG` | VARCHAR2 |  | Kap (LPN) mı? |
| `INV_INTERFACED_FLAG` | VARCHAR2 |  | Stoka işlendi mi? |
| `SOURCE_LINE_NUMBER` | VARCHAR2 |  | Kaynak satır numarası |
| `CLIENT_ID` | VARCHAR2 |  | İstemci |
| `REQUESTED_QUANTITY` | NUMBER |  | İstenen miktar |
| `SHIPPING_INSTRUCTIONS` | VARCHAR2 |  | Sevkiyat yönergesi |
| `SHIP_METHOD_CODE` | VARCHAR2 |  | Sevkiyat yöntemi |
| `CURRENCY_CODE` | VARCHAR2 |  | Para birimi |
| `CUST_PO_NUMBER` | VARCHAR2 |  | Müşteri sipariş numarası |
| `ITEM_DESCRIPTION` | VARCHAR2 |  | Stok açıklaması |
| `OE_INTERFACED_FLAG` | VARCHAR2 |  | Sipariş yönetimine işlendi mi? |
| `REPLENISHMENT_STATUS` | VARCHAR2 |  | İkmal durumu |
| `SHIPMENT_PRIORITY_CODE` | VARCHAR2 |  | Sevkiyat önceliği |
| `SHIPPED_QUANTITY` | NUMBER |  | Sevk edilen miktar |
| `UNIT_PRICE` | NUMBER |  | Birim fiyat |
| `CUSTOMER_ID` | NUMBER |  | Müşteri kimliği |
| `ORG_ID` | NUMBER |  | Faaliyet birimi (org_id) |
| `SHIP_TO_LOCATION_ID` | NUMBER |  | Teslim edilecek yer |
| `SHIP_TO_SITE_USE_ID` | NUMBER |  | Teslimat adresi kullanımı |
| `SOURCE_DOCUMENT_TYPE_ID` | NUMBER |  | Kaynak belge türü |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `SOURCE_LINE_ID` | [`OE_ORDER_LINES_ALL`](11-siparis.md#oe_order_lines_all) | LINE_ID ile eşleşir |
| `SOURCE_HEADER_ID` | [`OE_ORDER_HEADERS_ALL`](11-siparis.md#oe_order_headers_all) | HEADER_ID ile eşleşir |
| `INVENTORY_ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | INVENTORY_ITEM_ID ile eşleşir |
| `CURRENCY_CODE` | [`FND_CURRENCIES`](21-kurulus.md#fnd_currencies) | CURRENCY_CODE ile eşleşir |
| `CUSTOMER_ID` | [`HZ_CUST_ACCOUNTS`](06-musteri.md#hz_cust_accounts) | CUST_ACCOUNT_ID ile eşleşir |
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | ORGANIZATION_ID ile eşleşir |
| `SHIP_TO_LOCATION_ID` | [`HR_LOCATIONS_ALL`](21-kurulus.md#hr_locations_all) | LOCATION_ID ile eşleşir |
| `SHIP_TO_SITE_USE_ID` | [`HZ_CUST_SITE_USES_ALL`](06-musteri.md#hz_cust_site_uses_all) | SITE_USE_ID ile eşleşir |

## WSH_DELIVERY_ASSIGNMENTS

Satırların sevkiyata atanması

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DELIVERY_ID` | NUMBER |  | Sevkiyat |
| `DELIVERY_DETAIL_ID` | NUMBER |  | Sevkiyat satırı |
| `DELIVERY_ASSIGNMENT_ID` | NUMBER |  | Sevkiyat ataması * |
| `PARENT_DELIVERY_DETAIL_ID` | NUMBER |  | İçinde bulunduğu koli satırı * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `DELIVERY_ID` | [`WSH_NEW_DELIVERIES`](#wsh_new_deliveries) | DELIVERY_ID ile eşleşir |
| `DELIVERY_DETAIL_ID` | [`WSH_DELIVERY_DETAILS`](#wsh_delivery_details) | DELIVERY_DETAIL_ID ile eşleşir |

## WSH_NEW_DELIVERIES

Sevkiyatlar (irsaliye)

**Birincil anahtar:** `DELIVERY_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DELIVERY_ID` | NUMBER |  | Sevkiyat |
| `NAME` | VARCHAR2 |  | Ad |
| `INITIAL_PICKUP_LOCATION_ID` | NUMBER |  | İlk alım yeri |
| `INITIAL_PICKUP_DATE` | DATE |  | İlk alım tarihi |
| `ORGANIZATION_ID` | NUMBER |  | Organizasyon |
| `SHIP_METHOD_CODE` | VARCHAR2 |  | Sevkiyat yöntemi |
| `STATUS_CODE` | VARCHAR2 |  | Durum (OP açık, CO onaylandı, IT yolda, CL kapandı) |
| `WAYBILL` | VARCHAR2 |  | Taşıma belgesi |
| `CONFIRM_DATE` | DATE |  | Sevk onay tarihi |
| `SHIPMENT_DIRECTION` | VARCHAR2 |  | Sevkiyat yönü (O çıkış, I giriş) |
| `ULTIMATE_DROPOFF_DATE` | DATE |  | Son teslim tarihi |
| `ULTIMATE_DROPOFF_LOCATION_ID` | NUMBER |  | Son teslim yeri |

## WSH_DELIVERY_LEGS

Sevkiyat bacakları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DELIVERY_ID` | NUMBER |  | Sevkiyat |
| `PICK_UP_STOP_ID` | NUMBER |  | Alım durağı |
| `DELIVERY_LEG_ID` | NUMBER |  | Sevkiyat bacağı * |
| `DROP_OFF_STOP_ID` | NUMBER |  | İndirme durağı * |
| `SEQUENCE_NUMBER` | NUMBER |  | Sıra (bacak) * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `DELIVERY_ID` | [`WSH_NEW_DELIVERIES`](#wsh_new_deliveries) | DELIVERY_ID ile eşleşir |

## WSH_TRIPS

Seferler

**Birincil anahtar:** `TRIP_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `TRIP_ID` | NUMBER |  | Sefer |
| `NAME` | VARCHAR2 |  | Ad |
| `STATUS_CODE` | VARCHAR2 |  | Durum kodu * |
| `CARRIER_ID` | NUMBER |  | Taşıyıcı * |
| `SHIP_METHOD_CODE` | VARCHAR2 |  | Sevkiyat yöntemi * |
| `VEHICLE_NUM_PREFIX` | VARCHAR2 |  | Araç numarası ön eki * |
| `VEHICLE_NUMBER` | VARCHAR2 |  | Araç plakası veya numarası * |
| `PLANNED_FLAG` | VARCHAR2 |  | Planlandı mı? * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CARRIER_ID` | [`WSH_CARRIERS`](#wsh_carriers) | CARRIER_ID ile eşleşir |

## WSH_TRIP_STOPS

Sefer durakları

**Birincil anahtar:** `STOP_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `STOP_ID` | NUMBER |  | Durak |
| `STOP_LOCATION_ID` | NUMBER |  | Durağın yeri |
| `TRIP_ID` | NUMBER |  | Sefer |
| `ACTUAL_DEPARTURE_DATE` | DATE |  | Gerçek çıkış tarihi |
| `BATCH_ID` | NUMBER |  | Sevkiyat toplu işi |
| `PENDING_INTERFACE_FLAG` | VARCHAR2 |  | Aktarım bekliyor mu? |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `TRIP_ID` | [`WSH_TRIPS`](#wsh_trips) | TRIP_ID ile eşleşir |

## WSH_CARRIERS

Taşıyıcılar

**Birincil anahtar:** `CARRIER_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CARRIER_ID` | NUMBER |  | Taşıyıcı * |
| `FREIGHT_CODE` | VARCHAR2 |  | Taşıyıcı kodu * |
| `CARRIER_CLASSIFICATION` | VARCHAR2 |  | Taşıyıcı sınıfı * |
| `SCAC_CODE` | VARCHAR2 |  | SCAC taşıyıcı kodu * |
| `CURRENCY_CODE` | VARCHAR2 |  | Para birimi * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CURRENCY_CODE` | [`FND_CURRENCIES`](21-kurulus.md#fnd_currencies) | CURRENCY_CODE ile eşleşir |

## WSH_SERIAL_NUMBERS

Sevk edilen seri numaraları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DELIVERY_DETAIL_ID` | NUMBER |  | Sevkiyat satırı * |
| `FM_SERIAL_NUMBER` | VARCHAR2 |  | Başlangıç seri numarası * |
| `TO_SERIAL_NUMBER` | VARCHAR2 |  | Bitiş seri numarası * |
| `QUANTITY` | NUMBER |  | Miktar * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `DELIVERY_DETAIL_ID` | [`WSH_DELIVERY_DETAILS`](#wsh_delivery_details) | DELIVERY_DETAIL_ID ile eşleşir |

## WSH_PICKING_BATCHES

Toplama (pick release) toplu işleri

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BATCH_ID` | NUMBER |  | Toplu iş * |
| `NAME` | VARCHAR2 |  | Ad * |
| `ORGANIZATION_ID` | NUMBER |  | Organizasyon * |
| `ORDER_HEADER_ID` | NUMBER |  | Satış siparişi başlığı * |
| `ORDER_TYPE_ID` | NUMBER |  | Sipariş türü kimliği * |
| `CUSTOMER_ID` | NUMBER |  | Müşteri kimliği * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ORDER_TYPE_ID` | [`OE_TRANSACTION_TYPES_ALL`](11-siparis.md#oe_transaction_types_all) | TRANSACTION_TYPE_ID ile eşleşir |
| `CUSTOMER_ID` | [`HZ_CUST_ACCOUNTS`](06-musteri.md#hz_cust_accounts) | CUST_ACCOUNT_ID ile eşleşir |
