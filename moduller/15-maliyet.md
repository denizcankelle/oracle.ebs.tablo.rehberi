# Maliyet Yönetimi (CST) Modülü

[← Ana sayfa](../README.md) · 14 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`CST_ITEM_COSTS`](#cst_item_costs) | Stok maliyetleri | 21 |
| [`CST_ITEM_COST_DETAILS`](#cst_item_cost_details) | Stok maliyetinin bileşenleri | 22 |
| [`CST_COST_TYPES`](#cst_cost_types) | Maliyet türleri | 8 |
| [`CST_COST_ELEMENTS`](#cst_cost_elements) | Maliyet unsurları (malzeme, işçilik) | 3 |
| [`CST_COST_GROUPS`](#cst_cost_groups) | Maliyet grupları | 6 |
| [`CST_COST_UPDATES`](#cst_cost_updates) | Standart maliyet güncellemeleri | 17 |
| [`CST_ELEMENTAL_COSTS`](#cst_elemental_costs) | Unsur bazında güncel maliyet | 5 |
| [`CST_QUANTITY_LAYERS`](#cst_quantity_layers) | Ortalama maliyet katmanları | 9 |
| [`CST_INV_LAYERS`](#cst_inv_layers) | FIFO ve LIFO maliyet katmanları | 6 |
| [`CST_PERIOD_CLOSE_SUMMARY`](#cst_period_close_summary) | Dönem kapanışı stok değerleri | 7 |
| [`CST_RESOURCE_COSTS`](#cst_resource_costs) | Kaynak maliyetleri | 4 |
| [`MTL_CST_ACTUAL_COST_DETAILS`](#mtl_cst_actual_cost_details) | Hareketin gerçek maliyet ayrıntısı | 10 |
| [`WIP_TRANSACTION_ACCOUNTS`](#wip_transaction_accounts) | Üretim hareketlerinin muhasebe kayıtları | 17 |
| [`WIP_PERIOD_BALANCES`](#wip_period_balances) | İş emrinin dönemlik maliyet bakiyeleri | 34 |

## CST_ITEM_COSTS

Stok maliyetleri

> Sorgularda görülen, açıklaması yazılmayan alanlar: `PL_MATERIAL`, `PL_MATERIAL_OVERHEAD`, `PL_OUTSIDE_PROCESSING`, `PL_OVERHEAD`, `PL_RESOURCE`, `TL_MATERIAL`

**Birincil anahtar:** `INVENTORY_ITEM_ID`, `ORGANIZATION_ID`, `COST_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `INVENTORY_ITEM_ID` | NUMBER |  | Stok kimliği |
| `ORGANIZATION_ID` | NUMBER |  | Organizasyon |
| `COST_TYPE_ID` | NUMBER |  | Maliyet türü kimliği |
| `ITEM_COST` | NUMBER |  | Stok birim maliyeti |
| `BASED_ON_ROLLUP_FLAG` | VARCHAR2 |  | Toplulaştırılmış maliyetten mi? |
| `MATERIAL_COST` | NUMBER |  | Malzeme maliyeti |
| `MATERIAL_OVERHEAD_COST` | NUMBER |  | Malzeme genel gideri |
| `OUTSIDE_PROCESSING_COST` | NUMBER |  | Fason maliyeti |
| `OVERHEAD_COST` | NUMBER |  | Genel gider maliyeti |
| `RESOURCE_COST` | NUMBER |  | Kaynak maliyeti |
| `LOT_SIZE` | NUMBER |  | Parti büyüklüğü (standart) |
| `SHRINKAGE_RATE` | NUMBER |  | Fire oranı |
| `INVENTORY_ASSET_FLAG` | VARCHAR2 |  | Stok değeri izlenir mi? |
| `DEFAULTED_FLAG` | VARCHAR2 |  | Varsayılan mı geldi? |
| `TL_MATERIAL_OVERHEAD` | NUMBER |  | Bu düzey malzeme genel gideri |
| `TL_OUTSIDE_PROCESSING` | NUMBER |  | Bu düzey fason maliyeti |
| `TL_OVERHEAD` | NUMBER |  | Bu düzey genel gideri |
| `TL_RESOURCE` | NUMBER |  | Bu düzey kaynak maliyeti |
| `UNBURDENED_COST` | NUMBER |  | Yüklenmemiş maliyet |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |
| `LAST_UPDATE_DATE` | DATE |  | Son değişiklik tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `INVENTORY_ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | INVENTORY_ITEM_ID ile eşleşir |
| `COST_TYPE_ID` | [`CST_COST_TYPES`](#cst_cost_types) | COST_TYPE_ID ile eşleşir |

## CST_ITEM_COST_DETAILS

Stok maliyetinin bileşenleri

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ORGANIZATION_ID` | NUMBER |  | Organizasyon |
| `COST_TYPE_ID` | NUMBER |  | Maliyet türü kimliği |
| `INVENTORY_ITEM_ID` | NUMBER |  | Stok kimliği |
| `ITEM_COST` | NUMBER |  | Stok birim maliyeti |
| `RESOURCE_ID` | NUMBER |  | Kaynak (kişi, makine veya işçilik) |
| `COST_ELEMENT_ID` | NUMBER |  | Maliyet unsuru (1 malzeme, 2 malzeme genel gideri, 3 kaynak, 4 fason, 5 genel gider) |
| `ROLLUP_SOURCE_TYPE` | VARCHAR2 |  | Maliyet toplama kaynağı |
| `BASIS_TYPE` | VARCHAR2 |  | Esas türü (birim, lot) |
| `LEVEL_TYPE` | VARCHAR2 |  | Düzey türü |
| `USAGE_RATE_OR_AMOUNT` | NUMBER |  | Kullanım oranı veya tutarı |
| `BASIS_FACTOR` | NUMBER |  | Esas katsayısı |
| `OPERATION_SEQ_NUM` | NUMBER |  | Operasyon sıra numarası |
| `RESOURCE_RATE` | NUMBER |  | Kaynak ücreti |
| `ACTIVITY_UNITS` | NUMBER |  | Aktivite birimi |
| `DEPARTMENT_ID` | NUMBER |  | Departman |
| `ITEM_UNITS` | NUMBER |  | Stok birimi adedi |
| `NET_YIELD_OR_SHRINKAGE_FACTOR` | NUMBER |  | Net verim veya fire katsayısı |
| `ACTIVITY_ID` | NUMBER |  | Aktivite |
| `RESOURCE_SEQ_NUM` | NUMBER |  | Kaynak sıra numarası |
| `SOURCE_ORGANIZATION_ID` | NUMBER |  | Kaynak organizasyon |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |
| `LAST_UPDATE_DATE` | DATE |  | Son değişiklik tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `COST_TYPE_ID` | [`CST_COST_TYPES`](#cst_cost_types) | COST_TYPE_ID ile eşleşir |
| `INVENTORY_ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | INVENTORY_ITEM_ID ile eşleşir |
| `RESOURCE_ID` | [`BOM_RESOURCES`](16-uretim.md#bom_resources) | RESOURCE_ID ile eşleşir |
| `COST_ELEMENT_ID` | [`CST_COST_ELEMENTS`](#cst_cost_elements) | COST_ELEMENT_ID ile eşleşir |
| `DEPARTMENT_ID` | [`BOM_DEPARTMENTS`](16-uretim.md#bom_departments) | DEPARTMENT_ID ile eşleşir |
| `SOURCE_ORGANIZATION_ID` | [`MTL_PARAMETERS`](13-stok-tanim.md#mtl_parameters) | ORGANIZATION_ID ile eşleşir |

## CST_COST_TYPES

Maliyet türleri

**Birincil anahtar:** `COST_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `COST_TYPE_ID` | NUMBER |  | Maliyet türü kimliği |
| `COST_TYPE` | VARCHAR2 |  | Maliyet türü |
| `DESCRIPTION` | VARCHAR2 |  | Açıklama |
| `FROZEN_STANDARD_FLAG` | VARCHAR2 |  | Dondurulmuş standart maliyet mi? * |
| `DEFAULT_COST_TYPE_ID` | NUMBER |  | Varsayılan maliyet türü * |
| `COSTING_METHOD_TYPE` | VARCHAR2 |  | Maliyetleme yöntemi * |
| `ORGANIZATION_ID` | NUMBER |  | Organizasyon * |
| `DISABLE_DATE` | DATE |  | Devre dışı kalma tarihi * |

## CST_COST_ELEMENTS

Maliyet unsurları (malzeme, işçilik)

**Birincil anahtar:** `COST_ELEMENT_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `COST_ELEMENT_ID` | NUMBER |  | Maliyet unsuru kimliği |
| `COST_ELEMENT` | VARCHAR2 |  | Maliyet unsuru |
| `DESCRIPTION` | VARCHAR2 |  | Açıklama * |

## CST_COST_GROUPS

Maliyet grupları

**Birincil anahtar:** `COST_GROUP_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `COST_GROUP_ID` | NUMBER |  | Maliyet grubu kimliği |
| `COST_GROUP` | VARCHAR2 |  | Maliyet grubu |
| `COST_GROUP_TYPE` | VARCHAR2 |  | Maliyet grubu türü |
| `ORGANIZATION_ID` | NUMBER |  | Organizasyon |
| `DESCRIPTION` | VARCHAR2 |  | Açıklama * |
| `DISABLE_DATE` | DATE |  | Devre dışı kalma tarihi * |

## CST_COST_UPDATES

Standart maliyet güncellemeleri

**Birincil anahtar:** `COST_UPDATE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `COST_UPDATE_ID` | NUMBER |  | Maliyet güncellemesi |
| `DESCRIPTION` | VARCHAR2 |  | Açıklama |
| `ORGANIZATION_ID` | NUMBER |  | Organizasyon |
| `COST_TYPE_ID` | NUMBER |  | Maliyet türü kimliği |
| `RANGE_OPTION` | NUMBER |  | Aralık seçeneği |
| `STATUS` | VARCHAR2 |  | Durum |
| `CATEGORY_ID` | NUMBER |  | Kategori |
| `CATEGORY_SET_ID` | NUMBER |  | Kategori kümesi |
| `INV_ADJUSTMENT_ACCOUNT` | NUMBER |  | Stok düzeltme hesabı |
| `ITEM_RANGE_HIGH` | VARCHAR2 |  | Stok aralığı üst sınırı |
| `ITEM_RANGE_LOW` | VARCHAR2 |  | Stok aralığı alt sınırı |
| `REQUEST_ID` | NUMBER |  | Eşzamanlı istek |
| `SINGLE_ITEM` | VARCHAR2 |  | Tek stok mu? |
| `SNAPSHOT_SAVED_FLAG` | VARCHAR2 |  | Dönem kapanış görüntüsü kaydedildi mi? |
| `UPDATE_ACTIVITY_FLAG` | VARCHAR2 |  | Aktivite güncellensin mi? |
| `UPDATE_DATE` | DATE |  | Güncelleme tarihi |
| `UPDATE_RESOURCE_OVHD_FLAG` | VARCHAR2 |  | Kaynak ve genel gider güncellensin mi? |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `COST_TYPE_ID` | [`CST_COST_TYPES`](#cst_cost_types) | COST_TYPE_ID ile eşleşir |
| `CATEGORY_SET_ID` | [`MTL_CATEGORY_SETS_B`](13-stok-tanim.md#mtl_category_sets_b) | CATEGORY_SET_ID ile eşleşir |

## CST_ELEMENTAL_COSTS

Unsur bazında güncel maliyet

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `COST_UPDATE_ID` | NUMBER |  | Maliyet güncellemesi * |
| `ORGANIZATION_ID` | NUMBER |  | Organizasyon * |
| `INVENTORY_ITEM_ID` | NUMBER |  | Stok kimliği * |
| `COST_ELEMENT_ID` | NUMBER |  | Maliyet unsuru kimliği * |
| `STANDARD_COST` | NUMBER |  | Standart maliyet * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `COST_UPDATE_ID` | [`CST_COST_UPDATES`](#cst_cost_updates) | COST_UPDATE_ID ile eşleşir |
| `INVENTORY_ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | INVENTORY_ITEM_ID ile eşleşir |
| `COST_ELEMENT_ID` | [`CST_COST_ELEMENTS`](#cst_cost_elements) | COST_ELEMENT_ID ile eşleşir |

## CST_QUANTITY_LAYERS

Ortalama maliyet katmanları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LAYER_ID` | NUMBER |  | Ortalama maliyet katmanı * |
| `ORGANIZATION_ID` | NUMBER |  | Organizasyon * |
| `INVENTORY_ITEM_ID` | NUMBER |  | Stok kimliği * |
| `COST_GROUP_ID` | NUMBER |  | Maliyet grubu kimliği * |
| `LAYER_QUANTITY` | NUMBER |  | Katman miktarı * |
| `ITEM_COST` | NUMBER |  | Stok birim maliyeti * |
| `MATERIAL_COST` | NUMBER |  | Malzeme maliyeti * |
| `RESOURCE_COST` | NUMBER |  | Kaynak maliyeti * |
| `OVERHEAD_COST` | NUMBER |  | Genel gider maliyeti * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `INVENTORY_ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | INVENTORY_ITEM_ID ile eşleşir |
| `COST_GROUP_ID` | [`CST_COST_GROUPS`](#cst_cost_groups) | COST_GROUP_ID ile eşleşir |

## CST_INV_LAYERS

FIFO ve LIFO maliyet katmanları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CREATE_TRANSACTION_ID` | NUMBER |  | Girişi oluşturan hareket |
| `ORGANIZATION_ID` | NUMBER |  | Organizasyon |
| `INVENTORY_ITEM_ID` | NUMBER |  | Stok kimliği |
| `LAYER_QUANTITY` | NUMBER |  | Katman miktarı |
| `INV_LAYER_ID` | NUMBER |  | Maliyet katmanı |
| `LAYER_COST` | NUMBER |  | Katman maliyeti |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `INVENTORY_ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | INVENTORY_ITEM_ID ile eşleşir |

## CST_PERIOD_CLOSE_SUMMARY

Dönem kapanışı stok değerleri

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ACCT_PERIOD_ID` | NUMBER |  | Stok muhasebe dönemi |
| `ORGANIZATION_ID` | NUMBER |  | Organizasyon |
| `ROLLBACK_QUANTITY` | NUMBER |  | Geri hesaplanan miktar |
| `INVENTORY_ITEM_ID` | NUMBER |  | Stok kimliği |
| `SUBINVENTORY_CODE` | VARCHAR2 |  | Alt depo kodu |
| `ROLLBACK_VALUE` | NUMBER |  | Geri hesaplanan değer |
| `COST_GROUP_ID` | NUMBER |  | Maliyet grubu kimliği |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `INVENTORY_ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | INVENTORY_ITEM_ID ile eşleşir |
| `COST_GROUP_ID` | [`CST_COST_GROUPS`](#cst_cost_groups) | COST_GROUP_ID ile eşleşir |

## CST_RESOURCE_COSTS

Kaynak maliyetleri

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `RESOURCE_RATE` | NUMBER |  | Kaynak ücreti |
| `COST_TYPE_ID` | NUMBER |  | Maliyet türü kimliği |
| `RESOURCE_ID` | NUMBER |  | Kaynak (kişi, makine veya işçilik) |
| `ORGANIZATION_ID` | NUMBER |  | Organizasyon |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `COST_TYPE_ID` | [`CST_COST_TYPES`](#cst_cost_types) | COST_TYPE_ID ile eşleşir |
| `RESOURCE_ID` | [`BOM_RESOURCES`](16-uretim.md#bom_resources) | RESOURCE_ID ile eşleşir |

## MTL_CST_ACTUAL_COST_DETAILS

Hareketin gerçek maliyet ayrıntısı

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ACTUAL_COST` | NUMBER |  | Gerçek maliyet |
| `COST_ELEMENT_ID` | NUMBER |  | Maliyet unsuru kimliği |
| `TRANSACTION_ID` | NUMBER |  | Hareket kimliği |
| `ORGANIZATION_ID` | NUMBER |  | Organizasyon * |
| `LAYER_ID` | NUMBER |  | Ortalama maliyet katmanı * |
| `LEVEL_TYPE` | VARCHAR2 |  | Düzey türü * |
| `TRANSACTION_ACTION_ID` | NUMBER |  | Hareket işlemi türü (1 çıkış, 2 alt depo transferi, 3 organizasyon transferi, 21 yola çıkış, 27 giriş) * |
| `NEW_COST` | NUMBER |  | Yeni maliyet * |
| `PRIOR_COST` | NUMBER |  | Önceki maliyet * |
| `VARIANCE_AMOUNT` | NUMBER |  | Fark tutarı * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `COST_ELEMENT_ID` | [`CST_COST_ELEMENTS`](#cst_cost_elements) | COST_ELEMENT_ID ile eşleşir |
| `TRANSACTION_ID` | [`MTL_MATERIAL_TRANSACTIONS`](14-stok-hareket.md#mtl_material_transactions) | TRANSACTION_ID ile eşleşir |

## WIP_TRANSACTION_ACCOUNTS

Üretim hareketlerinin muhasebe kayıtları

> Sorgularda görülen, açıklaması yazılmayan alanlar: `BASIS_RESOURCE_ID`, `OVERHEAD_BASIS_FACTOR`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ORGANIZATION_ID` | NUMBER |  | Organizasyon |
| `WIP_ENTITY_ID` | NUMBER |  | İş emri |
| `WIP_SUB_LEDGER_ID` | NUMBER |  | Üretim muhasebe satırı |
| `TRANSACTION_ID` | NUMBER |  | Hareket kimliği |
| `ACCOUNTING_LINE_TYPE` | VARCHAR2 |  | Muhasebe satır türü |
| `BASE_TRANSACTION_VALUE` | NUMBER |  | Hareketin değeri (şirket para birimi) |
| `REFERENCE_ACCOUNT` | NUMBER |  | Karşı hesap |
| `TRANSACTION_DATE` | DATE |  | Hareket tarihi |
| `RATE_OR_AMOUNT` | VARCHAR2 |  | Yüzde mi tutar mı? |
| `RESOURCE_ID` | NUMBER |  | Kaynak (kişi, makine veya işçilik) |
| `BASIS_TYPE` | VARCHAR2 |  | Esas türü (birim, lot) |
| `CURRENCY_CODE` | VARCHAR2 |  | Para birimi |
| `CURRENCY_CONVERSION_RATE` | NUMBER |  | Döviz kuru değeri |
| `PRIMARY_QUANTITY` | NUMBER |  | Miktar (ana birim) |
| `CURRENCY_CONVERSION_DATE` | DATE |  | Döviz kuru tarihi |
| `ACTIVITY_ID` | NUMBER |  | Aktivite |
| `COST_ELEMENT_ID` | NUMBER |  | Maliyet unsuru kimliği |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `WIP_ENTITY_ID` | [`WIP_ENTITIES`](16-uretim.md#wip_entities) | WIP_ENTITY_ID ile eşleşir |
| `TRANSACTION_ID` | [`WIP_TRANSACTIONS`](16-uretim.md#wip_transactions) | TRANSACTION_ID ile eşleşir |
| `REFERENCE_ACCOUNT` | [`GL_CODE_COMBINATIONS`](01-genel-muhasebe.md#gl_code_combinations) | CODE_COMBINATION_ID ile eşleşir |
| `CURRENCY_CODE` | [`FND_CURRENCIES`](21-kurulus.md#fnd_currencies) | CURRENCY_CODE ile eşleşir |
| `COST_ELEMENT_ID` | [`CST_COST_ELEMENTS`](#cst_cost_elements) | COST_ELEMENT_ID ile eşleşir |

## WIP_PERIOD_BALANCES

İş emrinin dönemlik maliyet bakiyeleri

> Sorgularda görülen, açıklaması yazılmayan alanlar: `WIP_COSTS_IN`, `WIP_COSTS_IN_UNROUNDED`, `WIP_VALUE`, `WIP_VALUE_UNROUNDED`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PL_MATERIAL_IN` | NUMBER |  | Önceki düzey malzeme girişi |
| `PL_MATERIAL_OUT` | NUMBER |  | Önceki düzey malzeme çıkışı |
| `PL_MATERIAL_OVERHEAD_IN` | NUMBER |  | Önceki düzey malzeme genel gider girişi |
| `PL_MATERIAL_OVERHEAD_OUT` | NUMBER |  | Önceki düzey malzeme genel gider çıkışı |
| `PL_MATERIAL_OVERHEAD_VAR` | NUMBER |  | Önceki düzey malzeme genel gider farkı |
| `PL_MATERIAL_VAR` | NUMBER |  | Önceki düzey malzeme farkı |
| `PL_OUTSIDE_PROCESSING_IN` | NUMBER |  | Önceki düzey fason girişi |
| `PL_OUTSIDE_PROCESSING_OUT` | NUMBER |  | Önceki düzey fason çıkışı |
| `PL_OUTSIDE_PROCESSING_VAR` | NUMBER |  | Önceki düzey fason farkı |
| `PL_OVERHEAD_IN` | NUMBER |  | Önceki düzey genel gider girişi |
| `PL_OVERHEAD_OUT` | NUMBER |  | Önceki düzey genel gider çıkışı |
| `PL_OVERHEAD_VAR` | NUMBER |  | Önceki düzey genel gider farkı |
| `PL_RESOURCE_IN` | NUMBER |  | Önceki düzey kaynak girişi |
| `PL_RESOURCE_OUT` | NUMBER |  | Önceki düzey kaynak çıkışı |
| `PL_RESOURCE_VAR` | NUMBER |  | Önceki düzey kaynak farkı |
| `TL_MATERIAL_OUT` | NUMBER |  | Bu düzey malzeme çıkışı |
| `TL_MATERIAL_OVERHEAD_OUT` | NUMBER |  | Bu düzey malzeme genel gider çıkışı |
| `TL_MATERIAL_OVERHEAD_VAR` | NUMBER |  | Bu düzey malzeme genel gider farkı |
| `TL_MATERIAL_VAR` | NUMBER |  | Bu düzey malzeme farkı |
| `TL_OUTSIDE_PROCESSING_IN` | NUMBER |  | Bu düzey fason girişi |
| `TL_OUTSIDE_PROCESSING_OUT` | NUMBER |  | Bu düzey fason çıkışı |
| `TL_OUTSIDE_PROCESSING_VAR` | NUMBER |  | Bu düzey fason farkı |
| `TL_OVERHEAD_IN` | NUMBER |  | Bu düzey genel gider girişi |
| `TL_OVERHEAD_OUT` | NUMBER |  | Bu düzey genel gider çıkışı |
| `TL_OVERHEAD_VAR` | NUMBER |  | Bu düzey genel gider farkı |
| `TL_RESOURCE_IN` | NUMBER |  | Bu düzey kaynak girişi |
| `TL_RESOURCE_OUT` | NUMBER |  | Bu düzey kaynak çıkışı |
| `TL_RESOURCE_VAR` | NUMBER |  | Bu düzey kaynak farkı |
| `TL_SCRAP_IN` | NUMBER |  | Bu düzey hurda girişi |
| `TL_SCRAP_OUT` | NUMBER |  | Bu düzey hurda çıkışı |
| `TL_SCRAP_VAR` | NUMBER |  | Bu düzey hurda farkı |
| `WIP_ENTITY_ID` | NUMBER |  | İş emri |
| `ACCT_PERIOD_ID` | NUMBER |  | Stok muhasebe dönemi |
| `ORGANIZATION_ID` | NUMBER |  | Organizasyon |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `WIP_ENTITY_ID` | [`WIP_ENTITIES`](16-uretim.md#wip_entities) | WIP_ENTITY_ID ile eşleşir |
