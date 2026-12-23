# Stok Kartı ve Tanımlar (INV) Modülü

[← Ana sayfa](../README.md) · 27 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`MTL_SYSTEM_ITEMS_B`](#mtl_system_items_b) | Stok kartları (depo organizasyonu bazında) | 18 |
| [`MTL_SYSTEM_ITEMS_TL`](#mtl_system_items_tl) | Stok adları (dile göre) | 5 |
| [`MTL_PARAMETERS`](#mtl_parameters) | Depo organizasyonları ve ayarları | 23 |
| [`MTL_SECONDARY_INVENTORIES`](#mtl_secondary_inventories) | Alt depolar (subinventory) | 20 |
| [`MTL_ITEM_LOCATIONS`](#mtl_item_locations) | Stok konumları (raf) | 9 |
| [`MTL_ITEM_CATEGORIES`](#mtl_item_categories) | Stokun kategorileri | 4 |
| [`MTL_CATEGORIES_B`](#mtl_categories_b) | Kategoriler | 8 |
| [`MTL_CATEGORIES_TL`](#mtl_categories_tl) | Kategori adları | 3 |
| [`MTL_CATEGORY_SETS_B`](#mtl_category_sets_b) | Kategori kümeleri | 6 |
| [`MTL_CATEGORY_SETS_TL`](#mtl_category_sets_tl) | Kategori kümesi adları | 4 |
| [`MTL_DEFAULT_CATEGORY_SETS`](#mtl_default_category_sets) | Uygulamaların varsayılan kategori kümeleri | 2 |
| [`MTL_ITEM_STATUS_TL`](#mtl_item_status_tl) | Stok durum kodları | 4 |
| [`MTL_ITEM_REVISIONS_B`](#mtl_item_revisions_b) | Stok revizyonları | 8 |
| [`MTL_CROSS_REFERENCES_B`](#mtl_cross_references_b) | Stok çapraz kodları | 7 |
| [`MTL_CUSTOMER_ITEMS`](#mtl_customer_items) | Müşteri stok kodları | 8 |
| [`MTL_CUSTOMER_ITEM_XREFS`](#mtl_customer_item_xrefs) | Müşteri stok kodunun kendi stokumuzla eşleşmesi | 5 |
| [`MTL_MFG_PART_NUMBERS`](#mtl_mfg_part_numbers) | Üretici parça numaraları | 6 |
| [`MTL_MANUFACTURERS`](#mtl_manufacturers) | Üreticiler | 3 |
| [`MTL_UNITS_OF_MEASURE_TL`](#mtl_units_of_measure_tl) | Ölçü birimleri | 8 |
| [`MTL_UOM_CONVERSIONS`](#mtl_uom_conversions) | Birim çevrimleri | 6 |
| [`MTL_UOM_CLASSES_TL`](#mtl_uom_classes_tl) | Birim sınıfları | 5 |
| [`MTL_PLANNERS`](#mtl_planners) | Planlamacılar | 6 |
| [`MTL_ITEM_SUB_INVENTORIES`](#mtl_item_sub_inventories) | Stokun alt depo ayarları (en az, en çok) | 10 |
| [`MTL_SYSTEM_ITEMS_INTERFACE`](#mtl_system_items_interface) | Stok kartı aktarım tablosu | 9 |
| [`MTL_INTERFACE_ERRORS`](#mtl_interface_errors) | Stok aktarım hataları | 7 |
| [`ORG_ORGANIZATION_DEFINITIONS`](#org_organization_definitions) | Depo organizasyonu özet görünümü | 7 |
| [`ORG_ACCT_PERIODS`](#org_acct_periods) | Stok muhasebe dönemleri | 14 |

## MTL_SYSTEM_ITEMS_B

Stok kartları (depo organizasyonu bazında)

> Aynı stok her depo organizasyonunda ayrı satırdır: `INVENTORY_ITEM_ID` ile `ORGANIZATION_ID` birlikte bağlanır.

> Sorgularda görülen, açıklaması yazılmayan alanlar: `COST_OF_SALES_ACCOUNT`, `LOCATION_CONTROL_CODE`, `PURCHASING_ENABLED_FLAG`, `SALES_ACCOUNT`, `UNIT_OF_ISSUE`

**Birincil anahtar:** `INVENTORY_ITEM_ID`, `ORGANIZATION_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `INVENTORY_ITEM_ID` | NUMBER |  | Stok kimliği |
| `ORGANIZATION_ID` | NUMBER |  | Organizasyon |
| `DESCRIPTION` | VARCHAR2 |  | Açıklama |
| `ITEM_TYPE` | VARCHAR2 |  | Stok veya iş akışı türü |
| `INVENTORY_ITEM_STATUS_CODE` | VARCHAR2 |  | Stok durumu |
| `PRIMARY_UNIT_OF_MEASURE` | VARCHAR2 |  | Ana birim adı |
| `PRIMARY_UOM_CODE` | VARCHAR2 |  | Ana birim kodu |
| `LIST_PRICE_PER_UNIT` | NUMBER |  | Liste fiyatı |
| `ENABLED_FLAG` | VARCHAR2 |  | Etkin işareti |
| `INVENTORY_ASSET_FLAG` | VARCHAR2 |  | Stok değeri izlenir mi? |
| `PLANNER_CODE` | VARCHAR2 |  | Planlamacı kodu |
| `SOURCE_ORGANIZATION_ID` | NUMBER |  | Kaynak organizasyon |
| `EXPENSE_ACCOUNT` | NUMBER |  | Gider hesabı * |
| `SEGMENT1` | VARCHAR2 |  | Stok kodu (kurulumda tek segmentse) |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |
| `LAST_UPDATED_BY` | NUMBER |  | Son değiştiren kullanıcı |
| `LAST_UPDATE_DATE` | DATE |  | Son değişiklik tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `SOURCE_ORGANIZATION_ID` | [`MTL_PARAMETERS`](#mtl_parameters) | ORGANIZATION_ID ile eşleşir |
| `EXPENSE_ACCOUNT` | [`GL_CODE_COMBINATIONS`](01-genel-muhasebe.md#gl_code_combinations) | CODE_COMBINATION_ID ile eşleşir |

## MTL_SYSTEM_ITEMS_TL

Stok adları (dile göre)

> Her dil için ayrı satır vardır: `LANGUAGE = USERENV('LANG')` süzgeci yazın.

> Aynı stok her depo organizasyonunda ayrı satırdır: `INVENTORY_ITEM_ID` ile `ORGANIZATION_ID` birlikte bağlanır.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DESCRIPTION` | VARCHAR2 |  | Açıklama |
| `LANGUAGE` | VARCHAR2 |  | Dil |
| `INVENTORY_ITEM_ID` | NUMBER |  | Stok kimliği |
| `ORGANIZATION_ID` | NUMBER |  | Organizasyon |
| `LONG_DESCRIPTION` | VARCHAR2 |  | Uzun açıklama |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `INVENTORY_ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](#mtl_system_items_b) | INVENTORY_ITEM_ID ile eşleşir |

## MTL_PARAMETERS

Depo organizasyonları ve ayarları

> Sorgularda görülen, açıklaması yazılmayan alanlar: `DEFAULT_MATERIAL_COST_ID`, `STOCK_LOCATOR_CONTROL_CODE`

**Birincil anahtar:** `ORGANIZATION_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ORGANIZATION_ID` | NUMBER |  | Depo organizasyonu kimliği |
| `ORGANIZATION_CODE` | VARCHAR2 |  | Organizasyon kodu |
| `MASTER_ORGANIZATION_ID` | NUMBER |  | Ana (master) organizasyon |
| `PRIMARY_COST_METHOD` | NUMBER |  | Birincil maliyet yöntemi (1 standart, 2 ortalama, 5 FIFO, 6 LIFO) |
| `PROCESS_ENABLED_FLAG` | VARCHAR2 |  | Proses üretim açık mı? |
| `COST_ORGANIZATION_ID` | NUMBER |  | Maliyet organizasyonu |
| `DEFAULT_COST_GROUP_ID` | NUMBER |  | Varsayılan maliyet grubu |
| `COST_GROUP_ACCOUNTING` | NUMBER |  | Maliyet grubu muhasebesi |
| `MATERIAL_ACCOUNT` | NUMBER |  | Malzeme hesabı |
| `AVG_RATES_COST_TYPE_ID` | NUMBER |  | Ortalama ücret maliyet türü |
| `CALENDAR_CODE` | VARCHAR2 |  | Takvim kodu |
| `EAM_ENABLED_FLAG` | VARCHAR2 |  | Bakım modülü (eAM) açık mı? |
| `MAINT_ORGANIZATION_ID` | NUMBER |  | Bakım organizasyonu |
| `WMS_ENABLED_FLAG` | VARCHAR2 |  | Gelişmiş depo (WMS) açık mı? |
| `LCM_ENABLED_FLAG` | VARCHAR2 |  | Ek alış maliyeti açık mı? |
| `MATERIAL_OVERHEAD_ACCOUNT` | NUMBER |  | Malzeme genel gider hesabı |
| `OUTSIDE_PROCESSING_ACCOUNT` | NUMBER |  | Fason hesabı |
| `OVERHEAD_ACCOUNT` | NUMBER |  | Genel gider hesabı |
| `RESOURCE_ACCOUNT` | NUMBER |  | Kaynak hesabı |
| `EXPENSE_ACCOUNT` | NUMBER |  | Gider hesabı |
| `INTRANSIT_INV_ACCOUNT` | NUMBER |  | Yoldaki mal hesabı |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |
| `LAST_UPDATE_DATE` | DATE |  | Son değişiklik tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ORGANIZATION_ID` | [`HR_ALL_ORGANIZATION_UNITS`](21-kurulus.md#hr_all_organization_units) | ORGANIZATION_ID ile eşleşir |
| `MATERIAL_ACCOUNT` | [`GL_CODE_COMBINATIONS`](01-genel-muhasebe.md#gl_code_combinations) | CODE_COMBINATION_ID ile eşleşir |
| `EXPENSE_ACCOUNT` | [`GL_CODE_COMBINATIONS`](01-genel-muhasebe.md#gl_code_combinations) | CODE_COMBINATION_ID ile eşleşir |

## MTL_SECONDARY_INVENTORIES

Alt depolar (subinventory)

> Sorgularda görülen, açıklaması yazılmayan alanlar: `DEPRECIABLE_FLAG`, `INVENTORY_ATP_CODE`

**Birincil anahtar:** `SECONDARY_INVENTORY_NAME`, `ORGANIZATION_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SECONDARY_INVENTORY_NAME` | VARCHAR2 |  | Alt depo adı |
| `ORGANIZATION_ID` | NUMBER |  | Organizasyon |
| `DESCRIPTION` | VARCHAR2 |  | Açıklama |
| `ASSET_INVENTORY` | NUMBER |  | Değeri izlenen alt depo mu? |
| `MATERIAL_ACCOUNT` | NUMBER |  | Malzeme hesabı |
| `DEFAULT_COST_GROUP_ID` | NUMBER |  | Varsayılan maliyet grubu |
| `AVAILABILITY_TYPE` | VARCHAR2 |  | Kullanılabilirlik türü |
| `DISABLE_DATE` | DATE |  | Devre dışı kalma tarihi |
| `MATERIAL_OVERHEAD_ACCOUNT` | NUMBER |  | Malzeme genel gider hesabı |
| `OUTSIDE_PROCESSING_ACCOUNT` | NUMBER |  | Fason hesabı |
| `OVERHEAD_ACCOUNT` | NUMBER |  | Genel gider hesabı |
| `QUANTITY_TRACKED` | NUMBER |  | Miktarı izlenir mi? |
| `RESOURCE_ACCOUNT` | NUMBER |  | Kaynak hesabı |
| `EXPENSE_ACCOUNT` | NUMBER |  | Gider hesabı |
| `LOCATOR_TYPE` | VARCHAR2 |  | Konum denetimi türü |
| `RESERVABLE_TYPE` | VARCHAR2 |  | Rezerve edilebilir mi? |
| `STATUS_ID` | NUMBER |  | Durum kimliği |
| `SUBINVENTORY_TYPE` | VARCHAR2 |  | Alt depo türü |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `MATERIAL_ACCOUNT` | [`GL_CODE_COMBINATIONS`](01-genel-muhasebe.md#gl_code_combinations) | CODE_COMBINATION_ID ile eşleşir |
| `EXPENSE_ACCOUNT` | [`GL_CODE_COMBINATIONS`](01-genel-muhasebe.md#gl_code_combinations) | CODE_COMBINATION_ID ile eşleşir |

## MTL_ITEM_LOCATIONS

Stok konumları (raf)

**Birincil anahtar:** `INVENTORY_LOCATION_ID`, `ORGANIZATION_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `INVENTORY_LOCATION_ID` | NUMBER |  | Stok konumu |
| `ORGANIZATION_ID` | NUMBER |  | Organizasyon |
| `SUBINVENTORY_CODE` | VARCHAR2 |  | Alt depo kodu |
| `DESCRIPTION` | VARCHAR2 |  | Açıklama |
| `PROJECT_ID` | NUMBER |  | Proje |
| `STATUS_ID` | NUMBER |  | Durum kimliği |
| `SEGMENT1` | VARCHAR2 |  | Birinci segment |
| `SEGMENT2` | VARCHAR2 |  | İkinci segment * |
| `SEGMENT3` | VARCHAR2 |  | Üçüncü segment * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PROJECT_ID` | [`PA_PROJECTS_ALL`](19-proje.md#pa_projects_all) | PROJECT_ID ile eşleşir |

## MTL_ITEM_CATEGORIES

Stokun kategorileri

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CATEGORY_ID` | NUMBER |  | Kategori |
| `INVENTORY_ITEM_ID` | NUMBER |  | Stok kimliği |
| `ORGANIZATION_ID` | NUMBER |  | Organizasyon |
| `CATEGORY_SET_ID` | NUMBER |  | Kategori kümesi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CATEGORY_ID` | [`MTL_CATEGORIES_B`](#mtl_categories_b) | CATEGORY_ID ile eşleşir |
| `INVENTORY_ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](#mtl_system_items_b) | INVENTORY_ITEM_ID ile eşleşir |
| `CATEGORY_SET_ID` | [`MTL_CATEGORY_SETS_B`](#mtl_category_sets_b) | CATEGORY_SET_ID ile eşleşir |

## MTL_CATEGORIES_B

Kategoriler

**Birincil anahtar:** `CATEGORY_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CATEGORY_ID` | NUMBER |  | Kategori |
| `STRUCTURE_ID` | NUMBER |  | Yapı |
| `DISABLE_DATE` | DATE |  | Devre dışı kalma tarihi * |
| `ENABLED_FLAG` | VARCHAR2 |  | Etkin işareti * |
| `SEGMENT1` | VARCHAR2 |  | Birinci segment |
| `SEGMENT2` | VARCHAR2 |  | İkinci segment |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |

## MTL_CATEGORIES_TL

Kategori adları

> Her dil için ayrı satır vardır: `LANGUAGE = USERENV('LANG')` süzgeci yazın.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CATEGORY_ID` | NUMBER |  | Kategori |
| `DESCRIPTION` | VARCHAR2 |  | Açıklama |
| `LANGUAGE` | VARCHAR2 |  | Dil |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CATEGORY_ID` | [`MTL_CATEGORIES_B`](#mtl_categories_b) | CATEGORY_ID ile eşleşir |

## MTL_CATEGORY_SETS_B

Kategori kümeleri

**Birincil anahtar:** `CATEGORY_SET_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CATEGORY_SET_ID` | NUMBER |  | Kategori kümesi |
| `STRUCTURE_ID` | NUMBER |  | Yapı |
| `DEFAULT_CATEGORY_ID` | NUMBER |  | Varsayılan kategori * |
| `VALIDATE_FLAG` | VARCHAR2 |  | Kategori listesi zorunlu mu? * |
| `CONTROL_LEVEL` | NUMBER |  | Denetim düzeyi (1 ana, 2 organizasyon) * |
| `MULT_ITEM_CAT_ASSIGN_FLAG` | VARCHAR2 |  | Stok birden çok kategoriye girebilir mi? * |

## MTL_CATEGORY_SETS_TL

Kategori kümesi adları

> Her dil için ayrı satır vardır: `LANGUAGE = USERENV('LANG')` süzgeci yazın.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CATEGORY_SET_ID` | NUMBER |  | Kategori kümesi |
| `CATEGORY_SET_NAME` | VARCHAR2 |  | Kategori kümesi adı |
| `DESCRIPTION` | VARCHAR2 |  | Açıklama * |
| `LANGUAGE` | VARCHAR2 |  | Dil * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CATEGORY_SET_ID` | [`MTL_CATEGORY_SETS_B`](#mtl_category_sets_b) | CATEGORY_SET_ID ile eşleşir |

## MTL_DEFAULT_CATEGORY_SETS

Uygulamaların varsayılan kategori kümeleri

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CATEGORY_SET_ID` | NUMBER |  | Kategori kümesi |
| `FUNCTIONAL_AREA_ID` | NUMBER |  | İşlev alanı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CATEGORY_SET_ID` | [`MTL_CATEGORY_SETS_B`](#mtl_category_sets_b) | CATEGORY_SET_ID ile eşleşir |

## MTL_ITEM_STATUS_TL

Stok durum kodları

> Her dil için ayrı satır vardır: `LANGUAGE = USERENV('LANG')` süzgeci yazın.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `INVENTORY_ITEM_STATUS_CODE` | VARCHAR2 |  | Stok durumu * |
| `INVENTORY_ITEM_STATUS_CODE_TL` | VARCHAR2 |  | Stok durumunun adı * |
| `DESCRIPTION` | VARCHAR2 |  | Açıklama * |
| `LANGUAGE` | VARCHAR2 |  | Dil * |

## MTL_ITEM_REVISIONS_B

Stok revizyonları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `REVISION` | VARCHAR2 |  | Revizyon |
| `EFFECTIVITY_DATE` | DATE |  | Geçerliliğin başladığı tarih |
| `INVENTORY_ITEM_ID` | NUMBER |  | Stok kimliği |
| `ORGANIZATION_ID` | NUMBER |  | Organizasyon |
| `REVISION_ID` | NUMBER |  | Revizyon kaydı * |
| `REVISION_LABEL` | VARCHAR2 |  | Revizyon etiketi * |
| `IMPLEMENTATION_DATE` | DATE |  | Uygulanma tarihi * |
| `CHANGE_NOTICE` | VARCHAR2 |  | Mühendislik değişiklik numarası * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `INVENTORY_ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](#mtl_system_items_b) | INVENTORY_ITEM_ID ile eşleşir |

## MTL_CROSS_REFERENCES_B

Stok çapraz kodları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CROSS_REFERENCE_ID` | NUMBER |  | Çapraz kod kaydı * |
| `INVENTORY_ITEM_ID` | NUMBER |  | Stok kimliği * |
| `ORGANIZATION_ID` | NUMBER |  | Organizasyon * |
| `CROSS_REFERENCE_TYPE` | VARCHAR2 |  | Çapraz kod türü * |
| `CROSS_REFERENCE` | VARCHAR2 |  | Çapraz kod (barkod gibi) * |
| `ORG_INDEPENDENT_FLAG` | VARCHAR2 |  | Bütün organizasyonlarda geçerli mi? * |
| `UOM_CODE` | VARCHAR2 |  | Birim kodu * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `INVENTORY_ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](#mtl_system_items_b) | INVENTORY_ITEM_ID ile eşleşir |

## MTL_CUSTOMER_ITEMS

Müşteri stok kodları

> Sorgularda görülen, açıklaması yazılmayan alanlar: `COMMODITY_CODE_ID`, `CONTAINER_ITEM_ORG_ID`, `DEMAND_TOLERANCE_NEGATIVE`, `DEMAND_TOLERANCE_POSITIVE`, `DEP_PLAN_PRIOR_BLD_FLAG`, `DEP_PLAN_REQUIRED_FLAG`, `DETAIL_CONTAINER_ITEM_ID`, `MASTER_CONTAINER_ITEM_ID`, `MIN_FILL_PERCENTAGE`, `MODEL_CUSTOMER_ITEM_ID`

**Birincil anahtar:** `CUSTOMER_ITEM_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CUSTOMER_ITEM_ID` | NUMBER |  | Müşteri stok kaydı |
| `CUSTOMER_ITEM_NUMBER` | VARCHAR2 |  | Müşteri stok kodu |
| `ADDRESS_ID` | NUMBER |  | Adres kimliği |
| `CUSTOMER_CATEGORY_CODE` | VARCHAR2 |  | Müşteri kategorisi |
| `CUSTOMER_ID` | NUMBER |  | Müşteri kimliği |
| `CUSTOMER_ITEM_DESC` | VARCHAR2 |  | Müşterinin stok açıklaması |
| `INACTIVE_FLAG` | VARCHAR2 |  | Pasif mi? |
| `ITEM_DEFINITION_LEVEL` | VARCHAR2 |  | Tanım düzeyi (müşteri, adres) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CUSTOMER_ID` | [`HZ_CUST_ACCOUNTS`](06-musteri.md#hz_cust_accounts) | CUST_ACCOUNT_ID ile eşleşir |

## MTL_CUSTOMER_ITEM_XREFS

Müşteri stok kodunun kendi stokumuzla eşleşmesi

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `INACTIVE_FLAG` | VARCHAR2 |  | Pasif mi? |
| `INVENTORY_ITEM_ID` | NUMBER |  | Stok kimliği |
| `MASTER_ORGANIZATION_ID` | NUMBER |  | Ana (master) organizasyon |
| `PREFERENCE_NUMBER` | NUMBER |  | Tercih sırası |
| `CUSTOMER_ITEM_ID` | NUMBER |  | Müşteri stok kaydı * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `INVENTORY_ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](#mtl_system_items_b) | INVENTORY_ITEM_ID ile eşleşir |
| `CUSTOMER_ITEM_ID` | [`MTL_CUSTOMER_ITEMS`](#mtl_customer_items) | CUSTOMER_ITEM_ID ile eşleşir |

## MTL_MFG_PART_NUMBERS

Üretici parça numaraları

> Sorgularda görülen, açıklaması yazılmayan alanlar: `ROW_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ATTRIBUTE_CATEGORY` | VARCHAR2 |  | Açıklayıcı alan bağlamı |
| `MANUFACTURER_ID` | NUMBER |  | Üretici |
| `MFG_PART_NUM` | VARCHAR2 |  | Üretici parça numarası |
| `ORGANIZATION_ID` | NUMBER |  | Organizasyon |
| `INVENTORY_ITEM_ID` | NUMBER |  | Stok kimliği * |
| `DESCRIPTION` | VARCHAR2 |  | Açıklama * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `MANUFACTURER_ID` | [`MTL_MANUFACTURERS`](#mtl_manufacturers) | MANUFACTURER_ID ile eşleşir |
| `INVENTORY_ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](#mtl_system_items_b) | INVENTORY_ITEM_ID ile eşleşir |

## MTL_MANUFACTURERS

Üreticiler

**Birincil anahtar:** `MANUFACTURER_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `MANUFACTURER_ID` | NUMBER |  | Üretici |
| `MANUFACTURER_NAME` | VARCHAR2 |  | Üretici adı |
| `DESCRIPTION` | VARCHAR2 |  | Açıklama * |

## MTL_UNITS_OF_MEASURE_TL

Ölçü birimleri

> Her dil için ayrı satır vardır: `LANGUAGE = USERENV('LANG')` süzgeci yazın.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `UNIT_OF_MEASURE_TL` | VARCHAR2 |  | Ölçü birimi adı |
| `UOM_CODE` | VARCHAR2 |  | Birim kodu |
| `UNIT_OF_MEASURE` | VARCHAR2 |  | Ölçü birimi |
| `LANGUAGE` | VARCHAR2 |  | Dil |
| `BASE_UOM_FLAG` | VARCHAR2 |  | Sınıfın ana birimi mi? * |
| `DESCRIPTION` | VARCHAR2 |  | Açıklama * |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |

## MTL_UOM_CONVERSIONS

Birim çevrimleri

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `UOM_CLASS` | VARCHAR2 |  | Birim sınıfı |
| `UNIT_OF_MEASURE` | VARCHAR2 |  | Ölçü birimi |
| `UOM_CODE` | VARCHAR2 |  | Birim kodu |
| `CONVERSION_RATE` | NUMBER |  | Döviz kuru |
| `INVENTORY_ITEM_ID` | NUMBER |  | Stok kimliği * |
| `DISABLE_DATE` | DATE |  | Devre dışı kalma tarihi * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `INVENTORY_ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](#mtl_system_items_b) | INVENTORY_ITEM_ID ile eşleşir |

## MTL_UOM_CLASSES_TL

Birim sınıfları

> Her dil için ayrı satır vardır: `LANGUAGE = USERENV('LANG')` süzgeci yazın.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `UOM_CLASS` | VARCHAR2 |  | Birim sınıfı * |
| `UOM_CLASS_TL` | VARCHAR2 |  | Birim sınıfının adı * |
| `DESCRIPTION` | VARCHAR2 |  | Açıklama * |
| `DISABLE_DATE` | DATE |  | Devre dışı kalma tarihi * |
| `LANGUAGE` | VARCHAR2 |  | Dil * |

## MTL_PLANNERS

Planlamacılar

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DESCRIPTION` | VARCHAR2 |  | Açıklama |
| `ORGANIZATION_ID` | NUMBER |  | Organizasyon |
| `PLANNER_CODE` | VARCHAR2 |  | Planlamacı kodu |
| `ELECTRONIC_MAIL_ADDRESS` | VARCHAR2 |  | Planlamacının e-postası * |
| `DISABLE_DATE` | DATE |  | Devre dışı kalma tarihi * |
| `EMPLOYEE_ID` | NUMBER |  | Çalışan * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `EMPLOYEE_ID` | [`PER_ALL_PEOPLE_F`](20-insan-kaynaklari.md#per_all_people_f) | PERSON_ID ile eşleşir |

## MTL_ITEM_SUB_INVENTORIES

Stokun alt depo ayarları (en az, en çok)

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `INVENTORY_ITEM_ID` | NUMBER |  | Stok kimliği * |
| `ORGANIZATION_ID` | NUMBER |  | Organizasyon * |
| `SECONDARY_INVENTORY` | VARCHAR2 |  | Alt depo (ayar) * |
| `MIN_MINMAX_QUANTITY` | NUMBER |  | En az stok miktarı * |
| `MAX_MINMAX_QUANTITY` | NUMBER |  | En çok stok miktarı * |
| `MINIMUM_ORDER_QUANTITY` | NUMBER |  | En az sipariş miktarı * |
| `MAXIMUM_ORDER_QUANTITY` | NUMBER |  | En çok sipariş miktarı * |
| `PRIMARY_SUBINVENTORY_FLAG` | VARCHAR2 |  | Ana alt depo mu? * |
| `SOURCE_TYPE` | VARCHAR2 |  | Kaynak türü (belge) * |
| `SOURCE_ORGANIZATION_ID` | NUMBER |  | Kaynak organizasyon * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `INVENTORY_ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](#mtl_system_items_b) | INVENTORY_ITEM_ID ile eşleşir |
| `SOURCE_ORGANIZATION_ID` | [`MTL_PARAMETERS`](#mtl_parameters) | ORGANIZATION_ID ile eşleşir |

## MTL_SYSTEM_ITEMS_INTERFACE

Stok kartı aktarım tablosu

> Aynı stok her depo organizasyonunda ayrı satırdır: `INVENTORY_ITEM_ID` ile `ORGANIZATION_ID` birlikte bağlanır.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DESCRIPTION` | VARCHAR2 |  | Açıklama * |
| `ENABLED_FLAG` | VARCHAR2 |  | Etkin işareti * |
| `INVENTORY_ITEM_ID` | NUMBER |  | Stok kimliği * |
| `INVENTORY_ITEM_STATUS_CODE` | VARCHAR2 |  | Stok durumu * |
| `ORGANIZATION_ID` | NUMBER |  | Organizasyon * |
| `PRIMARY_UNIT_OF_MEASURE` | VARCHAR2 |  | Ana birim adı * |
| `PRIMARY_UOM_CODE` | VARCHAR2 |  | Ana birim kodu * |
| `TRANSACTION_ID` | NUMBER |  | Hareket kimliği * |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `INVENTORY_ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](#mtl_system_items_b) | INVENTORY_ITEM_ID ile eşleşir |

## MTL_INTERFACE_ERRORS

Stok aktarım hataları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ERROR_MESSAGE` | VARCHAR2 |  | Hata mesajı * |
| `MESSAGE_NAME` | VARCHAR2 |  | Mesaj adı * |
| `TRANSACTION_ID` | NUMBER |  | Hareket kimliği * |
| `TABLE_NAME` | VARCHAR2 |  | Tablo adı * |
| `COLUMN_NAME` | VARCHAR2 |  | Sütun adı * |
| `ORGANIZATION_ID` | NUMBER |  | Organizasyon * |
| `REQUEST_ID` | NUMBER |  | Eşzamanlı istek * |

## ORG_ORGANIZATION_DEFINITIONS

Depo organizasyonu özet görünümü

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ORGANIZATION_ID` | NUMBER |  | Organizasyon |
| `ORGANIZATION_CODE` | VARCHAR2 |  | Organizasyon kodu |
| `ORGANIZATION_NAME` | VARCHAR2 |  | Kuruluş adı |
| `SET_OF_BOOKS_ID` | NUMBER |  | Defter kimliği (11i, SOB) |
| `OPERATING_UNIT` | VARCHAR2 |  | Faaliyet birimi adı |
| `DISABLE_DATE` | DATE |  | Devre dışı kalma tarihi |
| `CHART_OF_ACCOUNTS_ID` | NUMBER |  | Hesap planı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `SET_OF_BOOKS_ID` | [`GL_LEDGERS`](01-genel-muhasebe.md#gl_ledgers) | LEDGER_ID ile eşleşir |

## ORG_ACCT_PERIODS

Stok muhasebe dönemleri

**Birincil anahtar:** `ACCT_PERIOD_ID`, `ORGANIZATION_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ACCT_PERIOD_ID` | NUMBER |  | Stok muhasebe dönemi |
| `ORGANIZATION_ID` | NUMBER |  | Organizasyon |
| `PERIOD_NAME` | VARCHAR2 |  | Dönem adı |
| `SCHEDULE_CLOSE_DATE` | DATE |  | Planlanan kapanış tarihi (dönem sonu) |
| `PERIOD_START_DATE` | DATE |  | Dönemin ilk günü |
| `OPEN_FLAG` | VARCHAR2 |  | Açık mı? |
| `SUMMARIZED_FLAG` | VARCHAR2 |  | Özetlendi mi? |
| `PERIOD_CLOSE_DATE` | DATE |  | Dönemin kapanış tarihi |
| `PERIOD_NUM` | NUMBER |  | Dönem numarası |
| `PERIOD_YEAR` | NUMBER |  | Dönem yılı |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |
| `LAST_UPDATED_BY` | NUMBER |  | Son değiştiren kullanıcı |
| `LAST_UPDATE_DATE` | DATE |  | Son değişiklik tarihi |
