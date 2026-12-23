# Proses Üretim (OPM) Modülü

[← Ana sayfa](../README.md) · 10 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`GME_BATCH_HEADER`](#gme_batch_header) | Proses üretim partileri (batch) | 10 |
| [`GME_MATERIAL_DETAILS`](#gme_material_details) | Üretim partisinin malzemeleri | 8 |
| [`GME_BATCH_STEPS`](#gme_batch_steps) | Üretim partisinin adımları | 11 |
| [`GME_BATCH_STEP_RESOURCES`](#gme_batch_step_resources) | Adımın kaynakları | 10 |
| [`GMD_RECIPES_B`](#gmd_recipes_b) | Reçeteler | 7 |
| [`GMD_RECIPE_VALIDITY_RULES`](#gmd_recipe_validity_rules) | Reçete geçerlilik kuralları | 5 |
| [`FM_FORM_MST_B`](#fm_form_mst_b) | Formül başlıkları | 7 |
| [`FM_MATL_DTL`](#fm_matl_dtl) | Formül malzemeleri | 8 |
| [`GMD_ROUTINGS_B`](#gmd_routings_b) | Proses rotaları | 6 |
| [`GMF_PERIOD_STATUSES`](#gmf_period_statuses) | Proses maliyet dönemleri | 8 |

## GME_BATCH_HEADER

Proses üretim partileri (batch)

> Sorgularda görülen, açıklaması yazılmayan alanlar: `BATCH_CLOSE_DATE`

**Birincil anahtar:** `BATCH_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BATCH_ID` | NUMBER |  | Üretim partisi |
| `BATCH_NO` | VARCHAR2 |  | Parti (batch) numarası |
| `ACTUAL_CMPLT_DATE` | DATE |  | Gerçekleşen bitiş |
| `ORGANIZATION_ID` | NUMBER |  | Organizasyon |
| `BATCH_STATUS` | NUMBER |  | Parti durumu (-1 iptal, 1 bekliyor, 2 üretimde, 3 tamamlandı, 4 kapandı) |
| `ACTUAL_START_DATE` | DATE |  | Gerçekleşen başlangıç |
| `FORMULA_ID` | NUMBER |  | Formül |
| `PLAN_START_DATE` | DATE |  | Plan başlangıç tarihi |
| `RECIPE_VALIDITY_RULE_ID` | NUMBER |  | Reçete geçerlilik kuralı |
| `PLAN_CMPLT_DATE` | DATE |  | Planlanan bitiş |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `FORMULA_ID` | [`FM_FORM_MST_B`](#fm_form_mst_b) | FORMULA_ID ile eşleşir |

## GME_MATERIAL_DETAILS

Üretim partisinin malzemeleri

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ACTUAL_QTY` | NUMBER |  | Gerçek miktar |
| `BATCH_ID` | NUMBER |  | Üretim partisi |
| `INVENTORY_ITEM_ID` | NUMBER |  | Stok kimliği |
| `LINE_TYPE` | NUMBER |  | Malzeme türü (-1 girdi, 1 ürün, 2 yan ürün) |
| `PLAN_QTY` | NUMBER |  | Plan miktarı |
| `DTL_UM` | VARCHAR2 |  | Satır birimi |
| `ORGANIZATION_ID` | NUMBER |  | Organizasyon |
| `ORIGINAL_QTY` | NUMBER |  | İlk miktar |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BATCH_ID` | [`GME_BATCH_HEADER`](#gme_batch_header) | BATCH_ID ile eşleşir |
| `INVENTORY_ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | INVENTORY_ITEM_ID ile eşleşir |

## GME_BATCH_STEPS

Üretim partisinin adımları

**Birincil anahtar:** `BATCHSTEP_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BATCHSTEP_ID` | NUMBER |  | Üretim partisi adımı * |
| `BATCH_ID` | NUMBER |  | Üretim partisi * |
| `BATCHSTEP_NO` | NUMBER |  | Adım numarası * |
| `OPRN_ID` | NUMBER |  | Proses operasyonu * |
| `STEP_STATUS` | VARCHAR2 |  | Adımın durumu * |
| `PLAN_STEP_QTY` | NUMBER |  | Planlanan adım miktarı * |
| `ACTUAL_STEP_QTY` | NUMBER |  | Gerçekleşen adım miktarı * |
| `PLAN_START_DATE` | DATE |  | Plan başlangıç tarihi * |
| `ACTUAL_START_DATE` | DATE |  | Gerçekleşen başlangıç * |
| `PLAN_CMPLT_DATE` | DATE |  | Planlanan bitiş * |
| `ACTUAL_CMPLT_DATE` | DATE |  | Gerçekleşen bitiş * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BATCH_ID` | [`GME_BATCH_HEADER`](#gme_batch_header) | BATCH_ID ile eşleşir |

## GME_BATCH_STEP_RESOURCES

Adımın kaynakları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BATCHSTEP_RESOURCE_ID` | NUMBER |  | Adım kaynağı kaydı * |
| `BATCHSTEP_ACTIVITY_ID` | NUMBER |  | Adım aktivitesi * |
| `BATCHSTEP_ID` | NUMBER |  | Üretim partisi adımı * |
| `BATCH_ID` | NUMBER |  | Üretim partisi * |
| `RESOURCES` | VARCHAR2 |  | Proses kaynağı * |
| `PLAN_RSRC_USAGE` | NUMBER |  | Planlanan kaynak kullanımı * |
| `ACTUAL_RSRC_USAGE` | NUMBER |  | Gerçekleşen kaynak kullanımı * |
| `USAGE_UM` | VARCHAR2 |  | Kullanım birimi * |
| `PLAN_RSRC_COUNT` | NUMBER |  | Planlanan kaynak sayısı * |
| `ACTUAL_RSRC_COUNT` | NUMBER |  | Gerçekleşen kaynak sayısı * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BATCHSTEP_ID` | [`GME_BATCH_STEPS`](#gme_batch_steps) | BATCHSTEP_ID ile eşleşir |

## GMD_RECIPES_B

Reçeteler

**Birincil anahtar:** `RECIPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `RECIPE_ID` | NUMBER |  | Reçete * |
| `RECIPE_NO` | VARCHAR2 |  | Reçete numarası * |
| `RECIPE_VERSION` | NUMBER |  | Reçete sürümü * |
| `FORMULA_ID` | NUMBER |  | Formül * |
| `ROUTING_ID` | NUMBER |  | Proses rotası * |
| `RECIPE_STATUS` | VARCHAR2 |  | Reçete durumu * |
| `OWNER_ORGANIZATION_ID` | NUMBER |  | Sahip kuruluş * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `FORMULA_ID` | [`FM_FORM_MST_B`](#fm_form_mst_b) | FORMULA_ID ile eşleşir |
| `ROUTING_ID` | [`GMD_ROUTINGS_B`](#gmd_routings_b) | ROUTING_ID ile eşleşir |

## GMD_RECIPE_VALIDITY_RULES

Reçete geçerlilik kuralları

> Sorgularda görülen, açıklaması yazılmayan alanlar: `DETAIL_UOM`, `PREFERENCE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `RECIPE_ID` | NUMBER |  | Reçete |
| `INVENTORY_ITEM_ID` | NUMBER |  | Stok kimliği |
| `ORGANIZATION_ID` | NUMBER |  | Organizasyon |
| `START_DATE` | DATE |  | Başlangıç tarihi |
| `STD_QTY` | NUMBER |  | Standart miktar |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `RECIPE_ID` | [`GMD_RECIPES_B`](#gmd_recipes_b) | RECIPE_ID ile eşleşir |
| `INVENTORY_ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | INVENTORY_ITEM_ID ile eşleşir |

## FM_FORM_MST_B

Formül başlıkları

**Birincil anahtar:** `FORMULA_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `FORMULA_ID` | NUMBER |  | Formül |
| `FORMULA_NO` | VARCHAR2 |  | Formül numarası * |
| `FORMULA_VERS` | NUMBER |  | Formül sürümü * |
| `FORMULA_STATUS` | VARCHAR2 |  | Formül durumu * |
| `TOTAL_OUTPUT_QTY` | NUMBER |  | Toplam çıktı miktarı * |
| `YIELD_UOM` | VARCHAR2 |  | Çıktı birimi * |
| `INACTIVE_IND` | VARCHAR2 |  | Pasif işareti * |

## FM_MATL_DTL

Formül malzemeleri

> Sorgularda görülen, açıklaması yazılmayan alanlar: `CONTRIBUTE_YIELD_IND`, `COST_ALLOC`, `DETAIL_UOM`, `PROD_PERCENT`, `QTY`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `INVENTORY_ITEM_ID` | NUMBER |  | Stok kimliği |
| `LINE_TYPE` | VARCHAR2 |  | Satır türü |
| `ORGANIZATION_ID` | NUMBER |  | Organizasyon |
| `FORMULA_ID` | NUMBER |  | Formül |
| `LINE_NO` | NUMBER |  | Satır sırası |
| `SCRAP_FACTOR` | NUMBER |  | Fire katsayısı |
| `FORMULALINE_ID` | NUMBER |  | Formül satırı |
| `SCALE_TYPE` | VARCHAR2 |  | Ölçekleme türü |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `INVENTORY_ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | INVENTORY_ITEM_ID ile eşleşir |
| `FORMULA_ID` | [`FM_FORM_MST_B`](#fm_form_mst_b) | FORMULA_ID ile eşleşir |

## GMD_ROUTINGS_B

Proses rotaları

**Birincil anahtar:** `ROUTING_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ROUTING_ID` | NUMBER |  | Proses rotası * |
| `ROUTING_NO` | VARCHAR2 |  | Rota numarası * |
| `ROUTING_VERS` | NUMBER |  | Rota sürümü * |
| `ROUTING_QTY` | NUMBER |  | Rota miktarı * |
| `ROUTING_UOM` | VARCHAR2 |  | Rota birimi * |
| `ROUTING_STATUS` | VARCHAR2 |  | Rota durumu * |

## GMF_PERIOD_STATUSES

Proses maliyet dönemleri

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PERIOD_ID` | NUMBER |  | Dönem kimliği |
| `COST_TYPE_ID` | NUMBER |  | Maliyet türü kimliği |
| `LEGAL_ENTITY_ID` | NUMBER |  | Tüzel kişi |
| `PERIOD_CODE` | VARCHAR2 |  | Dönem kodu |
| `CALENDAR_CODE` | VARCHAR2 |  | Takvim kodu * |
| `START_DATE` | DATE |  | Başlangıç tarihi * |
| `END_DATE` | DATE |  | Bitiş tarihi * |
| `PERIOD_STATUS` | VARCHAR2 |  | Dönemin durumu * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `COST_TYPE_ID` | [`CST_COST_TYPES`](15-maliyet.md#cst_cost_types) | COST_TYPE_ID ile eşleşir |
| `LEGAL_ENTITY_ID` | [`XLE_ENTITY_PROFILES`](21-kurulus.md#xle_entity_profiles) | LEGAL_ENTITY_ID ile eşleşir |
