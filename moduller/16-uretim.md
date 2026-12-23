# Üretim (WIP ve BOM) Modülü

[← Ana sayfa](../README.md) · 34 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`WIP_ENTITIES`](#wip_entities) | İş emirlerinin kimliği | 8 |
| [`WIP_DISCRETE_JOBS`](#wip_discrete_jobs) | Kesikli iş emirleri | 46 |
| [`WIP_REQUIREMENT_OPERATIONS`](#wip_requirement_operations) | İş emrinin malzeme ihtiyaçları | 17 |
| [`WIP_OPERATIONS`](#wip_operations) | İş emrinin operasyonları | 17 |
| [`WIP_OPERATION_RESOURCES`](#wip_operation_resources) | Operasyonun kaynakları | 13 |
| [`WIP_TRANSACTIONS`](#wip_transactions) | Kaynak ve maliyet hareketleri | 33 |
| [`WIP_MOVE_TRANSACTIONS`](#wip_move_transactions) | Operasyonlar arası ilerletme hareketleri | 16 |
| [`WIP_ACCOUNTING_CLASSES`](#wip_accounting_classes) | İş emri muhasebe sınıfları | 8 |
| [`WIP_LINES`](#wip_lines) | Üretim hatları | 5 |
| [`WIP_FLOW_SCHEDULES`](#wip_flow_schedules) | Akış üretim çizelgeleri | 10 |
| [`WIP_REPETITIVE_SCHEDULES`](#wip_repetitive_schedules) | Tekrarlı üretim çizelgeleri | 7 |
| [`WIP_PARAMETERS`](#wip_parameters) | Üretim ayarları | 4 |
| [`WIP_JOB_SCHEDULE_INTERFACE`](#wip_job_schedule_interface) | İş emri aktarım tablosu | 14 |
| [`BOM_STRUCTURES_B`](#bom_structures_b) | Ürün ağacı başlıkları (12) | 7 |
| [`BOM_COMPONENTS_B`](#bom_components_b) | Ürün ağacı bileşenleri (12) | 15 |
| [`BOM_BILL_OF_MATERIALS`](#bom_bill_of_materials) | Ürün ağacı başlıkları (eski ad, görünüm) | 10 |
| [`BOM_INVENTORY_COMPONENTS`](#bom_inventory_components) | Ürün ağacı bileşenleri (eski ad, görünüm) | 12 |
| [`BOM_SUBSTITUTE_COMPONENTS`](#bom_substitute_components) | Yerine kullanılabilen bileşenler | 4 |
| [`BOM_OPERATIONAL_ROUTINGS`](#bom_operational_routings) | Üretim rotaları | 12 |
| [`BOM_OPERATION_SEQUENCES`](#bom_operation_sequences) | Rotanın operasyonları | 13 |
| [`BOM_OPERATION_RESOURCES`](#bom_operation_resources) | Rota operasyonunun kaynakları | 10 |
| [`BOM_STANDARD_OPERATIONS`](#bom_standard_operations) | Standart operasyonlar | 6 |
| [`BOM_RESOURCES`](#bom_resources) | Kaynaklar (makine, işçilik) | 17 |
| [`BOM_DEPARTMENTS`](#bom_departments) | Üretim departmanları | 6 |
| [`BOM_DEPARTMENT_RESOURCES`](#bom_department_resources) | Departmanın kaynakları | 4 |
| [`BOM_CALENDAR_DATES`](#bom_calendar_dates) | Üretim takvimi günleri | 6 |
| [`ENG_REVISED_ITEMS`](#eng_revised_items) | Mühendislik değişikliğindeki stoklar | 8 |
| [`ENG_ENGINEERING_CHANGES`](#eng_engineering_changes) | Mühendislik değişiklikleri (ECO) | 12 |
| [`QA_PLANS`](#qa_plans) | Kalite toplama planları | 7 |
| [`QA_RESULTS`](#qa_results) | Kalite sonuçları | 7 |
| [`QA_CHARS`](#qa_chars) | Kalite ölçüm öğeleri | 11 |
| [`QA_SPECS`](#qa_specs) | Kalite belirtimleri | 9 |
| [`EAM_PM_SCHEDULINGS`](#eam_pm_schedulings) | Bakım planları (eAM) | 5 |
| [`WIP_EAM_WORK_REQUESTS`](#wip_eam_work_requests) | Bakım talepleri (eAM) | 11 |

## WIP_ENTITIES

İş emirlerinin kimliği

**Birincil anahtar:** `WIP_ENTITY_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `WIP_ENTITY_ID` | NUMBER |  | İş emri |
| `WIP_ENTITY_NAME` | VARCHAR2 |  | İş emri numarası |
| `ORGANIZATION_ID` | NUMBER |  | Organizasyon |
| `ENTITY_TYPE` | NUMBER |  | Üretim kaydı türü (1 iş emri, 2 tekrarlı, 3 kapalı iş emri, 4 akış çizelgesi, 6 bakım) |
| `PRIMARY_ITEM_ID` | NUMBER |  | Üretilen stok |
| `DESCRIPTION` | VARCHAR2 |  | Açıklama |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PRIMARY_ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | INVENTORY_ITEM_ID ile eşleşir |

## WIP_DISCRETE_JOBS

Kesikli iş emirleri

> Sorgularda görülen, açıklaması yazılmayan alanlar: `ACTIVITY_CAUSE`, `ACTIVITY_SOURCE`, `ACTIVITY_TYPE`, `ESTIMATION_STATUS`, `EST_SCRAP_ACCOUNT`, `ISSUE_ZERO_COST_FLAG`, `MAINTENANCE_OBJECT_SOURCE`, `NET_QUANTITY`, `SHUTDOWN_TYPE`, `WORK_ORDER_TYPE`

**Birincil anahtar:** `WIP_ENTITY_ID`, `ORGANIZATION_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `WIP_ENTITY_ID` | NUMBER |  | İş emri |
| `ORGANIZATION_ID` | NUMBER |  | Organizasyon |
| `STATUS_TYPE` | NUMBER |  | Durum (1 serbest bırakılmadı, 3 serbest, 4 tamamlandı, 5 tamamlandı ve maliyete kapalı, 6 beklemede, 7 iptal, 12 kapalı) |
| `PRIMARY_ITEM_ID` | NUMBER |  | Üretilen stok |
| `CLASS_CODE` | VARCHAR2 |  | Sınıf kodu |
| `DATE_CLOSED` | DATE |  | Kapanış tarihi |
| `QUANTITY_COMPLETED` | NUMBER |  | Tamamlanan miktar |
| `SCHEDULED_START_DATE` | DATE |  | Planlanan başlangıç tarihi |
| `START_QUANTITY` | NUMBER |  | Başlangıç miktarı |
| `DATE_COMPLETED` | DATE |  | Tamamlandığı tarih |
| `DATE_RELEASED` | DATE |  | Serbest bırakılma tarihi |
| `SCHEDULED_COMPLETION_DATE` | DATE |  | Planlanan tamamlanma tarihi |
| `QUANTITY_SCRAPPED` | NUMBER |  | Hurda miktarı |
| `PROJECT_ID` | NUMBER |  | Proje |
| `JOB_TYPE` | NUMBER |  | İş emri türü (1 standart, 3 standart dışı) |
| `LOT_NUMBER` | VARCHAR2 |  | Parti (lot) numarası |
| `MATERIAL_ACCOUNT` | NUMBER |  | Malzeme hesabı |
| `OUTSIDE_PROCESSING_ACCOUNT` | NUMBER |  | Fason hesabı |
| `OVERHEAD_ACCOUNT` | NUMBER |  | Genel gider hesabı |
| `RESOURCE_ACCOUNT` | NUMBER |  | Kaynak hesabı |
| `COMPLETION_SUBINVENTORY` | VARCHAR2 |  | Mamul giriş alt deposu |
| `DESCRIPTION` | VARCHAR2 |  | Açıklama |
| `FIRM_PLANNED_FLAG` | VARCHAR2 |  | Kesin planlı mı? |
| `MAINTENANCE_OBJECT_ID` | NUMBER |  | Bakım nesnesi |
| `MAINTENANCE_OBJECT_TYPE` | VARCHAR2 |  | Bakım nesnesi türü |
| `MATERIAL_OVERHEAD_ACCOUNT` | NUMBER |  | Malzeme genel gider hesabı |
| `SCHEDULE_GROUP_ID` | NUMBER |  | Çizelge grubu |
| `TASK_ID` | NUMBER |  | Görev |
| `WIP_SUPPLY_TYPE` | NUMBER |  | Malzeme sağlama türü |
| `PRIORITY` | NUMBER |  | Öncelik |
| `ASSET_GROUP_ID` | NUMBER |  | Varlık grubu |
| `ASSET_NUMBER` | VARCHAR2 |  | Varlık numarası |
| `BOM_REVISION` | VARCHAR2 |  | Ürün ağacı revizyonu |
| `BUILD_SEQUENCE` | NUMBER |  | Üretim sırası |
| `LINE_ID` | NUMBER |  | Üretim hattı |
| `OWNING_DEPARTMENT` | VARCHAR2 |  | Sahip departman |
| `REBUILD_ITEM_ID` | NUMBER |  | Yeniden kurulan stok |
| `SERIALIZATION_START_OP` | NUMBER |  | Seri numarası başlama operasyonu |
| `COMPLETION_LOCATOR_ID` | NUMBER |  | Mamul giriş konumu |
| `PM_SCHEDULE_ID` | NUMBER |  | Bakım planı |
| `SOURCE_CODE` | VARCHAR2 |  | Kaynak kodu |
| `SOURCE_LINE_ID` | NUMBER |  | Kaynak satır |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |
| `LAST_UPDATED_BY` | NUMBER |  | Son değiştiren kullanıcı |
| `LAST_UPDATE_DATE` | DATE |  | Son değişiklik tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `WIP_ENTITY_ID` | [`WIP_ENTITIES`](#wip_entities) | WIP_ENTITY_ID ile eşleşir |
| `PRIMARY_ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | INVENTORY_ITEM_ID ile eşleşir |
| `PROJECT_ID` | [`PA_PROJECTS_ALL`](19-proje.md#pa_projects_all) | PROJECT_ID ile eşleşir |
| `MATERIAL_ACCOUNT` | [`GL_CODE_COMBINATIONS`](01-genel-muhasebe.md#gl_code_combinations) | CODE_COMBINATION_ID ile eşleşir |
| `TASK_ID` | [`PA_TASKS`](19-proje.md#pa_tasks) | TASK_ID ile eşleşir |
| `LINE_ID` | [`WIP_LINES`](#wip_lines) | LINE_ID ile eşleşir |
| `COMPLETION_LOCATOR_ID` | [`MTL_ITEM_LOCATIONS`](13-stok-tanim.md#mtl_item_locations) | INVENTORY_LOCATION_ID ile eşleşir |

## WIP_REQUIREMENT_OPERATIONS

İş emrinin malzeme ihtiyaçları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ORGANIZATION_ID` | NUMBER |  | Organizasyon |
| `WIP_ENTITY_ID` | NUMBER |  | İş emri |
| `INVENTORY_ITEM_ID` | NUMBER |  | Stok kimliği |
| `WIP_SUPPLY_TYPE` | NUMBER |  | Malzeme sağlama türü |
| `QUANTITY_ISSUED` | NUMBER |  | Çıkışı yapılan miktar |
| `OPERATION_SEQ_NUM` | NUMBER |  | Operasyon sıra numarası |
| `REQUIRED_QUANTITY` | NUMBER |  | Gereken miktar |
| `BASIS_TYPE` | VARCHAR2 |  | Esas türü (birim, lot) |
| `QUANTITY_PER_ASSEMBLY` | NUMBER |  | Birim ürün başına miktar |
| `COMPONENT_YIELD_FACTOR` | NUMBER |  | Bileşen verim katsayısı |
| `DEPARTMENT_ID` | NUMBER |  | Departman |
| `SUPPLY_LOCATOR_ID` | NUMBER |  | Tedarik konumu |
| `DATE_REQUIRED` | DATE |  | Gereken tarih |
| `SUPPLY_SUBINVENTORY` | VARCHAR2 |  | Tedarik alt deposu |
| `COMPONENT_SEQUENCE_ID` | NUMBER |  | Bileşen satırı |
| `MRP_NET_FLAG` | VARCHAR2 |  | Planlamada kullanılabilir mi? |
| `REPETITIVE_SCHEDULE_ID` | NUMBER |  | Tekrarlı çizelge |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `WIP_ENTITY_ID` | [`WIP_ENTITIES`](#wip_entities) | WIP_ENTITY_ID ile eşleşir |
| `INVENTORY_ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | INVENTORY_ITEM_ID ile eşleşir |
| `DEPARTMENT_ID` | [`BOM_DEPARTMENTS`](#bom_departments) | DEPARTMENT_ID ile eşleşir |
| `COMPONENT_SEQUENCE_ID` | [`BOM_COMPONENTS_B`](#bom_components_b) | COMPONENT_SEQUENCE_ID ile eşleşir |

## WIP_OPERATIONS

İş emrinin operasyonları

> Sorgularda görülen, açıklaması yazılmayan alanlar: `COMPLETED`, `CUMULATIVE_SCRAP_QUANTITY`, `IN_QUEUE`, `REJECTED`, `RUNNING`, `SCRAPPED`, `TO_MOVE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `WIP_ENTITY_ID` | NUMBER |  | İş emri |
| `DEPARTMENT_ID` | NUMBER |  | Departman |
| `OPERATION_SEQ_NUM` | NUMBER |  | Operasyon sıra numarası |
| `ORGANIZATION_ID` | NUMBER |  | Organizasyon |
| `QUANTITY_COMPLETED` | NUMBER |  | Tamamlanan miktar |
| `STANDARD_OPERATION_ID` | NUMBER |  | Standart operasyon |
| `DESCRIPTION` | VARCHAR2 |  | Açıklama |
| `FIRST_UNIT_START_DATE` | DATE |  | İlk birimin başlama zamanı |
| `LAST_UNIT_COMPLETION_DATE` | DATE |  | Son birimin tamamlanma zamanı |
| `QUANTITY_IN_QUEUE` | NUMBER |  | Kuyruktaki miktar |
| `QUANTITY_RUNNING` | NUMBER |  | İşlemdeki miktar |
| `QUANTITY_WAITING_TO_MOVE` | NUMBER |  | İlerletilmeyi bekleyen miktar |
| `DATE_LAST_MOVED` | DATE |  | Son hareket tarihi |
| `QUANTITY_REJECTED` | NUMBER |  | Reddedilen miktar |
| `QUANTITY_SCRAPPED` | NUMBER |  | Hurda miktarı |
| `REPETITIVE_SCHEDULE_ID` | NUMBER |  | Tekrarlı çizelge |
| `COUNT_POINT_TYPE` | VARCHAR2 |  | Sayım noktası türü |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `WIP_ENTITY_ID` | [`WIP_ENTITIES`](#wip_entities) | WIP_ENTITY_ID ile eşleşir |
| `DEPARTMENT_ID` | [`BOM_DEPARTMENTS`](#bom_departments) | DEPARTMENT_ID ile eşleşir |
| `STANDARD_OPERATION_ID` | [`BOM_STANDARD_OPERATIONS`](#bom_standard_operations) | STANDARD_OPERATION_ID ile eşleşir |

## WIP_OPERATION_RESOURCES

Operasyonun kaynakları

> Sorgularda görülen, açıklaması yazılmayan alanlar: `APPLIED_RESOURCE_VALUE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ORGANIZATION_ID` | NUMBER |  | Organizasyon |
| `WIP_ENTITY_ID` | NUMBER |  | İş emri |
| `RESOURCE_ID` | NUMBER |  | Kaynak (kişi, makine veya işçilik) |
| `RESOURCE_SEQ_NUM` | NUMBER |  | Kaynak sıra numarası |
| `OPERATION_SEQ_NUM` | NUMBER |  | Operasyon sıra numarası |
| `APPLIED_RESOURCE_UNITS` | NUMBER |  | Kullanılan kaynak birimi |
| `BASIS_TYPE` | VARCHAR2 |  | Esas türü (birim, lot) |
| `AUTOCHARGE_TYPE` | VARCHAR2 |  | Maliyet yükleme şekli |
| `USAGE_RATE_OR_AMOUNT` | NUMBER |  | Kullanım oranı veya tutarı |
| `ASSIGNED_UNITS` | NUMBER |  | Atanan birim |
| `COMPLETION_DATE` | DATE |  | Tamamlanma tarihi |
| `REPETITIVE_SCHEDULE_ID` | NUMBER |  | Tekrarlı çizelge |
| `START_DATE` | DATE |  | Başlangıç tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `WIP_ENTITY_ID` | [`WIP_ENTITIES`](#wip_entities) | WIP_ENTITY_ID ile eşleşir |
| `RESOURCE_ID` | [`BOM_RESOURCES`](#bom_resources) | RESOURCE_ID ile eşleşir |

## WIP_TRANSACTIONS

Kaynak ve maliyet hareketleri

> Sorgularda görülen, açıklaması yazılmayan alanlar: `COMPLETION_TRANSACTION_ID`

**Birincil anahtar:** `TRANSACTION_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `TRANSACTION_ID` | NUMBER |  | Hareket kimliği |
| `WIP_ENTITY_ID` | NUMBER |  | İş emri |
| `OPERATION_SEQ_NUM` | NUMBER |  | Operasyon sıra numarası |
| `TRANSACTION_DATE` | DATE |  | Hareket tarihi |
| `TRANSACTION_TYPE` | VARCHAR2 |  | Hareket türü |
| `DEPARTMENT_ID` | NUMBER |  | Departman |
| `ORGANIZATION_ID` | NUMBER |  | Organizasyon |
| `RESOURCE_SEQ_NUM` | NUMBER |  | Kaynak sıra numarası |
| `PO_HEADER_ID` | NUMBER |  | Satınalma siparişi (kimlik) |
| `PRIMARY_QUANTITY` | NUMBER |  | Miktar (ana birim) |
| `RCV_TRANSACTION_ID` | NUMBER |  | Mal kabul hareketi |
| `RESOURCE_ID` | NUMBER |  | Kaynak (kişi, makine veya işçilik) |
| `STANDARD_RATE_FLAG` | VARCHAR2 |  | Standart ücret mi? |
| `ACTUAL_RESOURCE_RATE` | NUMBER |  | Gerçek kaynak ücreti |
| `ACCT_PERIOD_ID` | NUMBER |  | Stok muhasebe dönemi |
| `LINE_ID` | NUMBER |  | Üretim hattı |
| `STANDARD_RESOURCE_RATE` | NUMBER |  | Standart kaynak ücreti |
| `TRANSACTION_QUANTITY` | NUMBER |  | Hareket miktarı |
| `TRANSACTION_UOM` | VARCHAR2 |  | Hareket birimi |
| `ACTIVITY_ID` | NUMBER |  | Aktivite |
| `AUTOCHARGE_TYPE` | VARCHAR2 |  | Maliyet yükleme şekli |
| `PO_LINE_ID` | NUMBER |  | Sipariş satırı |
| `BASIS_TYPE` | VARCHAR2 |  | Esas türü (birim, lot) |
| `EMPLOYEE_ID` | NUMBER |  | Çalışan |
| `MOVE_TRANSACTION_ID` | NUMBER |  | İlerletme hareketi |
| `PM_COST_COLLECTED` | VARCHAR2 |  | Proje maliyetine aktarıldı mı? |
| `PROJECT_ID` | NUMBER |  | Proje |
| `REFERENCE` | VARCHAR2 |  | Referans |
| `SOURCE_CODE` | VARCHAR2 |  | Kaynak kodu |
| `TASK_ID` | NUMBER |  | Görev |
| `USAGE_RATE_OR_AMOUNT` | NUMBER |  | Kullanım oranı veya tutarı |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `WIP_ENTITY_ID` | [`WIP_ENTITIES`](#wip_entities) | WIP_ENTITY_ID ile eşleşir |
| `DEPARTMENT_ID` | [`BOM_DEPARTMENTS`](#bom_departments) | DEPARTMENT_ID ile eşleşir |
| `PO_HEADER_ID` | [`PO_HEADERS_ALL`](10-satinalma.md#po_headers_all) | PO_HEADER_ID ile eşleşir |
| `RESOURCE_ID` | [`BOM_RESOURCES`](#bom_resources) | RESOURCE_ID ile eşleşir |
| `PO_LINE_ID` | [`PO_LINES_ALL`](10-satinalma.md#po_lines_all) | PO_LINE_ID ile eşleşir |
| `EMPLOYEE_ID` | [`PER_ALL_PEOPLE_F`](20-insan-kaynaklari.md#per_all_people_f) | PERSON_ID ile eşleşir |
| `PROJECT_ID` | [`PA_PROJECTS_ALL`](19-proje.md#pa_projects_all) | PROJECT_ID ile eşleşir |
| `TASK_ID` | [`PA_TASKS`](19-proje.md#pa_tasks) | TASK_ID ile eşleşir |

## WIP_MOVE_TRANSACTIONS

Operasyonlar arası ilerletme hareketleri

> Sorgularda görülen, açıklaması yazılmayan alanlar: `FM_DEPARTMENT_ID`, `FM_INTRAOPERATION_STEP_TYPE`, `FM_OPERATION_CODE`, `OVERCOMPLETION_PRIMARY_QTY`, `OVERCOMPLETION_TRANSACTION_ID`, `OVERCOMPLETION_TRANSACTION_QTY`, `PRIMARY_UOM`, `SCRAP_ACCOUNT_ID`, `TO_DEPARTMENT_ID`, `TO_INTRAOPERATION_STEP_TYPE`, `TO_OPERATION_CODE`

**Birincil anahtar:** `TRANSACTION_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `TRANSACTION_ID` | NUMBER |  | Hareket kimliği |
| `FM_OPERATION_SEQ_NUM` | NUMBER |  | Çıkış operasyonu |
| `TO_OPERATION_SEQ_NUM` | NUMBER |  | Giriş operasyonu |
| `WIP_ENTITY_ID` | NUMBER |  | İş emri |
| `LINE_ID` | NUMBER |  | Üretim hattı |
| `ORGANIZATION_ID` | NUMBER |  | Organizasyon |
| `PRIMARY_ITEM_ID` | NUMBER |  | Üretilen stok |
| `PRIMARY_QUANTITY` | NUMBER |  | Miktar (ana birim) |
| `REASON_ID` | NUMBER |  | Neden |
| `REFERENCE` | VARCHAR2 |  | Referans |
| `SOURCE_CODE` | VARCHAR2 |  | Kaynak kodu |
| `TRANSACTION_DATE` | DATE |  | Hareket tarihi |
| `TRANSACTION_QUANTITY` | NUMBER |  | Hareket miktarı |
| `TRANSACTION_UOM` | VARCHAR2 |  | Hareket birimi |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `WIP_ENTITY_ID` | [`WIP_ENTITIES`](#wip_entities) | WIP_ENTITY_ID ile eşleşir |
| `PRIMARY_ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | INVENTORY_ITEM_ID ile eşleşir |
| `REASON_ID` | [`MTL_TRANSACTION_REASONS`](14-stok-hareket.md#mtl_transaction_reasons) | REASON_ID ile eşleşir |

## WIP_ACCOUNTING_CLASSES

İş emri muhasebe sınıfları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CLASS_CODE` | VARCHAR2 |  | Sınıf kodu |
| `CLASS_TYPE` | VARCHAR2 |  | Sınıf türü |
| `ORGANIZATION_ID` | NUMBER |  | Organizasyon |
| `MATERIAL_ACCOUNT` | NUMBER |  | Malzeme hesabı |
| `MATERIAL_OVERHEAD_ACCOUNT` | NUMBER |  | Malzeme genel gider hesabı |
| `OUTSIDE_PROCESSING_ACCOUNT` | NUMBER |  | Fason hesabı |
| `OVERHEAD_ACCOUNT` | NUMBER |  | Genel gider hesabı |
| `RESOURCE_ACCOUNT` | NUMBER |  | Kaynak hesabı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `MATERIAL_ACCOUNT` | [`GL_CODE_COMBINATIONS`](01-genel-muhasebe.md#gl_code_combinations) | CODE_COMBINATION_ID ile eşleşir |

## WIP_LINES

Üretim hatları

**Birincil anahtar:** `LINE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LINE_ID` | NUMBER |  | Üretim hattı |
| `LINE_CODE` | VARCHAR2 |  | Satır kodu |
| `ORGANIZATION_ID` | NUMBER |  | Organizasyon |
| `DESCRIPTION` | VARCHAR2 |  | Açıklama |
| `DISABLE_DATE` | DATE |  | Devre dışı kalma tarihi * |

## WIP_FLOW_SCHEDULES

Akış üretim çizelgeleri

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CLASS_CODE` | VARCHAR2 |  | Sınıf kodu |
| `PRIMARY_ITEM_ID` | NUMBER |  | Üretilen stok |
| `QUANTITY_COMPLETED` | NUMBER |  | Tamamlanan miktar |
| `STATUS` | VARCHAR2 |  | Durum |
| `WIP_ENTITY_ID` | NUMBER |  | İş emri * |
| `ORGANIZATION_ID` | NUMBER |  | Organizasyon * |
| `SCHEDULE_NUMBER` | VARCHAR2 |  | Çizelge numarası * |
| `PLANNED_QUANTITY` | NUMBER |  | Planlanan miktar * |
| `SCHEDULED_COMPLETION_DATE` | DATE |  | Planlanan tamamlanma tarihi * |
| `LINE_ID` | NUMBER |  | Üretim hattı * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PRIMARY_ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | INVENTORY_ITEM_ID ile eşleşir |
| `WIP_ENTITY_ID` | [`WIP_ENTITIES`](#wip_entities) | WIP_ENTITY_ID ile eşleşir |
| `LINE_ID` | [`WIP_LINES`](#wip_lines) | LINE_ID ile eşleşir |

## WIP_REPETITIVE_SCHEDULES

Tekrarlı üretim çizelgeleri

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `FIRST_UNIT_START_DATE` | DATE |  | İlk birimin başlama zamanı |
| `STATUS_TYPE` | VARCHAR2 |  | Durum (1 serbest bırakılmadı, 3 serbest, 4 tamamlandı, 5 tamamlandı ve maliyete kapalı, 6 beklemede, 7 iptal, 12 kapalı) |
| `LINE_ID` | NUMBER |  | Üretim hattı |
| `ORGANIZATION_ID` | NUMBER |  | Organizasyon |
| `REPETITIVE_SCHEDULE_ID` | NUMBER |  | Tekrarlı çizelge |
| `WIP_ENTITY_ID` | NUMBER |  | İş emri |
| `BOM_REVISION` | VARCHAR2 |  | Ürün ağacı revizyonu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `LINE_ID` | [`WIP_LINES`](#wip_lines) | LINE_ID ile eşleşir |
| `WIP_ENTITY_ID` | [`WIP_ENTITIES`](#wip_entities) | WIP_ENTITY_ID ile eşleşir |

## WIP_PARAMETERS

Üretim ayarları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `MANDATORY_SCRAP_FLAG` | VARCHAR2 |  | Hurda hesabı zorunlu mu? |
| `ORGANIZATION_ID` | NUMBER |  | Organizasyon |
| `DEFAULT_DISCRETE_CLASS` | VARCHAR2 |  | Varsayılan iş emri sınıfı * |
| `DEFAULT_PULL_SUPPLY_SUBINV` | VARCHAR2 |  | Varsayılan malzeme alt deposu * |

## WIP_JOB_SCHEDULE_INTERFACE

İş emri aktarım tablosu

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `INTERFACE_ID` | NUMBER |  | Aktarım kaydı * |
| `GROUP_ID` | NUMBER |  | Aktarım grubu * |
| `LOAD_TYPE` | VARCHAR2 |  | Aktarım işlemi türü * |
| `PROCESS_PHASE` | NUMBER |  | İşleme aşaması * |
| `PROCESS_STATUS` | VARCHAR2 |  | İşlemenin durumu * |
| `ORGANIZATION_ID` | NUMBER |  | Organizasyon * |
| `JOB_NAME` | VARCHAR2 |  | İş emri adı * |
| `PRIMARY_ITEM_ID` | NUMBER |  | Üretilen stok * |
| `START_QUANTITY` | NUMBER |  | Başlangıç miktarı * |
| `FIRST_UNIT_START_DATE` | DATE |  | İlk birimin başlama zamanı * |
| `LAST_UNIT_COMPLETION_DATE` | DATE |  | Son birimin tamamlanma zamanı * |
| `STATUS_TYPE` | VARCHAR2 |  | Durum (1 serbest bırakılmadı, 3 serbest, 4 tamamlandı, 5 tamamlandı ve maliyete kapalı, 6 beklemede, 7 iptal, 12 kapalı) * |
| `CLASS_CODE` | VARCHAR2 |  | Sınıf kodu * |
| `WIP_ENTITY_ID` | NUMBER |  | İş emri * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PRIMARY_ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | INVENTORY_ITEM_ID ile eşleşir |
| `WIP_ENTITY_ID` | [`WIP_ENTITIES`](#wip_entities) | WIP_ENTITY_ID ile eşleşir |

## BOM_STRUCTURES_B

Ürün ağacı başlıkları (12)

**Birincil anahtar:** `BILL_SEQUENCE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BILL_SEQUENCE_ID` | NUMBER |  | Ürün ağacı |
| `ALTERNATE_BOM_DESIGNATOR` | VARCHAR2 |  | Alternatif ürün ağacı |
| `ORGANIZATION_ID` | NUMBER |  | Organizasyon |
| `ASSEMBLY_ITEM_ID` | NUMBER |  | Ana (üretilen) stok |
| `ASSEMBLY_TYPE` | VARCHAR2 |  | Ürün ağacı türü |
| `COMMON_ASSEMBLY_ITEM_ID` | NUMBER |  | Ortak ürün ağacının ana stoku |
| `IMPLEMENTATION_DATE` | DATE |  | Uygulanma tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ASSEMBLY_ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | INVENTORY_ITEM_ID ile eşleşir |

## BOM_COMPONENTS_B

Ürün ağacı bileşenleri (12)

**Birincil anahtar:** `COMPONENT_SEQUENCE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `COMPONENT_SEQUENCE_ID` | NUMBER |  | Bileşen satırı |
| `ITEM_NUM` | NUMBER |  | Satır (kalem) numarası |
| `BILL_SEQUENCE_ID` | NUMBER |  | Ürün ağacı |
| `COMPONENT_ITEM_ID` | NUMBER |  | Bileşen stok |
| `DISABLE_DATE` | DATE |  | Devre dışı kalma tarihi |
| `EFFECTIVITY_DATE` | DATE |  | Geçerliliğin başladığı tarih |
| `INCLUDE_IN_COST_ROLLUP` | NUMBER |  | Maliyet hesabına katılsın mı? |
| `WIP_SUPPLY_TYPE` | NUMBER |  | Malzeme sağlama türü |
| `COMPONENT_QUANTITY` | NUMBER |  | Bileşen miktarı |
| `COMPONENT_YIELD_FACTOR` | NUMBER |  | Bileşen verim katsayısı |
| `OPERATION_SEQ_NUM` | NUMBER |  | Operasyon sıra numarası |
| `PLANNING_FACTOR` | NUMBER |  | Planlama yüzdesi |
| `SUPPLY_SUBINVENTORY` | VARCHAR2 |  | Tedarik alt deposu |
| `BASIS_TYPE` | VARCHAR2 |  | Esas türü (birim, lot) |
| `SUPPLY_LOCATOR_ID` | NUMBER |  | Tedarik konumu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BILL_SEQUENCE_ID` | [`BOM_STRUCTURES_B`](#bom_structures_b) | BILL_SEQUENCE_ID ile eşleşir |
| `COMPONENT_ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | INVENTORY_ITEM_ID ile eşleşir |

## BOM_BILL_OF_MATERIALS

Ürün ağacı başlıkları (eski ad, görünüm)

> Sürüm 12'de asıl kayıtlar `BOM_STRUCTURES_B` tablosundadır; bu ad geriye dönük uyumluluk için durur.

> Sorgularda görülen, açıklaması yazılmayan alanlar: `SPECIFIC_ASSEMBLY_COMMENT`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ASSEMBLY_ITEM_ID` | NUMBER |  | Ana (üretilen) stok |
| `BILL_SEQUENCE_ID` | NUMBER |  | Ürün ağacı |
| `ORGANIZATION_ID` | NUMBER |  | Organizasyon |
| `ALTERNATE_BOM_DESIGNATOR` | VARCHAR2 |  | Alternatif ürün ağacı |
| `ASSEMBLY_TYPE` | VARCHAR2 |  | Ürün ağacı türü |
| `COMMON_ASSEMBLY_ITEM_ID` | NUMBER |  | Ortak ürün ağacının ana stoku |
| `COMMON_BILL_SEQUENCE_ID` | NUMBER |  | Ortak ürün ağacı |
| `COMMON_ORGANIZATION_ID` | NUMBER |  | Ortak ürün ağacının organizasyonu |
| `EFFECTIVITY_CONTROL` | NUMBER |  | Geçerlilik denetimi (tarih, birim) |
| `IMPLEMENTATION_DATE` | DATE |  | Uygulanma tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ASSEMBLY_ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | INVENTORY_ITEM_ID ile eşleşir |
| `BILL_SEQUENCE_ID` | [`BOM_STRUCTURES_B`](#bom_structures_b) | BILL_SEQUENCE_ID ile eşleşir |

## BOM_INVENTORY_COMPONENTS

Ürün ağacı bileşenleri (eski ad, görünüm)

> Sürüm 12'de asıl kayıtlar `BOM_COMPONENTS_B` tablosundadır; bu ad geriye dönük uyumluluk için durur.

> Sorgularda görülen, açıklaması yazılmayan alanlar: `ECO_FOR_PRODUCTION`, `FROM_END_ITEM_UNIT_NUMBER`, `OLD_COMPONENT_SEQUENCE_ID`, `TO_END_ITEM_UNIT_NUMBER`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BASIS_TYPE` | VARCHAR2 |  | Esas türü (birim, lot) |
| `BILL_SEQUENCE_ID` | NUMBER |  | Ürün ağacı |
| `COMPONENT_ITEM_ID` | NUMBER |  | Bileşen stok |
| `COMPONENT_QUANTITY` | NUMBER |  | Bileşen miktarı |
| `COMPONENT_SEQUENCE_ID` | NUMBER |  | Bileşen satırı |
| `DISABLE_DATE` | DATE |  | Devre dışı kalma tarihi |
| `OPERATION_SEQ_NUM` | NUMBER |  | Operasyon sıra numarası |
| `COMPONENT_YIELD_FACTOR` | NUMBER |  | Bileşen verim katsayısı |
| `EFFECTIVITY_DATE` | DATE |  | Geçerliliğin başladığı tarih |
| `IMPLEMENTATION_DATE` | DATE |  | Uygulanma tarihi |
| `ITEM_NUM` | NUMBER |  | Satır (kalem) numarası |
| `PLANNING_FACTOR` | NUMBER |  | Planlama yüzdesi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BILL_SEQUENCE_ID` | [`BOM_STRUCTURES_B`](#bom_structures_b) | BILL_SEQUENCE_ID ile eşleşir |
| `COMPONENT_ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | INVENTORY_ITEM_ID ile eşleşir |
| `COMPONENT_SEQUENCE_ID` | [`BOM_COMPONENTS_B`](#bom_components_b) | COMPONENT_SEQUENCE_ID ile eşleşir |

## BOM_SUBSTITUTE_COMPONENTS

Yerine kullanılabilen bileşenler

> Sorgularda görülen, açıklaması yazılmayan alanlar: `ENFORCE_INT_REQUIREMENTS`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ACD_TYPE` | VARCHAR2 |  | Değişiklik türü (1 ekle, 2 değiştir, 3 çıkar) |
| `COMPONENT_SEQUENCE_ID` | NUMBER |  | Bileşen satırı |
| `SUBSTITUTE_COMPONENT_ID` | NUMBER |  | Yerine kullanılacak stok |
| `SUBSTITUTE_ITEM_QUANTITY` | NUMBER |  | Yerine kullanılacak miktar |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `COMPONENT_SEQUENCE_ID` | [`BOM_COMPONENTS_B`](#bom_components_b) | COMPONENT_SEQUENCE_ID ile eşleşir |
| `SUBSTITUTE_COMPONENT_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | INVENTORY_ITEM_ID ile eşleşir |

## BOM_OPERATIONAL_ROUTINGS

Üretim rotaları

> Sorgularda görülen, açıklaması yazılmayan alanlar: `CFM_ROUTING_FLAG`, `CTP_FLAG`, `MIXED_MODEL_MAP_FLAG`, `ROUTING_COMMENT`, `TOTAL_PRODUCT_CYCLE_TIME`

**Birincil anahtar:** `ROUTING_SEQUENCE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ROUTING_SEQUENCE_ID` | NUMBER |  | Rota |
| `ORGANIZATION_ID` | NUMBER |  | Organizasyon |
| `ALTERNATE_ROUTING_DESIGNATOR` | VARCHAR2 |  | Alternatif rota |
| `ASSEMBLY_ITEM_ID` | NUMBER |  | Ana (üretilen) stok |
| `ROUTING_TYPE` | VARCHAR2 |  | Rota türü |
| `COMMON_ASSEMBLY_ITEM_ID` | NUMBER |  | Ortak ürün ağacının ana stoku |
| `COMPLETION_LOCATOR_ID` | NUMBER |  | Mamul giriş konumu |
| `COMPLETION_SUBINVENTORY` | VARCHAR2 |  | Mamul giriş alt deposu |
| `LINE_ID` | NUMBER |  | Üretim hattı |
| `ORIGINAL_SYSTEM_REFERENCE` | VARCHAR2 |  | Kaynak sistem kaydı |
| `PRIORITY` | NUMBER |  | Öncelik |
| `SERIALIZATION_START_OP` | NUMBER |  | Seri numarası başlama operasyonu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ASSEMBLY_ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | INVENTORY_ITEM_ID ile eşleşir |
| `COMPLETION_LOCATOR_ID` | [`MTL_ITEM_LOCATIONS`](13-stok-tanim.md#mtl_item_locations) | INVENTORY_LOCATION_ID ile eşleşir |

## BOM_OPERATION_SEQUENCES

Rotanın operasyonları

> Sorgularda görülen, açıklaması yazılmayan alanlar: `BACKFLUSH_FLAG`, `CHECK_SKILL`, `CUMULATIVE_YIELD`, `INCLUDE_IN_ROLLUP`, `LABOR_TIME_CALC`, `LABOR_TIME_USER`, `LINE_OP_SEQ_ID`, `MACHINE_TIME_CALC`, `MACHINE_TIME_USER`, `MINIMUM_TRANSFER_QUANTITY`, `NET_PLANNING_PERCENT`, `OPERATION_LEAD_TIME_PERCENT`, `OPTION_DEPENDENT_FLAG`, `PROCESS_OP_SEQ_ID`, `REFERENCE_FLAG`, `REVERSE_CUMULATIVE_YIELD`, `TOTAL_TIME_CALC`, `TOTAL_TIME_USER`, `YIELD`

**Birincil anahtar:** `OPERATION_SEQUENCE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `OPERATION_SEQUENCE_ID` | NUMBER |  | Operasyon kaydı |
| `OPERATION_SEQ_NUM` | NUMBER |  | Operasyon sıra numarası |
| `ROUTING_SEQUENCE_ID` | NUMBER |  | Rota |
| `DEPARTMENT_ID` | NUMBER |  | Departman |
| `DISABLE_DATE` | DATE |  | Devre dışı kalma tarihi |
| `EFFECTIVITY_DATE` | DATE |  | Geçerliliğin başladığı tarih |
| `OPERATION_DESCRIPTION` | VARCHAR2 |  | Operasyon açıklaması |
| `CHANGE_NOTICE` | VARCHAR2 |  | Mühendislik değişiklik numarası |
| `COUNT_POINT_TYPE` | VARCHAR2 |  | Sayım noktası türü |
| `IMPLEMENTATION_DATE` | DATE |  | Uygulanma tarihi |
| `OPERATION_TYPE` | VARCHAR2 |  | Operasyon türü |
| `ORIGINAL_SYSTEM_REFERENCE` | VARCHAR2 |  | Kaynak sistem kaydı |
| `STANDARD_OPERATION_ID` | NUMBER |  | Standart operasyon |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ROUTING_SEQUENCE_ID` | [`BOM_OPERATIONAL_ROUTINGS`](#bom_operational_routings) | ROUTING_SEQUENCE_ID ile eşleşir |
| `DEPARTMENT_ID` | [`BOM_DEPARTMENTS`](#bom_departments) | DEPARTMENT_ID ile eşleşir |
| `STANDARD_OPERATION_ID` | [`BOM_STANDARD_OPERATIONS`](#bom_standard_operations) | STANDARD_OPERATION_ID ile eşleşir |

## BOM_OPERATION_RESOURCES

Rota operasyonunun kaynakları

> Sorgularda görülen, açıklaması yazılmayan alanlar: `PRINCIPLE_FLAG`, `RESOURCE_OFFSET_PERCENT`, `SCHEDULE_FLAG`, `SCHEDULE_SEQ_NUM`, `SETUP_ID`, `SUBSTITUTE_GROUP_NUM`, `USAGE_RATE_OR_AMOUNT_INVERSE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BASIS_TYPE` | VARCHAR2 |  | Esas türü (birim, lot) |
| `RESOURCE_ID` | NUMBER |  | Kaynak (kişi, makine veya işçilik) |
| `RESOURCE_SEQ_NUM` | NUMBER |  | Kaynak sıra numarası |
| `USAGE_RATE_OR_AMOUNT` | NUMBER |  | Kullanım oranı veya tutarı |
| `ACTIVITY_ID` | NUMBER |  | Aktivite |
| `ASSIGNED_UNITS` | NUMBER |  | Atanan birim |
| `AUTOCHARGE_TYPE` | VARCHAR2 |  | Maliyet yükleme şekli |
| `OPERATION_SEQUENCE_ID` | NUMBER |  | Operasyon kaydı |
| `ORIGINAL_SYSTEM_REFERENCE` | VARCHAR2 |  | Kaynak sistem kaydı |
| `STANDARD_RATE_FLAG` | VARCHAR2 |  | Standart ücret mi? |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `RESOURCE_ID` | [`BOM_RESOURCES`](#bom_resources) | RESOURCE_ID ile eşleşir |
| `OPERATION_SEQUENCE_ID` | [`BOM_OPERATION_SEQUENCES`](#bom_operation_sequences) | OPERATION_SEQUENCE_ID ile eşleşir |

## BOM_STANDARD_OPERATIONS

Standart operasyonlar

**Birincil anahtar:** `STANDARD_OPERATION_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `STANDARD_OPERATION_ID` | NUMBER |  | Standart operasyon |
| `OPERATION_CODE` | VARCHAR2 |  | Operasyon kodu |
| `LINE_ID` | NUMBER |  | Üretim hattı |
| `OPERATION_TYPE` | VARCHAR2 |  | Operasyon türü |
| `ORGANIZATION_ID` | NUMBER |  | Organizasyon |
| `OPERATION_DESCRIPTION` | VARCHAR2 |  | Operasyon açıklaması |

## BOM_RESOURCES

Kaynaklar (makine, işçilik)

> Sorgularda görülen, açıklaması yazılmayan alanlar: `RATE_VARIANCE_ACCOUNT`

**Birincil anahtar:** `RESOURCE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `RESOURCE_ID` | NUMBER |  | Kaynak (kişi, makine veya işçilik) |
| `RESOURCE_CODE` | VARCHAR2 |  | Üretim kaynağı kodu |
| `UNIT_OF_MEASURE` | VARCHAR2 |  | Ölçü birimi |
| `COST_ELEMENT_ID` | NUMBER |  | Maliyet unsuru kimliği |
| `DESCRIPTION` | VARCHAR2 |  | Açıklama |
| `ORGANIZATION_ID` | NUMBER |  | Organizasyon |
| `ALLOW_COSTS_FLAG` | VARCHAR2 |  | Maliyet girilebilir mi? |
| `DISABLE_DATE` | DATE |  | Devre dışı kalma tarihi |
| `PURCHASE_ITEM_ID` | NUMBER |  | Satın alınan stok |
| `RESOURCE_TYPE` | VARCHAR2 |  | Kaynak türü |
| `ABSORPTION_ACCOUNT` | NUMBER |  | Genel gider dağıtım hesabı |
| `DEFAULT_ACTIVITY_ID` | NUMBER |  | Varsayılan aktivite |
| `DEFAULT_BASIS_TYPE` | VARCHAR2 |  | Varsayılan esas türü |
| `AUTOCHARGE_TYPE` | VARCHAR2 |  | Maliyet yükleme şekli |
| `FUNCTIONAL_CURRENCY_FLAG` | VARCHAR2 |  | Defter para birimiyle mi? |
| `COST_CODE_TYPE` | VARCHAR2 |  | Maliyet kodu türü |
| `STANDARD_RATE_FLAG` | VARCHAR2 |  | Standart ücret mi? |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `COST_ELEMENT_ID` | [`CST_COST_ELEMENTS`](15-maliyet.md#cst_cost_elements) | COST_ELEMENT_ID ile eşleşir |

## BOM_DEPARTMENTS

Üretim departmanları

**Birincil anahtar:** `DEPARTMENT_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DEPARTMENT_ID` | NUMBER |  | Departman |
| `DEPARTMENT_CODE` | VARCHAR2 |  | Departman kodu |
| `DESCRIPTION` | VARCHAR2 |  | Açıklama |
| `ORGANIZATION_ID` | NUMBER |  | Organizasyon |
| `DEPARTMENT_CLASS_CODE` | VARCHAR2 |  | Departman sınıfı |
| `DISABLE_DATE` | DATE |  | Devre dışı kalma tarihi |

## BOM_DEPARTMENT_RESOURCES

Departmanın kaynakları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DEPARTMENT_ID` | NUMBER |  | Departman |
| `RESOURCE_ID` | NUMBER |  | Kaynak (kişi, makine veya işçilik) |
| `AVAILABLE_24_HOURS_FLAG` | VARCHAR2 |  | 24 saat çalışır mı? |
| `CAPACITY_UNITS` | NUMBER |  | Kapasite birimi sayısı * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `DEPARTMENT_ID` | [`BOM_DEPARTMENTS`](#bom_departments) | DEPARTMENT_ID ile eşleşir |
| `RESOURCE_ID` | [`BOM_RESOURCES`](#bom_resources) | RESOURCE_ID ile eşleşir |

## BOM_CALENDAR_DATES

Üretim takvimi günleri

> Sorgularda görülen, açıklaması yazılmayan alanlar: `ORGANIZATION`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CALENDAR_CODE` | VARCHAR2 |  | Takvim kodu |
| `CALENDAR_DATE` | DATE |  | Takvim tarihi |
| `EXCEPTION_SET_ID` | NUMBER |  | İstisna takvimi |
| `NEXT_SEQ_NUM` | NUMBER |  | Sonraki sıra numarası |
| `SEQ_NUM` | NUMBER |  | Sıra no |
| `PRIOR_SEQ_NUM` | NUMBER |  | Önceki iş günü sırası |

## ENG_REVISED_ITEMS

Mühendislik değişikliğindeki stoklar

> Sorgularda görülen, açıklaması yazılmayan alanlar: `DESCRIPTIVE_TEXT`, `EARLY_SCHEDULE_DATE`, `MRP_ACTIVE`, `NEW_ROUTING_REVISION`, `UPDATE_WIP`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DISPOSITION_TYPE` | VARCHAR2 |  | Eldeki stokun kullanım kararı |
| `IMPLEMENTATION_DATE` | DATE |  | Uygulanma tarihi |
| `NEW_ITEM_REVISION` | VARCHAR2 |  | Yeni stok revizyonu |
| `ORGANIZATION_ID` | NUMBER |  | Organizasyon |
| `REVISED_ITEM_ID` | NUMBER |  | Değişen stok |
| `REVISED_ITEM_SEQUENCE_ID` | NUMBER |  | Değişen stok kaydı |
| `SCHEDULED_DATE` | DATE |  | Planlanan yürürlük tarihi |
| `STATUS_TYPE` | VARCHAR2 |  | Değişiklik satırının durumu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `REVISED_ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | INVENTORY_ITEM_ID ile eşleşir |

## ENG_ENGINEERING_CHANGES

Mühendislik değişiklikleri (ECO)

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `APPROVAL_STATUS_TYPE` | VARCHAR2 |  | Onay durumu kodu |
| `CHANGE_NOTICE` | VARCHAR2 |  | Mühendislik değişiklik numarası |
| `CHANGE_ORDER_TYPE_ID` | NUMBER |  | Değişiklik türü |
| `DESCRIPTION` | VARCHAR2 |  | Açıklama |
| `ESTIMATED_ENG_COST` | NUMBER |  | Tahmini mühendislik maliyeti |
| `ESTIMATED_MFG_COST` | NUMBER |  | Tahmini üretim maliyeti |
| `ORGANIZATION_ID` | NUMBER |  | Organizasyon |
| `PRIORITY_CODE` | VARCHAR2 |  | Öncelik kodu |
| `REASON_CODE` | VARCHAR2 |  | Neden kodu |
| `REQUESTOR_ID` | NUMBER |  | Talep eden |
| `RESPONSIBLE_ORGANIZATION_ID` | NUMBER |  | Sorumlu departman |
| `STATUS_TYPE` | VARCHAR2 |  | Değişikliğin durumu |

## QA_PLANS

Kalite toplama planları

**Birincil anahtar:** `PLAN_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PLAN_ID` | NUMBER |  | Plan |
| `NAME` | VARCHAR2 |  | Ad |
| `DESCRIPTION` | VARCHAR2 |  | Açıklama |
| `ORGANIZATION_ID` | NUMBER |  | Organizasyon |
| `PLAN_TYPE_CODE` | VARCHAR2 |  | Plan türü |
| `EFFECTIVE_FROM` | DATE |  | Yürürlük başlangıcı |
| `EFFECTIVE_TO` | DATE |  | Yürürlük bitişi |

## QA_RESULTS

Kalite sonuçları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `OCCURRENCE` | NUMBER |  | Oluşum numarası |
| `PLAN_ID` | NUMBER |  | Plan |
| `COLLECTION_ID` | NUMBER |  | Kalite toplaması |
| `ORGANIZATION_ID` | NUMBER |  | Organizasyon |
| `ITEM_ID` | NUMBER |  | Stok (kimlik) * |
| `LOT_NUMBER` | VARCHAR2 |  | Parti (lot) numarası * |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PLAN_ID` | [`QA_PLANS`](#qa_plans) | PLAN_ID ile eşleşir |
| `ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | INVENTORY_ITEM_ID ile eşleşir |

## QA_CHARS

Kalite ölçüm öğeleri

> Sorgularda görülen, açıklaması yazılmayan alanlar: `SQL_VALIDATION_STRING`

**Birincil anahtar:** `CHAR_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CHAR_ID` | NUMBER |  | Kalite öğesi |
| `NAME` | VARCHAR2 |  | Ad |
| `DATATYPE` | VARCHAR2 |  | Veri türü |
| `CHAR_CONTEXT_FLAG` | VARCHAR2 |  | Bağlam mı? |
| `CHAR_TYPE_CODE` | VARCHAR2 |  | Kalite öğesi türü |
| `UOM_CODE` | VARCHAR2 |  | Birim kodu |
| `DATA_ENTRY_HINT` | VARCHAR2 |  | Giriş ipucu |
| `DECIMAL_PRECISION` | NUMBER |  | Ondalık basamak |
| `DEFAULT_VALUE` | VARCHAR2 |  | Varsayılan değer |
| `DISPLAY_LENGTH` | NUMBER |  | Görünen uzunluk |
| `PROMPT` | VARCHAR2 |  | Ekrandaki etiket |

## QA_SPECS

Kalite belirtimleri

**Birincil anahtar:** `SPEC_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SPEC_ID` | NUMBER |  | Belirtim * |
| `SPEC_NAME` | VARCHAR2 |  | Belirtim adı * |
| `ORGANIZATION_ID` | NUMBER |  | Organizasyon * |
| `ITEM_ID` | NUMBER |  | Stok (kimlik) * |
| `ITEM_REVISION` | VARCHAR2 |  | Stok revizyonu * |
| `VENDOR_ID` | NUMBER |  | Tedarikçi * |
| `CUSTOMER_ID` | NUMBER |  | Müşteri kimliği * |
| `EFFECTIVE_FROM` | DATE |  | Yürürlük başlangıcı * |
| `EFFECTIVE_TO` | DATE |  | Yürürlük bitişi * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | INVENTORY_ITEM_ID ile eşleşir |
| `VENDOR_ID` | [`AP_SUPPLIERS`](04-tedarikci.md#ap_suppliers) | VENDOR_ID ile eşleşir |
| `CUSTOMER_ID` | [`HZ_CUST_ACCOUNTS`](06-musteri.md#hz_cust_accounts) | CUST_ACCOUNT_ID ile eşleşir |

## EAM_PM_SCHEDULINGS

Bakım planları (eAM)

> Sorgularda görülen, açıklaması yazılmayan alanlar: `ACTIVITY_ASSOCIATION_ID`, `AUTO_INSTANTIATION_FLAG`, `DEFAULT_IMPLEMENT`, `FROM_EFFECTIVE_DATE`, `GENERATE_WO_STATUS`, `INCLUDE_MANUAL`, `NON_SCHEDULED_FLAG`, `RESCHEDULING_POINT`, `SCHEDULING_METHOD_CODE`, `SET_NAME_ID`, `TMPL_FLAG`, `TO_EFFECTIVE_DATE`, `WHICHEVER_FIRST`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `NAME` | VARCHAR2 |  | Ad |
| `DAY_TOLERANCE` | NUMBER |  | Gün toleransı |
| `LEAD_TIME` | NUMBER |  | Ön süre (gün) |
| `PM_SCHEDULE_ID` | NUMBER |  | Bakım planı |
| `TYPE_CODE` | VARCHAR2 |  | Tür kodu |

## WIP_EAM_WORK_REQUESTS

Bakım talepleri (eAM)

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `WORK_REQUEST_ID` | NUMBER |  | Bakım talebi * |
| `WORK_REQUEST_NUMBER` | VARCHAR2 |  | Bakım talebi numarası * |
| `ASSET_NUMBER` | VARCHAR2 |  | Varlık numarası * |
| `ORGANIZATION_ID` | NUMBER |  | Organizasyon * |
| `WORK_REQUEST_STATUS_ID` | NUMBER |  | Bakım talebi durumu * |
| `WORK_REQUEST_TYPE_ID` | NUMBER |  | Bakım talebi türü * |
| `WORK_REQUEST_OWNING_DEPT` | VARCHAR2 |  | Talebin gittiği departman * |
| `WIP_ENTITY_ID` | NUMBER |  | İş emri * |
| `DESCRIPTION` | VARCHAR2 |  | Açıklama * |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `WIP_ENTITY_ID` | [`WIP_ENTITIES`](#wip_entities) | WIP_ENTITY_ID ile eşleşir |
