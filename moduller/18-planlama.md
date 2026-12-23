# Planlama (MRP ve ASCP) Modülü

[← Ana sayfa](../README.md) · 14 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`MRP_SOURCING_RULES`](#mrp_sourcing_rules) | Tedarik kuralları | 6 |
| [`MRP_SR_ASSIGNMENTS`](#mrp_sr_assignments) | Tedarik kuralı atamaları | 9 |
| [`MRP_ASSIGNMENT_SETS`](#mrp_assignment_sets) | Tedarik kuralı atama kümeleri | 3 |
| [`MRP_SR_RECEIPT_ORG`](#mrp_sr_receipt_org) | Tedarik kuralının alan organizasyonu | 5 |
| [`MRP_SR_SOURCE_ORG`](#mrp_sr_source_org) | Tedarik kuralının kaynağı | 9 |
| [`MRP_GROSS_REQUIREMENTS`](#mrp_gross_requirements) | Brüt ihtiyaçlar | 6 |
| [`MRP_RECOMMENDATIONS`](#mrp_recommendations) | Planlama önerileri | 6 |
| [`MRP_FORECAST_DATES`](#mrp_forecast_dates) | Tahmin kayıtları | 9 |
| [`MRP_FORECAST_DESIGNATORS`](#mrp_forecast_designators) | Tahmin tanımları | 6 |
| [`MRP_SCHEDULE_DATES`](#mrp_schedule_dates) | Ana çizelge kayıtları | 8 |
| [`MSC_PLANS`](#msc_plans) | ASCP planları | 9 |
| [`MSC_SUPPLIES`](#msc_supplies) | ASCP karşılamaları | 11 |
| [`MSC_DEMANDS`](#msc_demands) | ASCP talepleri | 9 |
| [`MSC_SYSTEM_ITEMS`](#msc_system_items) | Planlamadaki stoklar | 10 |

## MRP_SOURCING_RULES

Tedarik kuralları

**Birincil anahtar:** `SOURCING_RULE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SOURCING_RULE_ID` | NUMBER |  | Tedarik kuralı |
| `SOURCING_RULE_NAME` | VARCHAR2 |  | Tedarik kuralı adı |
| `ORGANIZATION_ID` | NUMBER |  | Organizasyon |
| `DESCRIPTION` | VARCHAR2 |  | Açıklama |
| `PLANNING_ACTIVE` | NUMBER |  | Planlama etkin mi? |
| `SOURCING_RULE_TYPE` | VARCHAR2 |  | Tedarik kuralı türü |

## MRP_SR_ASSIGNMENTS

Tedarik kuralı atamaları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ORGANIZATION_ID` | NUMBER |  | Organizasyon |
| `SOURCING_RULE_ID` | NUMBER |  | Tedarik kuralı |
| `ASSIGNMENT_SET_ID` | NUMBER |  | Atama kümesi |
| `INVENTORY_ITEM_ID` | NUMBER |  | Stok kimliği |
| `ASSIGNMENT_ID` | NUMBER |  | Atama kimliği * |
| `ASSIGNMENT_TYPE` | VARCHAR2 |  | Atama türü * |
| `SOURCING_RULE_TYPE` | VARCHAR2 |  | Tedarik kuralı türü * |
| `CATEGORY_ID` | NUMBER |  | Kategori * |
| `CATEGORY_SET_ID` | NUMBER |  | Kategori kümesi * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `SOURCING_RULE_ID` | [`MRP_SOURCING_RULES`](#mrp_sourcing_rules) | SOURCING_RULE_ID ile eşleşir |
| `ASSIGNMENT_SET_ID` | [`MRP_ASSIGNMENT_SETS`](#mrp_assignment_sets) | ASSIGNMENT_SET_ID ile eşleşir |
| `INVENTORY_ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | INVENTORY_ITEM_ID ile eşleşir |
| `CATEGORY_SET_ID` | [`MTL_CATEGORY_SETS_B`](13-stok-tanim.md#mtl_category_sets_b) | CATEGORY_SET_ID ile eşleşir |

## MRP_ASSIGNMENT_SETS

Tedarik kuralı atama kümeleri

**Birincil anahtar:** `ASSIGNMENT_SET_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ASSIGNMENT_SET_ID` | NUMBER |  | Atama kümesi |
| `ASSIGNMENT_SET_NAME` | VARCHAR2 |  | Atama kümesinin adı |
| `DESCRIPTION` | VARCHAR2 |  | Açıklama |

## MRP_SR_RECEIPT_ORG

Tedarik kuralının alan organizasyonu

**Birincil anahtar:** `SR_RECEIPT_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SR_RECEIPT_ID` | NUMBER |  | Alan organizasyon kaydı |
| `SOURCING_RULE_ID` | NUMBER |  | Tedarik kuralı |
| `RECEIPT_ORGANIZATION_ID` | NUMBER |  | Malı alan organizasyon |
| `EFFECTIVE_DATE` | DATE |  | Yürürlük tarihi * |
| `DISABLE_DATE` | DATE |  | Devre dışı kalma tarihi * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `SOURCING_RULE_ID` | [`MRP_SOURCING_RULES`](#mrp_sourcing_rules) | SOURCING_RULE_ID ile eşleşir |
| `RECEIPT_ORGANIZATION_ID` | [`MTL_PARAMETERS`](13-stok-tanim.md#mtl_parameters) | ORGANIZATION_ID ile eşleşir |

## MRP_SR_SOURCE_ORG

Tedarik kuralının kaynağı

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SR_RECEIPT_ID` | NUMBER |  | Alan organizasyon kaydı |
| `SOURCE_ORGANIZATION_ID` | NUMBER |  | Kaynak organizasyon |
| `SR_SOURCE_ID` | NUMBER |  | Tedarik kaynağı kaydı * |
| `SOURCE_TYPE` | VARCHAR2 |  | Kaynak türü (belge) * |
| `VENDOR_ID` | NUMBER |  | Tedarikçi * |
| `VENDOR_SITE_ID` | NUMBER |  | Tedarikçi adresi * |
| `ALLOCATION_PERCENT` | NUMBER |  | Pay yüzdesi * |
| `RANK` | NUMBER |  | Öncelik sırası * |
| `SHIP_METHOD` | VARCHAR2 |  | Taşıma yöntemi * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `SR_RECEIPT_ID` | [`MRP_SR_RECEIPT_ORG`](#mrp_sr_receipt_org) | SR_RECEIPT_ID ile eşleşir |
| `SOURCE_ORGANIZATION_ID` | [`MTL_PARAMETERS`](13-stok-tanim.md#mtl_parameters) | ORGANIZATION_ID ile eşleşir |
| `VENDOR_ID` | [`AP_SUPPLIERS`](04-tedarikci.md#ap_suppliers) | VENDOR_ID ile eşleşir |
| `VENDOR_SITE_ID` | [`AP_SUPPLIER_SITES_ALL`](04-tedarikci.md#ap_supplier_sites_all) | VENDOR_SITE_ID ile eşleşir |

## MRP_GROSS_REQUIREMENTS

Brüt ihtiyaçlar

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ORIGINATION_TYPE` | VARCHAR2 |  | Kaynağın türü |
| `DISPOSITION_ID` | NUMBER |  | Kullanım nedeni |
| `DEMAND_ID` | NUMBER |  | Talep |
| `RESERVATION_ID` | NUMBER |  | Rezervasyon |
| `PROJECT_ID` | NUMBER |  | Proje |
| `TASK_ID` | NUMBER |  | Görev |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `RESERVATION_ID` | [`MTL_RESERVATIONS`](14-stok-hareket.md#mtl_reservations) | RESERVATION_ID ile eşleşir |
| `PROJECT_ID` | [`PA_PROJECTS_ALL`](19-proje.md#pa_projects_all) | PROJECT_ID ile eşleşir |
| `TASK_ID` | [`PA_TASKS`](19-proje.md#pa_tasks) | TASK_ID ile eşleşir |

## MRP_RECOMMENDATIONS

Planlama önerileri

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DISPOSITION_ID` | NUMBER |  | Kullanım nedeni |
| `ORDER_TYPE` | VARCHAR2 |  | Sipariş türü |
| `NEW_ORDER_QUANTITY` | NUMBER |  | Yeni sipariş miktarı |
| `NEW_SCHEDULE_DATE` | DATE |  | Yeni karşılama tarihi |
| `NEW_WIP_START_DATE` | DATE |  | Yeni üretim başlangıcı |
| `TRANSACTION_ID` | NUMBER |  | Hareket kimliği |

## MRP_FORECAST_DATES

Tahmin kayıtları

> Sorgularda görülen, açıklaması yazılmayan alanlar: `CONFIDENCE_PERCENTAGE`, `FORECAST_DATE`, `ORIGINAL_FORECAST_QUANTITY`, `RATE_END_DATE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CURRENT_FORECAST_QUANTITY` | NUMBER |  | Güncel tahmin miktarı |
| `FORECAST_DESIGNATOR` | VARCHAR2 |  | Tahmin adı |
| `INVENTORY_ITEM_ID` | NUMBER |  | Stok kimliği |
| `ORGANIZATION_ID` | NUMBER |  | Organizasyon |
| `BUCKET_TYPE` | VARCHAR2 |  | Dilim türü (gün, hafta, dönem) |
| `COMMENTS` | VARCHAR2 |  | Açıklamalar |
| `LINE_ID` | NUMBER |  | Üretim hattı |
| `PROJECT_ID` | NUMBER |  | Proje |
| `TASK_ID` | NUMBER |  | Görev |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `INVENTORY_ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | INVENTORY_ITEM_ID ile eşleşir |
| `PROJECT_ID` | [`PA_PROJECTS_ALL`](19-proje.md#pa_projects_all) | PROJECT_ID ile eşleşir |
| `TASK_ID` | [`PA_TASKS`](19-proje.md#pa_tasks) | TASK_ID ile eşleşir |

## MRP_FORECAST_DESIGNATORS

Tahmin tanımları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `FORECAST_DESIGNATOR` | VARCHAR2 |  | Tahmin adı |
| `ORGANIZATION_ID` | NUMBER |  | Organizasyon |
| `DESCRIPTION` | VARCHAR2 |  | Açıklama |
| `FORECAST_SET` | VARCHAR2 |  | Tahmin kümesi |
| `DISABLE_DATE` | DATE |  | Devre dışı kalma tarihi * |
| `BUCKET_TYPE` | VARCHAR2 |  | Dilim türü (gün, hafta, dönem) * |

## MRP_SCHEDULE_DATES

Ana çizelge kayıtları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `MPS_TRANSACTION_ID` | NUMBER |  | Çizelge kaydı * |
| `SCHEDULE_DESIGNATOR` | VARCHAR2 |  | Çizelge adı * |
| `ORGANIZATION_ID` | NUMBER |  | Organizasyon * |
| `INVENTORY_ITEM_ID` | NUMBER |  | Stok kimliği * |
| `SCHEDULE_LEVEL` | NUMBER |  | Çizelge düzeyi * |
| `SCHEDULE_DATE` | DATE |  | Çizelge tarihi * |
| `SCHEDULE_QUANTITY` | NUMBER |  | Çizelge miktarı * |
| `ORIGINAL_SCHEDULE_QUANTITY` | NUMBER |  | İlk çizelge miktarı * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `INVENTORY_ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | INVENTORY_ITEM_ID ile eşleşir |

## MSC_PLANS

ASCP planları

**Birincil anahtar:** `PLAN_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PLAN_ID` | NUMBER |  | Plan * |
| `COMPILE_DESIGNATOR` | VARCHAR2 |  | Plan adı * |
| `SR_INSTANCE_ID` | NUMBER |  | Kaynak sistem * |
| `ORGANIZATION_ID` | NUMBER |  | Organizasyon * |
| `PLAN_TYPE` | VARCHAR2 |  | Planın türü * |
| `PLAN_START_DATE` | DATE |  | Plan başlangıç tarihi * |
| `PLAN_COMPLETION_DATE` | DATE |  | Planın çalışıp bittiği zaman * |
| `CUTOFF_DATE` | DATE |  | Plan ufku sonu * |
| `DESCRIPTION` | VARCHAR2 |  | Açıklama * |

## MSC_SUPPLIES

ASCP karşılamaları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PLAN_ID` | NUMBER |  | Plan * |
| `TRANSACTION_ID` | NUMBER |  | Hareket kimliği * |
| `SR_INSTANCE_ID` | NUMBER |  | Kaynak sistem * |
| `ORGANIZATION_ID` | NUMBER |  | Organizasyon * |
| `INVENTORY_ITEM_ID` | NUMBER |  | Stok kimliği * |
| `ORDER_TYPE` | VARCHAR2 |  | Sipariş türü * |
| `NEW_SCHEDULE_DATE` | DATE |  | Yeni karşılama tarihi * |
| `NEW_ORDER_QUANTITY` | NUMBER |  | Yeni sipariş miktarı * |
| `ORDER_NUMBER` | NUMBER |  | Sipariş numarası * |
| `FIRM_PLANNED_TYPE` | VARCHAR2 |  | Kesin planlama durumu * |
| `SUPPLIER_ID` | NUMBER |  | Tedarikçi (planlama) * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PLAN_ID` | [`MSC_PLANS`](#msc_plans) | PLAN_ID ile eşleşir |

## MSC_DEMANDS

ASCP talepleri

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PLAN_ID` | NUMBER |  | Plan * |
| `DEMAND_ID` | NUMBER |  | Talep * |
| `SR_INSTANCE_ID` | NUMBER |  | Kaynak sistem * |
| `ORGANIZATION_ID` | NUMBER |  | Organizasyon * |
| `INVENTORY_ITEM_ID` | NUMBER |  | Stok kimliği * |
| `ORIGINATION_TYPE` | VARCHAR2 |  | Kaynağın türü * |
| `USING_ASSEMBLY_DEMAND_DATE` | DATE |  | Talep tarihi * |
| `USING_REQUIREMENT_QUANTITY` | NUMBER |  | Talep miktarı * |
| `ORDER_NUMBER` | NUMBER |  | Sipariş numarası * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PLAN_ID` | [`MSC_PLANS`](#msc_plans) | PLAN_ID ile eşleşir |

## MSC_SYSTEM_ITEMS

Planlamadaki stoklar

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PLAN_ID` | NUMBER |  | Plan * |
| `SR_INSTANCE_ID` | NUMBER |  | Kaynak sistem * |
| `ORGANIZATION_ID` | NUMBER |  | Organizasyon * |
| `INVENTORY_ITEM_ID` | NUMBER |  | Stok kimliği * |
| `SR_INVENTORY_ITEM_ID` | NUMBER |  | Kaynak sistemdeki stok kimliği * |
| `ITEM_NAME` | VARCHAR2 |  | Stok kodu * |
| `DESCRIPTION` | VARCHAR2 |  | Açıklama * |
| `ORGANIZATION_CODE` | VARCHAR2 |  | Organizasyon kodu * |
| `PLANNER_CODE` | VARCHAR2 |  | Planlamacı kodu * |
| `FULL_LEAD_TIME` | NUMBER |  | Toplam temin süresi * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PLAN_ID` | [`MSC_PLANS`](#msc_plans) | PLAN_ID ile eşleşir |
