# Stok Hareketleri (INV) Modülü

[← Ana sayfa](../README.md) · 30 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`MTL_MATERIAL_TRANSACTIONS`](#mtl_material_transactions) | Stok hareketleri | 60 |
| [`MTL_MATERIAL_TRANSACTIONS_TEMP`](#mtl_material_transactions_temp) | İşlenmeyi bekleyen stok hareketleri | 8 |
| [`MTL_TRANSACTIONS_INTERFACE`](#mtl_transactions_interface) | Stok hareketi aktarım tablosu | 6 |
| [`MTL_TRANSACTION_TYPES`](#mtl_transaction_types) | Stok hareketi türleri | 7 |
| [`MTL_TXN_SOURCE_TYPES`](#mtl_txn_source_types) | Hareket kaynağı türleri | 5 |
| [`MTL_TRANSACTION_REASONS`](#mtl_transaction_reasons) | Hareket nedenleri | 4 |
| [`MTL_TRANSACTION_ACCOUNTS`](#mtl_transaction_accounts) | Stok hareketlerinin muhasebe kayıtları | 17 |
| [`MTL_TRANSACTION_LOT_NUMBERS`](#mtl_transaction_lot_numbers) | Hareketin parti satırları | 10 |
| [`MTL_UNIT_TRANSACTIONS`](#mtl_unit_transactions) | Hareketin seri numaraları | 7 |
| [`MTL_ONHAND_QUANTITIES_DETAIL`](#mtl_onhand_quantities_detail) | Eldeki stok | 12 |
| [`MTL_ONHAND_QUANTITIES`](#mtl_onhand_quantities) | Eldeki stok (eski ad, görünüm) | 7 |
| [`MTL_LOT_NUMBERS`](#mtl_lot_numbers) | Partiler (lot) | 7 |
| [`MTL_SERIAL_NUMBERS`](#mtl_serial_numbers) | Seri numaraları | 11 |
| [`MTL_RESERVATIONS`](#mtl_reservations) | Stok rezervasyonları | 14 |
| [`MTL_DEMAND`](#mtl_demand) | Eski talep ve rezervasyon kayıtları | 10 |
| [`MTL_TXN_REQUEST_HEADERS`](#mtl_txn_request_headers) | Taşıma emri (move order) başlıkları | 7 |
| [`MTL_TXN_REQUEST_LINES`](#mtl_txn_request_lines) | Taşıma emri satırları | 22 |
| [`MTL_SALES_ORDERS`](#mtl_sales_orders) | Satış siparişinin stok kaydındaki kimliği | 5 |
| [`MTL_GENERIC_DISPOSITIONS`](#mtl_generic_dispositions) | Hesap takma adları | 8 |
| [`MTL_CYCLE_COUNT_HEADERS`](#mtl_cycle_count_headers) | Döngüsel sayım tanımları | 7 |
| [`MTL_CYCLE_COUNT_ENTRIES`](#mtl_cycle_count_entries) | Döngüsel sayım kayıtları | 16 |
| [`MTL_PHYSICAL_INVENTORIES`](#mtl_physical_inventories) | Fiziksel sayımlar | 7 |
| [`MTL_PHYSICAL_INVENTORY_TAGS`](#mtl_physical_inventory_tags) | Sayım etiketleri | 12 |
| [`MTL_PHYSICAL_ADJUSTMENTS`](#mtl_physical_adjustments) | Sayım farkı düzeltmeleri | 10 |
| [`MTL_ABC_CLASSES`](#mtl_abc_classes) | ABC sınıfları | 5 |
| [`MTL_ABC_ASSIGNMENTS`](#mtl_abc_assignments) | Stokların ABC sınıfı | 4 |
| [`MTL_SAFETY_STOCKS`](#mtl_safety_stocks) | Emniyet stokları | 10 |
| [`MTL_INTERORG_PARAMETERS`](#mtl_interorg_parameters) | Organizasyonlar arası sevkiyat ağı | 6 |
| [`WMS_LICENSE_PLATE_NUMBERS`](#wms_license_plate_numbers) | Taşıma birimi numaraları (LPN) | 8 |
| [`CSI_ITEM_INSTANCES`](#csi_item_instances) | Kurulu ürünler (müşterideki veya stoktaki cihaz) | 13 |

## MTL_MATERIAL_TRANSACTIONS

Stok hareketleri

> Sorgularda görülen, açıklaması yazılmayan alanlar: `OWNING_TP_TYPE`, `PLANNING_ORGANIZATION_ID`, `SECONDARY_UOM_CODE`, `STOCK_IN_12M`, `STOCK_IN_24M`, `STOCK_IN_36M`, `STOCK_IN_3M`, `STOCK_IN_6M`, `STOCK_MVMT_12M`, `STOCK_MVMT_24M`, `STOCK_MVMT_36M`, `STOCK_MVMT_3M`, `STOCK_MVMT_6M`, `STOCK_OUT_12M`, `STOCK_OUT_24M`, `STOCK_OUT_36M`, `STOCK_OUT_3M`, `STOCK_OUT_6M`, `TO_PROJECT_ID`, `TO_TASK_ID`

**Birincil anahtar:** `TRANSACTION_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `TRANSACTION_ID` | NUMBER |  | Hareket kimliği |
| `ORGANIZATION_ID` | NUMBER |  | Organizasyon |
| `TRANSACTION_DATE` | DATE |  | Hareket tarihi |
| `INVENTORY_ITEM_ID` | NUMBER |  | Stok kimliği |
| `TRANSACTION_TYPE_ID` | NUMBER |  | Hareket türü kimliği |
| `PRIMARY_QUANTITY` | NUMBER |  | Miktar (ana birim) |
| `TRANSACTION_SOURCE_ID` | NUMBER |  | Hareketin kaynak kaydı |
| `TRANSACTION_QUANTITY` | NUMBER |  | Hareket miktarı |
| `TRANSACTION_SOURCE_TYPE_ID` | NUMBER |  | Hareket kaynağı türü (1 satınalma, 2 satış siparişi, 5 iş emri, 6 hesap takma adı, 8 iç sipariş, 13 stok) |
| `SUBINVENTORY_CODE` | VARCHAR2 |  | Alt depo kodu |
| `TRANSACTION_ACTION_ID` | NUMBER |  | Hareket işlemi türü (1 çıkış, 2 alt depo transferi, 3 organizasyon transferi, 21 yola çıkış, 27 giriş) |
| `RCV_TRANSACTION_ID` | NUMBER |  | Mal kabul hareketi |
| `TRANSACTION_UOM` | VARCHAR2 |  | Hareket birimi |
| `ACTUAL_COST` | NUMBER |  | Gerçek maliyet |
| `TRANSACTION_SOURCE_NAME` | VARCHAR2 |  | Hareket kaynağının adı |
| `TRX_SOURCE_LINE_ID` | NUMBER |  | Kaynak satırın numarası |
| `TRANSFER_ORGANIZATION_ID` | NUMBER |  | Karşı organizasyon |
| `TRANSACTION_REFERENCE` | VARCHAR2 |  | Hareket referansı |
| `TRANSFER_SUBINVENTORY` | VARCHAR2 |  | Karşı alt depo |
| `TRANSFER_TRANSACTION_ID` | NUMBER |  | Karşı hareket |
| `ACCT_PERIOD_ID` | NUMBER |  | Stok muhasebe dönemi |
| `COSTED_FLAG` | VARCHAR2 |  | Maliyetlendirildi mi? (N hayır, E hata, boş evet) |
| `TRANSACTION_COST` | NUMBER |  | Hareket maliyeti |
| `REASON_ID` | NUMBER |  | Neden |
| `FOB_POINT` | VARCHAR2 |  | FOB noktası |
| `OPERATION_SEQ_NUM` | NUMBER |  | Operasyon sıra numarası |
| `QUANTITY_ADJUSTED` | NUMBER |  | Düzeltilen miktar |
| `SHIPMENT_NUMBER` | NUMBER |  | Sevkiyat numarası |
| `SOURCE_CODE` | VARCHAR2 |  | Kaynak kodu |
| `PARENT_TRANSACTION_ID` | NUMBER |  | Üst hareket |
| `PROJECT_ID` | NUMBER |  | Proje |
| `TASK_ID` | NUMBER |  | Görev |
| `COST_GROUP_ID` | NUMBER |  | Maliyet grubu kimliği |
| `LOCATOR_ID` | NUMBER |  | Konum |
| `COST_UPDATE_ID` | NUMBER |  | Maliyet güncellemesi |
| `DISTRIBUTION_ACCOUNT_ID` | NUMBER |  | Dağıtım hesabı |
| `NEW_COST` | NUMBER |  | Yeni maliyet |
| `SOURCE_LINE_ID` | NUMBER |  | Kaynak satır |
| `SOURCE_PROJECT_ID` | NUMBER |  | Kaynak proje |
| `CURRENCY_CONVERSION_RATE` | NUMBER |  | Döviz kuru değeri |
| `ERROR_CODE` | VARCHAR2 |  | Hata kodu |
| `PM_COST_COLLECTED` | VARCHAR2 |  | Proje maliyetine aktarıldı mı? |
| `REVISION` | VARCHAR2 |  | Revizyon |
| `SOURCE_TASK_ID` | NUMBER |  | Kaynak görev |
| `TRANSFER_COST_GROUP_ID` | NUMBER |  | Karşı maliyet grubu |
| `CURRENCY_CODE` | VARCHAR2 |  | Para birimi |
| `ERROR_EXPLANATION` | VARCHAR2 |  | Hata açıklaması |
| `LOGICAL_TRANSACTION` | NUMBER |  | Mantıksal hareket mi? |
| `OWNING_ORGANIZATION_ID` | NUMBER |  | Sahip organizasyon |
| `PICKING_LINE_ID` | NUMBER |  | Toplama satırı |
| `PRIOR_COST` | NUMBER |  | Önceki maliyet |
| `TRANSACTION_SET_ID` | NUMBER |  | Hareket kümesi |
| `LPN_ID` | NUMBER |  | Taşıma birimi (LPN) |
| `MOVE_ORDER_LINE_ID` | NUMBER |  | Taşıma emri satırı |
| `MOVE_TRANSACTION_ID` | NUMBER |  | İlerletme hareketi |
| `REQUEST_ID` | NUMBER |  | Eşzamanlı istek |
| `SECONDARY_TRANSACTION_QUANTITY` | NUMBER |  | Hareket miktarı (ikinci birim) |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |
| `LAST_UPDATE_DATE` | DATE |  | Son değişiklik tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `INVENTORY_ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | INVENTORY_ITEM_ID ile eşleşir |
| `TRANSACTION_TYPE_ID` | [`MTL_TRANSACTION_TYPES`](#mtl_transaction_types) | TRANSACTION_TYPE_ID ile eşleşir |
| `TRANSACTION_SOURCE_TYPE_ID` | [`MTL_TXN_SOURCE_TYPES`](#mtl_txn_source_types) | TRANSACTION_SOURCE_TYPE_ID ile eşleşir |
| `RCV_TRANSACTION_ID` | [`RCV_TRANSACTIONS`](10-satinalma.md#rcv_transactions) | TRANSACTION_ID ile eşleşir |
| `TRX_SOURCE_LINE_ID` | [`OE_ORDER_LINES_ALL`](11-siparis.md#oe_order_lines_all) | LINE_ID ile eşleşir |
| `TRANSFER_ORGANIZATION_ID` | [`MTL_PARAMETERS`](13-stok-tanim.md#mtl_parameters) | ORGANIZATION_ID ile eşleşir |
| `REASON_ID` | [`MTL_TRANSACTION_REASONS`](#mtl_transaction_reasons) | REASON_ID ile eşleşir |
| `PROJECT_ID` | [`PA_PROJECTS_ALL`](19-proje.md#pa_projects_all) | PROJECT_ID ile eşleşir |
| `TASK_ID` | [`PA_TASKS`](19-proje.md#pa_tasks) | TASK_ID ile eşleşir |
| `COST_GROUP_ID` | [`CST_COST_GROUPS`](15-maliyet.md#cst_cost_groups) | COST_GROUP_ID ile eşleşir |
| `LOCATOR_ID` | [`MTL_ITEM_LOCATIONS`](13-stok-tanim.md#mtl_item_locations) | INVENTORY_LOCATION_ID ile eşleşir |
| `COST_UPDATE_ID` | [`CST_COST_UPDATES`](15-maliyet.md#cst_cost_updates) | COST_UPDATE_ID ile eşleşir |
| `DISTRIBUTION_ACCOUNT_ID` | [`GL_CODE_COMBINATIONS`](01-genel-muhasebe.md#gl_code_combinations) | CODE_COMBINATION_ID ile eşleşir |
| `CURRENCY_CODE` | [`FND_CURRENCIES`](21-kurulus.md#fnd_currencies) | CURRENCY_CODE ile eşleşir |
| `LPN_ID` | [`WMS_LICENSE_PLATE_NUMBERS`](#wms_license_plate_numbers) | LPN_ID ile eşleşir |

## MTL_MATERIAL_TRANSACTIONS_TEMP

İşlenmeyi bekleyen stok hareketleri

**Birincil anahtar:** `TRANSACTION_TEMP_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `TRANSACTION_TEMP_ID` | NUMBER |  | Geçici hareket kaydı |
| `ORGANIZATION_ID` | NUMBER |  | Organizasyon |
| `MOVE_ORDER_LINE_ID` | NUMBER |  | Taşıma emri satırı |
| `TRANSACTION_DATE` | DATE |  | Hareket tarihi |
| `TRANSACTION_SOURCE_TYPE_ID` | NUMBER |  | Hareket kaynağı türü (1 satınalma, 2 satış siparişi, 5 iş emri, 6 hesap takma adı, 8 iç sipariş, 13 stok) |
| `PICK_SLIP_NUMBER` | NUMBER |  | Toplama fişi numarası |
| `TRANSACTION_SOURCE_ID` | NUMBER |  | Hareketin kaynak kaydı |
| `TRANSFER_LPN_ID` | NUMBER |  | Aktarılan taşıma birimi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `TRANSACTION_SOURCE_TYPE_ID` | [`MTL_TXN_SOURCE_TYPES`](#mtl_txn_source_types) | TRANSACTION_SOURCE_TYPE_ID ile eşleşir |

## MTL_TRANSACTIONS_INTERFACE

Stok hareketi aktarım tablosu

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ORGANIZATION_ID` | NUMBER |  | Organizasyon |
| `PROCESS_FLAG` | VARCHAR2 |  | İşlem durumu (aktarım) |
| `TRANSACTION_DATE` | DATE |  | Hareket tarihi |
| `TRANSACTION_INTERFACE_ID` | NUMBER |  | Hareket aktarım kaydı |
| `TRANSACTION_SOURCE_ID` | NUMBER |  | Hareketin kaynak kaydı |
| `TRANSACTION_SOURCE_TYPE_ID` | NUMBER |  | Hareket kaynağı türü (1 satınalma, 2 satış siparişi, 5 iş emri, 6 hesap takma adı, 8 iç sipariş, 13 stok) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `TRANSACTION_SOURCE_TYPE_ID` | [`MTL_TXN_SOURCE_TYPES`](#mtl_txn_source_types) | TRANSACTION_SOURCE_TYPE_ID ile eşleşir |

## MTL_TRANSACTION_TYPES

Stok hareketi türleri

**Birincil anahtar:** `TRANSACTION_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `TRANSACTION_TYPE_ID` | NUMBER |  | Hareket türü kimliği |
| `TRANSACTION_TYPE_NAME` | VARCHAR2 |  | Hareket türü adı |
| `TRANSACTION_SOURCE_TYPE_ID` | NUMBER |  | Hareket kaynağı türü (1 satınalma, 2 satış siparişi, 5 iş emri, 6 hesap takma adı, 8 iç sipariş, 13 stok) |
| `DESCRIPTION` | VARCHAR2 |  | Açıklama |
| `TRANSACTION_ACTION_ID` | NUMBER |  | Hareket işlemi türü (1 çıkış, 2 alt depo transferi, 3 organizasyon transferi, 21 yola çıkış, 27 giriş) |
| `DISABLE_DATE` | DATE |  | Devre dışı kalma tarihi * |
| `USER_DEFINED_FLAG` | VARCHAR2 |  | Kullanıcı tanımlı mı? * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `TRANSACTION_SOURCE_TYPE_ID` | [`MTL_TXN_SOURCE_TYPES`](#mtl_txn_source_types) | TRANSACTION_SOURCE_TYPE_ID ile eşleşir |

## MTL_TXN_SOURCE_TYPES

Hareket kaynağı türleri

**Birincil anahtar:** `TRANSACTION_SOURCE_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `TRANSACTION_SOURCE_TYPE_ID` | NUMBER |  | Hareket kaynağı türü (1 satınalma, 2 satış siparişi, 5 iş emri, 6 hesap takma adı, 8 iç sipariş, 13 stok) |
| `TRANSACTION_SOURCE_TYPE_NAME` | VARCHAR2 |  | Hareket kaynağı türü adı |
| `DESCRIPTION` | VARCHAR2 |  | Açıklama |
| `DISABLE_DATE` | DATE |  | Devre dışı kalma tarihi * |
| `USER_DEFINED_FLAG` | VARCHAR2 |  | Kullanıcı tanımlı mı? * |

## MTL_TRANSACTION_REASONS

Hareket nedenleri

**Birincil anahtar:** `REASON_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `REASON_ID` | NUMBER |  | Neden |
| `REASON_NAME` | VARCHAR2 |  | Neden adı |
| `DESCRIPTION` | VARCHAR2 |  | Açıklama |
| `DISABLE_DATE` | DATE |  | Devre dışı kalma tarihi * |

## MTL_TRANSACTION_ACCOUNTS

Stok hareketlerinin muhasebe kayıtları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `TRANSACTION_ID` | NUMBER |  | Hareket kimliği |
| `INV_SUB_LEDGER_ID` | NUMBER |  | Stok muhasebe satırı |
| `ACCOUNTING_LINE_TYPE` | NUMBER |  | Muhasebe satır türü |
| `REFERENCE_ACCOUNT` | NUMBER |  | Karşı hesap |
| `BASE_TRANSACTION_VALUE` | NUMBER |  | Hareketin değeri (şirket para birimi) |
| `ORGANIZATION_ID` | NUMBER |  | Organizasyon |
| `TRANSACTION_DATE` | DATE |  | Hareket tarihi |
| `PRIMARY_QUANTITY` | NUMBER |  | Miktar (ana birim) |
| `TRANSACTION_SOURCE_TYPE_ID` | NUMBER |  | Hareket kaynağı türü (1 satınalma, 2 satış siparişi, 5 iş emri, 6 hesap takma adı, 8 iç sipariş, 13 stok) |
| `COST_ELEMENT_ID` | NUMBER |  | Maliyet unsuru kimliği |
| `INVENTORY_ITEM_ID` | NUMBER |  | Stok kimliği |
| `TRANSACTION_SOURCE_ID` | NUMBER |  | Hareketin kaynak kaydı |
| `RATE_OR_AMOUNT` | VARCHAR2 |  | Yüzde mi tutar mı? |
| `RESOURCE_ID` | NUMBER |  | Kaynak (kişi, makine veya işçilik) |
| `BASIS_TYPE` | VARCHAR2 |  | Esas türü (birim, lot) |
| `CURRENCY_CONVERSION_RATE` | NUMBER |  | Döviz kuru değeri |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `TRANSACTION_ID` | [`MTL_MATERIAL_TRANSACTIONS`](#mtl_material_transactions) | TRANSACTION_ID ile eşleşir |
| `REFERENCE_ACCOUNT` | [`GL_CODE_COMBINATIONS`](01-genel-muhasebe.md#gl_code_combinations) | CODE_COMBINATION_ID ile eşleşir |
| `TRANSACTION_SOURCE_TYPE_ID` | [`MTL_TXN_SOURCE_TYPES`](#mtl_txn_source_types) | TRANSACTION_SOURCE_TYPE_ID ile eşleşir |
| `COST_ELEMENT_ID` | [`CST_COST_ELEMENTS`](15-maliyet.md#cst_cost_elements) | COST_ELEMENT_ID ile eşleşir |
| `INVENTORY_ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | INVENTORY_ITEM_ID ile eşleşir |

## MTL_TRANSACTION_LOT_NUMBERS

Hareketin parti satırları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOT_NUMBER` | VARCHAR2 |  | Parti (lot) numarası |
| `TRANSACTION_ID` | NUMBER |  | Hareket kimliği |
| `SERIAL_TRANSACTION_ID` | NUMBER |  | Seri hareketi |
| `PRIMARY_QUANTITY` | NUMBER |  | Miktar (ana birim) |
| `INVENTORY_ITEM_ID` | NUMBER |  | Stok kimliği |
| `TRANSACTION_QUANTITY` | NUMBER |  | Hareket miktarı |
| `ORGANIZATION_ID` | NUMBER |  | Organizasyon |
| `GRADE_CODE` | VARCHAR2 |  | Kalite derecesi |
| `SECONDARY_TRANSACTION_QUANTITY` | NUMBER |  | Hareket miktarı (ikinci birim) |
| `TRANSACTION_DATE` | DATE |  | Hareket tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `TRANSACTION_ID` | [`MTL_MATERIAL_TRANSACTIONS`](#mtl_material_transactions) | TRANSACTION_ID ile eşleşir |
| `INVENTORY_ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | INVENTORY_ITEM_ID ile eşleşir |

## MTL_UNIT_TRANSACTIONS

Hareketin seri numaraları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SERIAL_NUMBER` | VARCHAR2 |  | Seri numarası |
| `TRANSACTION_ID` | NUMBER |  | Hareket kimliği |
| `TRANSACTION_DATE` | DATE |  | Hareket tarihi * |
| `INVENTORY_ITEM_ID` | NUMBER |  | Stok kimliği * |
| `ORGANIZATION_ID` | NUMBER |  | Organizasyon * |
| `SUBINVENTORY_CODE` | VARCHAR2 |  | Alt depo kodu * |
| `LOCATOR_ID` | NUMBER |  | Konum * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `TRANSACTION_ID` | [`MTL_MATERIAL_TRANSACTIONS`](#mtl_material_transactions) | TRANSACTION_ID ile eşleşir |
| `INVENTORY_ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | INVENTORY_ITEM_ID ile eşleşir |
| `LOCATOR_ID` | [`MTL_ITEM_LOCATIONS`](13-stok-tanim.md#mtl_item_locations) | INVENTORY_LOCATION_ID ile eşleşir |

## MTL_ONHAND_QUANTITIES_DETAIL

Eldeki stok

> Sorgularda görülen, açıklaması yazılmayan alanlar: `ORIG_DATE_RECEIVED`, `OWNING_TP_TYPE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ORGANIZATION_ID` | NUMBER |  | Organizasyon |
| `INVENTORY_ITEM_ID` | NUMBER |  | Stok kimliği |
| `PRIMARY_TRANSACTION_QUANTITY` | NUMBER |  | Hareket miktarı (ana birim) |
| `SUBINVENTORY_CODE` | VARCHAR2 |  | Alt depo kodu |
| `LOT_NUMBER` | VARCHAR2 |  | Parti (lot) numarası |
| `LOCATOR_ID` | NUMBER |  | Konum |
| `IS_CONSIGNED` | VARCHAR2 |  | Konsinye stok mu? |
| `LPN_ID` | NUMBER |  | Taşıma birimi (LPN) |
| `REVISION` | VARCHAR2 |  | Revizyon |
| `COST_GROUP_ID` | NUMBER |  | Maliyet grubu kimliği |
| `TRANSACTION_QUANTITY` | NUMBER |  | Hareket miktarı |
| `OWNING_ORGANIZATION_ID` | NUMBER |  | Sahip organizasyon |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `INVENTORY_ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | INVENTORY_ITEM_ID ile eşleşir |
| `LOCATOR_ID` | [`MTL_ITEM_LOCATIONS`](13-stok-tanim.md#mtl_item_locations) | INVENTORY_LOCATION_ID ile eşleşir |
| `LPN_ID` | [`WMS_LICENSE_PLATE_NUMBERS`](#wms_license_plate_numbers) | LPN_ID ile eşleşir |
| `COST_GROUP_ID` | [`CST_COST_GROUPS`](15-maliyet.md#cst_cost_groups) | COST_GROUP_ID ile eşleşir |

## MTL_ONHAND_QUANTITIES

Eldeki stok (eski ad, görünüm)

> Sürüm 12'de asıl kayıtlar `MTL_ONHAND_QUANTITIES_DETAIL` tablosundadır; bu ad geriye dönük uyumluluk için durur.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ORGANIZATION_ID` | NUMBER |  | Organizasyon |
| `INVENTORY_ITEM_ID` | NUMBER |  | Stok kimliği |
| `TRANSACTION_QUANTITY` | NUMBER |  | Hareket miktarı |
| `LOCATOR_ID` | NUMBER |  | Konum |
| `SUBINVENTORY_CODE` | VARCHAR2 |  | Alt depo kodu |
| `DATE_RECEIVED` | DATE |  | Giriş tarihi (yaş hesabı) * |
| `LOT_NUMBER` | VARCHAR2 |  | Parti (lot) numarası * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `INVENTORY_ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | INVENTORY_ITEM_ID ile eşleşir |
| `LOCATOR_ID` | [`MTL_ITEM_LOCATIONS`](13-stok-tanim.md#mtl_item_locations) | INVENTORY_LOCATION_ID ile eşleşir |

## MTL_LOT_NUMBERS

Partiler (lot)

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `EXPIRATION_DATE` | DATE |  | Son geçerlilik tarihi |
| `INVENTORY_ITEM_ID` | NUMBER |  | Stok kimliği |
| `LOT_NUMBER` | VARCHAR2 |  | Parti (lot) numarası |
| `ORGANIZATION_ID` | NUMBER |  | Organizasyon |
| `STATUS_ID` | NUMBER |  | Durum kimliği |
| `GRADE_CODE` | VARCHAR2 |  | Kalite derecesi |
| `ORIGINATION_DATE` | DATE |  | Partinin oluşma tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `INVENTORY_ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | INVENTORY_ITEM_ID ile eşleşir |

## MTL_SERIAL_NUMBERS

Seri numaraları

> Sorgularda görülen, açıklaması yazılmayan alanlar: `GROUP_MARK_ID`, `LAST_TXN_SOURCE_ID`, `LAST_TXN_SOURCE_TYPE_ID`, `LINE_MARK_ID`, `LOT_LINE_MARK_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `INVENTORY_ITEM_ID` | NUMBER |  | Stok kimliği |
| `SERIAL_NUMBER` | VARCHAR2 |  | Seri numarası |
| `CURRENT_ORGANIZATION_ID` | NUMBER |  | Güncel organizasyon |
| `LOT_NUMBER` | VARCHAR2 |  | Parti (lot) numarası |
| `CURRENT_STATUS` | VARCHAR2 |  | Güncel durum |
| `CURRENT_SUBINVENTORY_CODE` | VARCHAR2 |  | Güncel alt depo |
| `LAST_TRANSACTION_ID` | NUMBER |  | Son hareket |
| `GEN_OBJECT_ID` | NUMBER |  | Genel nesne kimliği |
| `ORIGINAL_WIP_ENTITY_ID` | NUMBER |  | İlk iş emri |
| `RESERVATION_ID` | NUMBER |  | Rezervasyon |
| `STATUS_ID` | NUMBER |  | Durum kimliği |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `INVENTORY_ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | INVENTORY_ITEM_ID ile eşleşir |
| `RESERVATION_ID` | [`MTL_RESERVATIONS`](#mtl_reservations) | RESERVATION_ID ile eşleşir |

## MTL_RESERVATIONS

Stok rezervasyonları

**Birincil anahtar:** `RESERVATION_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `RESERVATION_ID` | NUMBER |  | Rezervasyon * |
| `PRIMARY_RESERVATION_QUANTITY` | NUMBER |  | Rezerve miktar (ana birim) |
| `DEMAND_SOURCE_HEADER_ID` | NUMBER |  | Talep kaynağının başlığı |
| `INVENTORY_ITEM_ID` | NUMBER |  | Stok kimliği |
| `ORGANIZATION_ID` | NUMBER |  | Organizasyon |
| `SUBINVENTORY_CODE` | VARCHAR2 |  | Alt depo kodu |
| `DEMAND_SOURCE_TYPE_ID` | NUMBER |  | Talep kaynağı türü * |
| `DEMAND_SOURCE_LINE_ID` | NUMBER |  | Talep kaynağının satırı * |
| `SUPPLY_SOURCE_TYPE_ID` | NUMBER |  | Karşılama kaynağı türü * |
| `LOT_NUMBER` | VARCHAR2 |  | Parti (lot) numarası * |
| `LOCATOR_ID` | NUMBER |  | Konum * |
| `RESERVATION_QUANTITY` | NUMBER |  | Rezerve miktar * |
| `RESERVATION_UOM_CODE` | VARCHAR2 |  | Rezervasyon birimi * |
| `REQUIREMENT_DATE` | DATE |  | İhtiyaç günü * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `INVENTORY_ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | INVENTORY_ITEM_ID ile eşleşir |
| `DEMAND_SOURCE_TYPE_ID` | [`MTL_TXN_SOURCE_TYPES`](#mtl_txn_source_types) | TRANSACTION_SOURCE_TYPE_ID ile eşleşir |
| `LOCATOR_ID` | [`MTL_ITEM_LOCATIONS`](13-stok-tanim.md#mtl_item_locations) | INVENTORY_LOCATION_ID ile eşleşir |

## MTL_DEMAND

Eski talep ve rezervasyon kayıtları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DEMAND_ID` | NUMBER |  | Talep * |
| `ORGANIZATION_ID` | NUMBER |  | Organizasyon * |
| `INVENTORY_ITEM_ID` | NUMBER |  | Stok kimliği * |
| `DEMAND_SOURCE_TYPE` | VARCHAR2 |  | Talep kaynağı türü (eski) * |
| `DEMAND_SOURCE_HEADER_ID` | NUMBER |  | Talep kaynağının başlığı * |
| `DEMAND_SOURCE_LINE` | VARCHAR2 |  | Talep kaynağının satırı (eski) * |
| `REQUIREMENT_DATE` | DATE |  | İhtiyaç günü * |
| `LINE_ITEM_QUANTITY` | NUMBER |  | Satırdaki talep miktarı * |
| `COMPLETED_QUANTITY` | NUMBER |  | Karşılanan miktar * |
| `RESERVATION_QUANTITY` | NUMBER |  | Rezerve miktar * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `INVENTORY_ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | INVENTORY_ITEM_ID ile eşleşir |

## MTL_TXN_REQUEST_HEADERS

Taşıma emri (move order) başlıkları

**Birincil anahtar:** `HEADER_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `HEADER_ID` | NUMBER |  | Taşıma emri kimliği |
| `REQUEST_NUMBER` | VARCHAR2 |  | İstek numarası |
| `DESCRIPTION` | VARCHAR2 |  | Açıklama |
| `MOVE_ORDER_TYPE` | VARCHAR2 |  | Taşıma emri türü |
| `HEADER_STATUS` | VARCHAR2 |  | Başlık durumu |
| `ORGANIZATION_ID` | NUMBER |  | Organizasyon |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |

## MTL_TXN_REQUEST_LINES

Taşıma emri satırları

> Sorgularda görülen, açıklaması yazılmayan alanlar: `FROM_LOCATOR_ID`, `TO_ACCOUNT_ID`, `TO_LOCATOR_ID`, `TXN_SOURCE_LINE_ID`

**Birincil anahtar:** `LINE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LINE_ID` | NUMBER |  | Satır kimliği |
| `HEADER_ID` | NUMBER |  | Başlık kimliği |
| `QUANTITY` | NUMBER |  | Miktar |
| `FROM_SUBINVENTORY_CODE` | VARCHAR2 |  | Çıkış alt deposu |
| `LINE_NUMBER` | NUMBER |  | Satır no |
| `LOT_NUMBER` | VARCHAR2 |  | Parti (lot) numarası |
| `QUANTITY_DELIVERED` | NUMBER |  | Teslim edilen miktar |
| `QUANTITY_DETAILED` | NUMBER |  | Ayrıntılandırılan miktar |
| `SERIAL_NUMBER_END` | VARCHAR2 |  | Son seri numarası |
| `SERIAL_NUMBER_START` | VARCHAR2 |  | İlk seri numarası |
| `TO_SUBINVENTORY_CODE` | VARCHAR2 |  | Hedef alt depo kodu |
| `UOM_CODE` | VARCHAR2 |  | Birim kodu |
| `DATE_REQUIRED` | DATE |  | Gereken tarih |
| `INVENTORY_ITEM_ID` | NUMBER |  | Stok kimliği |
| `LINE_STATUS` | VARCHAR2 |  | Satır durumu |
| `ORGANIZATION_ID` | NUMBER |  | Organizasyon |
| `PICK_SLIP_NUMBER` | NUMBER |  | Toplama fişi numarası |
| `REASON_ID` | NUMBER |  | Neden |
| `REFERENCE` | VARCHAR2 |  | Referans |
| `REVISION` | VARCHAR2 |  | Revizyon |
| `TRANSACTION_TYPE_ID` | NUMBER |  | Hareket türü kimliği |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `HEADER_ID` | [`MTL_TXN_REQUEST_HEADERS`](#mtl_txn_request_headers) | HEADER_ID ile eşleşir |
| `INVENTORY_ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | INVENTORY_ITEM_ID ile eşleşir |
| `REASON_ID` | [`MTL_TRANSACTION_REASONS`](#mtl_transaction_reasons) | REASON_ID ile eşleşir |
| `TRANSACTION_TYPE_ID` | [`MTL_TRANSACTION_TYPES`](#mtl_transaction_types) | TRANSACTION_TYPE_ID ile eşleşir |

## MTL_SALES_ORDERS

Satış siparişinin stok kaydındaki kimliği

**Birincil anahtar:** `SALES_ORDER_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SALES_ORDER_ID` | NUMBER |  | Satış siparişi (stok kaydındaki kimlik) |
| `ENABLED_FLAG` | VARCHAR2 |  | Etkin işareti * |
| `SEGMENT1` | VARCHAR2 |  | Satış siparişinin numarası |
| `SEGMENT2` | VARCHAR2 |  | Satış siparişinin türü |
| `SEGMENT3` | VARCHAR2 |  | Siparişin kaynağı |

## MTL_GENERIC_DISPOSITIONS

Hesap takma adları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DISPOSITION_ID` | NUMBER |  | Kullanım nedeni |
| `ORGANIZATION_ID` | NUMBER |  | Organizasyon |
| `DESCRIPTION` | VARCHAR2 |  | Açıklama * |
| `DISTRIBUTION_ACCOUNT` | NUMBER |  | Muhasebe hesabı (takma ad) * |
| `EFFECTIVE_DATE` | DATE |  | Yürürlük tarihi * |
| `DISABLE_DATE` | DATE |  | Devre dışı kalma tarihi * |
| `ENABLED_FLAG` | VARCHAR2 |  | Etkin işareti * |
| `SEGMENT1` | VARCHAR2 |  | Hesap takma adı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `DISTRIBUTION_ACCOUNT` | [`GL_CODE_COMBINATIONS`](01-genel-muhasebe.md#gl_code_combinations) | CODE_COMBINATION_ID ile eşleşir |

## MTL_CYCLE_COUNT_HEADERS

Döngüsel sayım tanımları

**Birincil anahtar:** `CYCLE_COUNT_HEADER_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CYCLE_COUNT_HEADER_ID` | NUMBER |  | Sayım tanımı |
| `CYCLE_COUNT_HEADER_NAME` | VARCHAR2 |  | Sayım tanımı adı |
| `ORGANIZATION_ID` | NUMBER |  | Organizasyon |
| `DISABLE_DATE` | DATE |  | Devre dışı kalma tarihi |
| `CONTAINER_ENABLED_FLAG` | VARCHAR2 |  | Taşıma birimi (LPN) sayılsın mı? |
| `DESCRIPTION` | VARCHAR2 |  | Açıklama * |
| `INVENTORY_ADJUSTMENT_ACCOUNT` | NUMBER |  | Sayım farkı hesabı * |

## MTL_CYCLE_COUNT_ENTRIES

Döngüsel sayım kayıtları

> Sorgularda görülen, açıklaması yazılmayan alanlar: `COUNT_DUE_DATE`, `COUNT_LIST_SEQUENCE`, `COUNT_QUANTITY_CURRENT`, `COUNT_QUANTITY_FIRST`, `COUNT_UOM_CURRENT`, `ITEM_UNIT_COST`, `NEG_ADJUSTMENT_QUANTITY`, `SERIAL_DETAIL`

**Birincil anahtar:** `CYCLE_COUNT_ENTRY_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CYCLE_COUNT_ENTRY_ID` | NUMBER |  | Sayım kaydı |
| `CYCLE_COUNT_HEADER_ID` | NUMBER |  | Sayım tanımı |
| `ENTRY_STATUS_CODE` | VARCHAR2 |  | Kayıt durumu |
| `INVENTORY_ITEM_ID` | NUMBER |  | Stok kimliği |
| `LOCATOR_ID` | NUMBER |  | Konum |
| `ORGANIZATION_ID` | NUMBER |  | Organizasyon |
| `SUBINVENTORY` | VARCHAR2 |  | Alt depo |
| `LOT_NUMBER` | VARCHAR2 |  | Parti (lot) numarası |
| `REVISION` | VARCHAR2 |  | Revizyon |
| `COST_GROUP_ID` | NUMBER |  | Maliyet grubu kimliği |
| `COUNT_DATE_CURRENT` | DATE |  | Güncel sayım tarihi |
| `OUTERMOST_LPN_ID` | NUMBER |  | En dıştaki taşıma birimi |
| `PARENT_LPN_ID` | NUMBER |  | Üst taşıma birimi |
| `COUNT_TYPE_CODE` | VARCHAR2 |  | Sayım türü |
| `SERIAL_NUMBER` | VARCHAR2 |  | Seri numarası |
| `ADJUSTMENT_QUANTITY` | NUMBER |  | Fark miktarı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CYCLE_COUNT_HEADER_ID` | [`MTL_CYCLE_COUNT_HEADERS`](#mtl_cycle_count_headers) | CYCLE_COUNT_HEADER_ID ile eşleşir |
| `INVENTORY_ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | INVENTORY_ITEM_ID ile eşleşir |
| `LOCATOR_ID` | [`MTL_ITEM_LOCATIONS`](13-stok-tanim.md#mtl_item_locations) | INVENTORY_LOCATION_ID ile eşleşir |
| `COST_GROUP_ID` | [`CST_COST_GROUPS`](15-maliyet.md#cst_cost_groups) | COST_GROUP_ID ile eşleşir |
| `PARENT_LPN_ID` | [`WMS_LICENSE_PLATE_NUMBERS`](#wms_license_plate_numbers) | LPN_ID ile eşleşir |

## MTL_PHYSICAL_INVENTORIES

Fiziksel sayımlar

**Birincil anahtar:** `PHYSICAL_INVENTORY_ID`, `ORGANIZATION_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PHYSICAL_INVENTORY_ID` | NUMBER |  | Fiziksel sayım |
| `ORGANIZATION_ID` | NUMBER |  | Organizasyon |
| `PHYSICAL_INVENTORY_NAME` | VARCHAR2 |  | Fiziksel sayım adı |
| `DESCRIPTION` | VARCHAR2 |  | Açıklama * |
| `PHYSICAL_INVENTORY_DATE` | DATE |  | Sayım tarihi * |
| `LAST_ADJUSTMENT_DATE` | DATE |  | Son düzeltme tarihi * |
| `FREEZE_DATE` | DATE |  | Stokun dondurulduğu tarih * |

## MTL_PHYSICAL_INVENTORY_TAGS

Sayım etiketleri

> Sorgularda görülen, açıklaması yazılmayan alanlar: `SERIAL_NUM`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ADJUSTMENT_ID` | NUMBER |  | Düzeltme kimliği |
| `COST_GROUP_ID` | NUMBER |  | Maliyet grubu kimliği |
| `INVENTORY_ITEM_ID` | NUMBER |  | Stok kimliği |
| `LOCATOR_ID` | NUMBER |  | Konum |
| `LOT_NUMBER` | VARCHAR2 |  | Parti (lot) numarası |
| `ORGANIZATION_ID` | NUMBER |  | Organizasyon |
| `OUTERMOST_LPN_ID` | NUMBER |  | En dıştaki taşıma birimi |
| `PARENT_LPN_ID` | NUMBER |  | Üst taşıma birimi |
| `PHYSICAL_INVENTORY_ID` | NUMBER |  | Fiziksel sayım |
| `REVISION` | VARCHAR2 |  | Revizyon |
| `SUBINVENTORY` | VARCHAR2 |  | Alt depo |
| `TAG_NUMBER` | VARCHAR2 |  | Etiket numarası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `COST_GROUP_ID` | [`CST_COST_GROUPS`](15-maliyet.md#cst_cost_groups) | COST_GROUP_ID ile eşleşir |
| `INVENTORY_ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | INVENTORY_ITEM_ID ile eşleşir |
| `LOCATOR_ID` | [`MTL_ITEM_LOCATIONS`](13-stok-tanim.md#mtl_item_locations) | INVENTORY_LOCATION_ID ile eşleşir |
| `PARENT_LPN_ID` | [`WMS_LICENSE_PLATE_NUMBERS`](#wms_license_plate_numbers) | LPN_ID ile eşleşir |

## MTL_PHYSICAL_ADJUSTMENTS

Sayım farkı düzeltmeleri

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `INVENTORY_ITEM_ID` | NUMBER |  | Stok kimliği |
| `ORGANIZATION_ID` | NUMBER |  | Organizasyon |
| `PHYSICAL_INVENTORY_ID` | NUMBER |  | Fiziksel sayım |
| `ADJUSTMENT_ID` | NUMBER |  | Düzeltme kimliği |
| `APPROVAL_STATUS` | VARCHAR2 |  | Düzeltmenin onay durumu |
| `SUBINVENTORY_NAME` | VARCHAR2 |  | Sayılan alt depo * |
| `SYSTEM_QUANTITY` | NUMBER |  | Sistemdeki miktar * |
| `COUNT_QUANTITY` | NUMBER |  | Sayılan miktar * |
| `ADJUSTMENT_QUANTITY` | NUMBER |  | Fark miktarı * |
| `ACTUAL_COST` | NUMBER |  | Gerçek maliyet * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `INVENTORY_ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | INVENTORY_ITEM_ID ile eşleşir |

## MTL_ABC_CLASSES

ABC sınıfları

**Birincil anahtar:** `ABC_CLASS_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ABC_CLASS_ID` | NUMBER |  | ABC sınıfı kimliği |
| `ABC_CLASS_NAME` | VARCHAR2 |  | ABC sınıfı adı |
| `ORGANIZATION_ID` | NUMBER |  | Organizasyon |
| `DESCRIPTION` | VARCHAR2 |  | Açıklama * |
| `DISABLE_DATE` | DATE |  | Devre dışı kalma tarihi * |

## MTL_ABC_ASSIGNMENTS

Stokların ABC sınıfı

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ABC_CLASS_ID` | NUMBER |  | ABC sınıfı kimliği |
| `ASSIGNMENT_GROUP_ID` | NUMBER |  | Atama grubu |
| `INVENTORY_ITEM_ID` | NUMBER |  | Stok kimliği |
| `SEQUENCE_NUMBER` | NUMBER |  | Sıra (bacak) * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ABC_CLASS_ID` | [`MTL_ABC_CLASSES`](#mtl_abc_classes) | ABC_CLASS_ID ile eşleşir |
| `INVENTORY_ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | INVENTORY_ITEM_ID ile eşleşir |

## MTL_SAFETY_STOCKS

Emniyet stokları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `EFFECTIVITY_DATE` | DATE |  | Geçerliliğin başladığı tarih |
| `INVENTORY_ITEM_ID` | NUMBER |  | Stok kimliği |
| `ORGANIZATION_ID` | NUMBER |  | Organizasyon |
| `SAFETY_STOCK_QUANTITY` | NUMBER |  | Emniyet stoku miktarı |
| `FORECAST_DESIGNATOR` | VARCHAR2 |  | Tahmin adı |
| `PROJECT_ID` | NUMBER |  | Proje |
| `SAFETY_STOCK_CODE` | VARCHAR2 |  | Emniyet stoku yöntemi |
| `SAFETY_STOCK_PERCENT` | NUMBER |  | Emniyet stoku yüzdesi |
| `SERVICE_LEVEL` | VARCHAR2 |  | Hizmet düzeyi |
| `TASK_ID` | NUMBER |  | Görev |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `INVENTORY_ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | INVENTORY_ITEM_ID ile eşleşir |
| `PROJECT_ID` | [`PA_PROJECTS_ALL`](19-proje.md#pa_projects_all) | PROJECT_ID ile eşleşir |
| `TASK_ID` | [`PA_TASKS`](19-proje.md#pa_tasks) | TASK_ID ile eşleşir |

## MTL_INTERORG_PARAMETERS

Organizasyonlar arası sevkiyat ağı

> Sorgularda görülen, açıklaması yazılmayan alanlar: `ELEMENTAL_VISIBILITY_ENABLED`, `MANUAL_RECEIPT_EXPENSE`, `MATL_INTERORG_TRANSFER_CODE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `FROM_ORGANIZATION_ID` | NUMBER |  | Gönderen organizasyon |
| `TO_ORGANIZATION_ID` | NUMBER |  | Alan organizasyon |
| `FOB_POINT` | VARCHAR2 |  | FOB noktası |
| `INTRANSIT_INV_ACCOUNT` | NUMBER |  | Yoldaki mal hesabı |
| `INTRANSIT_TYPE` | VARCHAR2 |  | Yoldaki mal türü |
| `INTERNAL_ORDER_REQUIRED_FLAG` | VARCHAR2 |  | İç sipariş zorunlu mu? |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `FROM_ORGANIZATION_ID` | [`MTL_PARAMETERS`](13-stok-tanim.md#mtl_parameters) | ORGANIZATION_ID ile eşleşir |
| `TO_ORGANIZATION_ID` | [`MTL_PARAMETERS`](13-stok-tanim.md#mtl_parameters) | ORGANIZATION_ID ile eşleşir |

## WMS_LICENSE_PLATE_NUMBERS

Taşıma birimi numaraları (LPN)

**Birincil anahtar:** `LPN_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LPN_ID` | NUMBER |  | Taşıma birimi (LPN) |
| `LICENSE_PLATE_NUMBER` | VARCHAR2 |  | Taşıma birimi (LPN) numarası |
| `PARENT_LPN_ID` | NUMBER |  | Üst taşıma birimi * |
| `ORGANIZATION_ID` | NUMBER |  | Organizasyon * |
| `SUBINVENTORY_CODE` | VARCHAR2 |  | Alt depo kodu * |
| `LOCATOR_ID` | NUMBER |  | Konum * |
| `LPN_CONTEXT` | NUMBER |  | Taşıma biriminin durumu * |
| `INVENTORY_ITEM_ID` | NUMBER |  | Stok kimliği * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PARENT_LPN_ID` | [`WMS_LICENSE_PLATE_NUMBERS`](#wms_license_plate_numbers) | LPN_ID ile eşleşir (aynı tablo) |
| `LOCATOR_ID` | [`MTL_ITEM_LOCATIONS`](13-stok-tanim.md#mtl_item_locations) | INVENTORY_LOCATION_ID ile eşleşir |
| `INVENTORY_ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | INVENTORY_ITEM_ID ile eşleşir |

## CSI_ITEM_INSTANCES

Kurulu ürünler (müşterideki veya stoktaki cihaz)

> Sorgularda görülen, açıklaması yazılmayan alanlar: `INSTALL_LOCATION_ID`, `INV_MASTER_ORGANIZATION_ID`, `INV_ORGANIZATION_ID`, `INV_SUBINVENTORY_NAME`

**Birincil anahtar:** `INSTANCE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `INSTANCE_ID` | NUMBER |  | Ürün örneği |
| `INSTANCE_NUMBER` | VARCHAR2 |  | Ürün örneği numarası |
| `INVENTORY_ITEM_ID` | NUMBER |  | Stok kimliği |
| `LAST_VLD_ORGANIZATION_ID` | NUMBER |  | Doğrulayan depo organizasyonu |
| `SERIAL_NUMBER` | VARCHAR2 |  | Seri numarası |
| `ACTIVE_END_DATE` | DATE |  | Etkinlik bitiş tarihi |
| `ACTIVE_START_DATE` | DATE |  | Etkinlik başlangıç tarihi |
| `INSTANCE_DESCRIPTION` | VARCHAR2 |  | Ürün örneği açıklaması |
| `INSTANCE_STATUS_ID` | NUMBER |  | Ürün örneği durumu |
| `LOCATION_TYPE_CODE` | VARCHAR2 |  | Yer türü |
| `OWNER_PARTY_ID` | NUMBER |  | Sahibin taraf kimliği |
| `CATEGORY_ID` | NUMBER |  | Kategori |
| `LOCATION_ID` | NUMBER |  | Yer kimliği |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `INVENTORY_ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | INVENTORY_ITEM_ID ile eşleşir |
