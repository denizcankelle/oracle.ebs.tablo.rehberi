# Projeler (PA) Modülü

[← Ana sayfa](../README.md) · 28 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`PA_PROJECTS_ALL`](#pa_projects_all) | Projeler | 21 |
| [`PA_TASKS`](#pa_tasks) | Proje görevleri | 19 |
| [`PA_PROJECT_TYPES_ALL`](#pa_project_types_all) | Proje türleri | 9 |
| [`PA_PROJECT_STATUSES`](#pa_project_statuses) | Proje ve belge durumları | 4 |
| [`PA_PROJECT_CUSTOMERS`](#pa_project_customers) | Projenin müşterileri | 9 |
| [`PA_PROJECT_PLAYERS`](#pa_project_players) | Projenin ekibi | 5 |
| [`PA_PROJECT_PARTIES`](#pa_project_parties) | Projenin tarafları ve rolleri | 9 |
| [`PA_PROJECT_CLASSES`](#pa_project_classes) | Proje sınıflamaları | 11 |
| [`PA_EXPENDITURES_ALL`](#pa_expenditures_all) | Harcama başlıkları | 11 |
| [`PA_EXPENDITURE_ITEMS_ALL`](#pa_expenditure_items_all) | Harcama kalemleri | 26 |
| [`PA_EXPENDITURE_TYPES`](#pa_expenditure_types) | Harcama türleri | 10 |
| [`PA_EXPENDITURE_CATEGORIES`](#pa_expenditure_categories) | Harcama kategorileri | 4 |
| [`PA_COST_DISTRIBUTION_LINES_ALL`](#pa_cost_distribution_lines_all) | Harcama maliyet dağıtımları | 13 |
| [`PA_TRANSACTION_SOURCES`](#pa_transaction_sources) | Hareket kaynakları | 9 |
| [`PA_TRANSACTION_INTERFACE_ALL`](#pa_transaction_interface_all) | Proje hareketi aktarım tablosu | 13 |
| [`PA_BUDGET_VERSIONS`](#pa_budget_versions) | Proje bütçe sürümleri | 17 |
| [`PA_BUDGET_LINES`](#pa_budget_lines) | Proje bütçe satırları | 13 |
| [`PA_BUDGET_TYPES`](#pa_budget_types) | Bütçe türleri | 4 |
| [`PA_RESOURCE_ASSIGNMENTS`](#pa_resource_assignments) | Bütçedeki kaynak atamaları | 6 |
| [`PA_AGREEMENTS_ALL`](#pa_agreements_all) | Proje sözleşmeleri | 8 |
| [`PA_PROJECT_FUNDINGS`](#pa_project_fundings) | Proje finansmanı | 8 |
| [`PA_EVENTS`](#pa_events) | Proje olayları (hakediş, gelir) | 13 |
| [`PA_DRAFT_INVOICES_ALL`](#pa_draft_invoices_all) | Taslak proje faturaları | 20 |
| [`PA_DRAFT_INVOICE_ITEMS`](#pa_draft_invoice_items) | Taslak faturanın satırları | 10 |
| [`PA_DRAFT_REVENUES_ALL`](#pa_draft_revenues_all) | Taslak proje gelirleri | 15 |
| [`PA_CUST_REV_DIST_LINES_ALL`](#pa_cust_rev_dist_lines_all) | Gelir dağıtım satırları | 7 |
| [`PA_PROJECT_ASSETS_ALL`](#pa_project_assets_all) | Projeden oluşan varlıklar | 10 |
| [`PA_PERIODS_ALL`](#pa_periods_all) | Proje dönemleri | 6 |

## PA_PROJECTS_ALL

Projeler

> Bütün faaliyet birimlerini birlikte tutar: `ORG_ID` süzgeci yazın.

> Sorgularda görülen, açıklaması yazılmayan alanlar: `ENABLE_TOP_TASK_CUSTOMER_FLAG`, `OUTPUT_TAX_CODE`, `PROJFUNC_CURRENCY_CODE`

**Birincil anahtar:** `PROJECT_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PROJECT_ID` | NUMBER |  | Proje |
| `NAME` | VARCHAR2 |  | Ad |
| `ORG_ID` | NUMBER |  | Faaliyet birimi (org_id) |
| `PROJECT_STATUS_CODE` | VARCHAR2 |  | Proje durumu |
| `CARRYING_OUT_ORGANIZATION_ID` | NUMBER |  | Projeyi yürüten kuruluş |
| `PROJECT_TYPE` | VARCHAR2 |  | Proje türü |
| `COMPLETION_DATE` | DATE |  | Tamamlanma tarihi |
| `START_DATE` | DATE |  | Başlangıç tarihi |
| `DISTRIBUTION_RULE` | VARCHAR2 |  | Dağıtım kuralı |
| `CREATED_FROM_PROJECT_ID` | NUMBER |  | Kaynak proje şablonu |
| `PROJECT_NUMBER` | VARCHAR2 |  | Proje numarası |
| `DESCRIPTION` | VARCHAR2 |  | Açıklama |
| `COST_IND_RATE_SCH_ID` | NUMBER |  | Maliyet genel gider oranı planı |
| `PROJECT_CURRENCY_CODE` | VARCHAR2 |  | Proje para birimi |
| `TEMPLATE_FLAG` | VARCHAR2 |  | Şablon mu? |
| `LONG_NAME` | VARCHAR2 |  | Uzun ad |
| `SEGMENT1` | VARCHAR2 |  | Projenin numarası |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |
| `LAST_UPDATED_BY` | NUMBER |  | Son değiştiren kullanıcı |
| `LAST_UPDATE_DATE` | DATE |  | Son değişiklik tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | ORGANIZATION_ID ile eşleşir |
| `PROJECT_STATUS_CODE` | [`PA_PROJECT_STATUSES`](#pa_project_statuses) | PROJECT_STATUS_CODE ile eşleşir |
| `PROJECT_CURRENCY_CODE` | [`FND_CURRENCIES`](21-kurulus.md#fnd_currencies) | CURRENCY_CODE ile eşleşir |

## PA_TASKS

Proje görevleri

> Sorgularda görülen, açıklaması yazılmayan alanlar: `LABOR_SCH_TYPE`, `NON_LABOR_SCH_TYPE`, `READY_TO_BILL_FLAG`, `READY_TO_DISTRIBUTE_FLAG`, `TASK_MANAGER_PERSON_ID`

**Birincil anahtar:** `TASK_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `TASK_ID` | NUMBER |  | Görev |
| `TASK_NUMBER` | VARCHAR2 |  | Görev numarası |
| `TASK_NAME` | VARCHAR2 |  | Görev adı |
| `PROJECT_ID` | NUMBER |  | Proje |
| `COMPLETION_DATE` | DATE |  | Tamamlanma tarihi |
| `START_DATE` | DATE |  | Başlangıç tarihi |
| `CARRYING_OUT_ORGANIZATION_ID` | NUMBER |  | Projeyi yürüten kuruluş |
| `CHARGEABLE_FLAG` | VARCHAR2 |  | Harcama yapılabilir mi? |
| `PARENT_TASK_ID` | NUMBER |  | Üst görev |
| `SERVICE_TYPE_CODE` | VARCHAR2 |  | Hizmet türü |
| `BILLABLE_FLAG` | VARCHAR2 |  | Faturalanabilir mi? |
| `COST_IND_RATE_SCH_ID` | NUMBER |  | Maliyet genel gider oranı planı |
| `CUSTOMER_ID` | NUMBER |  | Müşteri kimliği |
| `DESCRIPTION` | VARCHAR2 |  | Açıklama |
| `TOP_TASK_ID` | NUMBER |  | Üst düzey görev |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |
| `LAST_UPDATED_BY` | NUMBER |  | Son değiştiren kullanıcı |
| `LAST_UPDATE_DATE` | DATE |  | Son değişiklik tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PROJECT_ID` | [`PA_PROJECTS_ALL`](#pa_projects_all) | PROJECT_ID ile eşleşir |
| `PARENT_TASK_ID` | [`PA_TASKS`](#pa_tasks) | TASK_ID ile eşleşir (aynı tablo) |
| `CUSTOMER_ID` | [`HZ_CUST_ACCOUNTS`](06-musteri.md#hz_cust_accounts) | CUST_ACCOUNT_ID ile eşleşir |
| `TOP_TASK_ID` | [`PA_TASKS`](#pa_tasks) | TASK_ID ile eşleşir (aynı tablo) |

## PA_PROJECT_TYPES_ALL

Proje türleri

> Bütün faaliyet birimlerini birlikte tutar: `ORG_ID` süzgeci yazın.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PROJECT_TYPE` | VARCHAR2 |  | Proje türü |
| `ORG_ID` | NUMBER |  | Faaliyet birimi (org_id) |
| `PROJECT_TYPE_CLASS_CODE` | VARCHAR2 |  | Proje türü sınıfı (dolaylı, sermaye, sözleşme) |
| `BURDEN_COST_FLAG` | VARCHAR2 |  | Genel gider yüklenir mi? * |
| `END_DATE_ACTIVE` | DATE |  | Etkinliğin bitiş tarihi * |
| `SERVICE_TYPE_CODE` | VARCHAR2 |  | Hizmet türü * |
| `START_DATE_ACTIVE` | DATE |  | Etkinliğin başlangıç tarihi * |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | ORGANIZATION_ID ile eşleşir |

## PA_PROJECT_STATUSES

Proje ve belge durumları

**Birincil anahtar:** `PROJECT_STATUS_CODE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PROJECT_STATUS_CODE` | VARCHAR2 |  | Proje durumu |
| `PROJECT_STATUS_NAME` | VARCHAR2 |  | Proje durumu adı |
| `PROJECT_SYSTEM_STATUS_CODE` | VARCHAR2 |  | Projenin sistem durumu |
| `STATUS_TYPE` | VARCHAR2 |  | Durum türü * |

## PA_PROJECT_CUSTOMERS

Projenin müşterileri

> Sorgularda görülen, açıklaması yazılmayan alanlar: `DEFAULT_TOP_TASK_CUST_FLAG`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CUSTOMER_ID` | NUMBER |  | Müşteri kimliği |
| `PROJECT_ID` | NUMBER |  | Proje |
| `PROJECT_RELATIONSHIP_CODE` | VARCHAR2 |  | Müşterinin projedeki ilişkisi |
| `BILL_TO_ADDRESS_ID` | NUMBER |  | Fatura adresi * |
| `CUSTOMER_BILL_SPLIT` | NUMBER |  | Müşterinin fatura payı (yüzde) * |
| `RECEIVER_TASK_ID` | NUMBER |  | Alıcı görev * |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |
| `LAST_UPDATED_BY` | NUMBER |  | Son değiştiren kullanıcı |
| `LAST_UPDATE_DATE` | DATE |  | Son değişiklik tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CUSTOMER_ID` | [`HZ_CUST_ACCOUNTS`](06-musteri.md#hz_cust_accounts) | CUST_ACCOUNT_ID ile eşleşir |
| `PROJECT_ID` | [`PA_PROJECTS_ALL`](#pa_projects_all) | PROJECT_ID ile eşleşir |

## PA_PROJECT_PLAYERS

Projenin ekibi

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `END_DATE_ACTIVE` | DATE |  | Etkinliğin bitiş tarihi |
| `PERSON_ID` | NUMBER |  | Kişi |
| `PROJECT_ID` | NUMBER |  | Proje |
| `PROJECT_ROLE_TYPE` | VARCHAR2 |  | Projedeki rol |
| `START_DATE_ACTIVE` | DATE |  | Etkinliğin başlangıç tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PERSON_ID` | [`PER_ALL_PEOPLE_F`](20-insan-kaynaklari.md#per_all_people_f) | PERSON_ID ile eşleşir |
| `PROJECT_ID` | [`PA_PROJECTS_ALL`](#pa_projects_all) | PROJECT_ID ile eşleşir |

## PA_PROJECT_PARTIES

Projenin tarafları ve rolleri

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `RESOURCE_SOURCE_ID` | NUMBER |  | Kaynağın bağlı olduğu kayıt |
| `END_DATE_ACTIVE` | DATE |  | Etkinliğin bitiş tarihi * |
| `OBJECT_ID` | NUMBER |  | Nesne kimliği * |
| `PROJECT_ROLE_ID` | NUMBER |  | Projedeki rol kaydı * |
| `START_DATE_ACTIVE` | DATE |  | Etkinliğin başlangıç tarihi * |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |
| `LAST_UPDATED_BY` | NUMBER |  | Son değiştiren kullanıcı |
| `LAST_UPDATE_DATE` | DATE |  | Son değişiklik tarihi |

## PA_PROJECT_CLASSES

Proje sınıflamaları

> Sorgularda görülen, açıklaması yazılmayan alanlar: `CODE_PERCENTAGE`, `RECORD_VERSION_NUMBER`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CLASS_CATEGORY` | VARCHAR2 |  | Sınıf kategorisi |
| `CLASS_CODE` | VARCHAR2 |  | Sınıf kodu |
| `PROJECT_ID` | NUMBER |  | Proje |
| `ATTRIBUTE_CATEGORY` | VARCHAR2 |  | Açıklayıcı alan bağlamı * |
| `OBJECT_ID` | NUMBER |  | Nesne kimliği * |
| `OBJECT_TYPE` | VARCHAR2 |  | Nesne türü * |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |
| `LAST_UPDATED_BY` | NUMBER |  | Son değiştiren kullanıcı |
| `LAST_UPDATE_DATE` | DATE |  | Son değişiklik tarihi |
| `LAST_UPDATE_LOGIN` | NUMBER |  | Son değişiklik oturumu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PROJECT_ID` | [`PA_PROJECTS_ALL`](#pa_projects_all) | PROJECT_ID ile eşleşir |

## PA_EXPENDITURES_ALL

Harcama başlıkları

> Bütün faaliyet birimlerini birlikte tutar: `ORG_ID` süzgeci yazın.

**Birincil anahtar:** `EXPENDITURE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `EXPENDITURE_ID` | NUMBER |  | Harcama |
| `INCURRED_BY_PERSON_ID` | NUMBER |  | Harcamayı yapan kişi |
| `EXPENDITURE_GROUP` | VARCHAR2 |  | Harcama grubu |
| `EXPENDITURE_CLASS_CODE` | VARCHAR2 |  | Harcama sınıfı |
| `EXPENDITURE_STATUS_CODE` | VARCHAR2 |  | Harcama durumu |
| `EXPENDITURE_ENDING_DATE` | DATE |  | Harcama dönemi sonu |
| `INCURRED_BY_ORGANIZATION_ID` | NUMBER |  | Harcamanın ait olduğu kuruluş |
| `ORG_ID` | NUMBER |  | Faaliyet birimi (org_id) |
| `REQUEST_ID` | NUMBER |  | Eşzamanlı istek |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | ORGANIZATION_ID ile eşleşir |

## PA_EXPENDITURE_ITEMS_ALL

Harcama kalemleri

> Bütün faaliyet birimlerini birlikte tutar: `ORG_ID` süzgeci yazın.

> Sorgularda görülen, açıklaması yazılmayan alanlar: `ACCT_CURRENCY_CODE`, `ADJUSTED_EXPENDITURE_ITEM_ID`, `BILL_RATE`, `CAPITAL_EVENT_ID`, `COST_DISTRIBUTED_FLAG`, `COST_DIST_REJECTION_CODE`, `DENOM_CURRENCY_CODE`, `DENOM_RAW_COST`, `NET_ZERO_ADJUSTMENT_FLAG`, `OVERRIDE_TO_ORGANIZATION_ID`, `PROJECT_RAW_COST`, `RAW_COST_RATE`, `REVENUE_HOLD_FLAG`, `TRANSFERRED_FROM_EXP_ITEM_ID`

**Birincil anahtar:** `EXPENDITURE_ITEM_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `EXPENDITURE_ITEM_ID` | NUMBER |  | Harcama kalemi |
| `PROJECT_ID` | NUMBER |  | Proje |
| `EXPENDITURE_TYPE` | VARCHAR2 |  | Harcama türü |
| `TASK_ID` | NUMBER |  | Görev |
| `QUANTITY` | NUMBER |  | Miktar |
| `EXPENDITURE_ID` | NUMBER |  | Harcama |
| `EXPENDITURE_ITEM_DATE` | DATE |  | Harcama tarihi |
| `TRANSACTION_SOURCE` | VARCHAR2 |  | Hareketin kaynağı |
| `SYSTEM_LINKAGE_FUNCTION` | VARCHAR2 |  | Harcama işlevi |
| `RAW_COST` | NUMBER |  | Ham maliyet |
| `ORG_ID` | NUMBER |  | Faaliyet birimi (org_id) |
| `ORIG_TRANSACTION_REFERENCE` | VARCHAR2 |  | Kaynak hareket referansı |
| `DOCUMENT_HEADER_ID` | NUMBER |  | Belge başlığı |
| `BILLABLE_FLAG` | VARCHAR2 |  | Faturalanabilir mi? |
| `BURDEN_COST` | NUMBER |  | Genel gider yükü |
| `DOCUMENT_DISTRIBUTION_ID` | NUMBER |  | Belge dağıtımı |
| `ORGANIZATION_ID` | NUMBER |  | Organizasyon |
| `REQUEST_ID` | NUMBER |  | Eşzamanlı istek |
| `UNIT_OF_MEASURE` | VARCHAR2 |  | Ölçü birimi |
| `ATTRIBUTE_CATEGORY` | VARCHAR2 |  | Açıklayıcı alan bağlamı * |
| `BILL_HOLD_FLAG` | VARCHAR2 |  | Fatura engeli var mı? * |
| `INVENTORY_ITEM_ID` | NUMBER |  | Stok kimliği * |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |
| `LAST_UPDATED_BY` | NUMBER |  | Son değiştiren kullanıcı |
| `LAST_UPDATE_DATE` | DATE |  | Son değişiklik tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PROJECT_ID` | [`PA_PROJECTS_ALL`](#pa_projects_all) | PROJECT_ID ile eşleşir |
| `EXPENDITURE_TYPE` | [`PA_EXPENDITURE_TYPES`](#pa_expenditure_types) | EXPENDITURE_TYPE ile eşleşir |
| `TASK_ID` | [`PA_TASKS`](#pa_tasks) | TASK_ID ile eşleşir |
| `EXPENDITURE_ID` | [`PA_EXPENDITURES_ALL`](#pa_expenditures_all) | EXPENDITURE_ID ile eşleşir |
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | ORGANIZATION_ID ile eşleşir |
| `INVENTORY_ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | INVENTORY_ITEM_ID ile eşleşir |

## PA_EXPENDITURE_TYPES

Harcama türleri

> Sorgularda görülen, açıklaması yazılmayan alanlar: `REVENUE_CATEGORY_CODE`

**Birincil anahtar:** `EXPENDITURE_TYPE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `EXPENDITURE_TYPE` | VARCHAR2 |  | Harcama türü |
| `EXPENDITURE_CATEGORY` | VARCHAR2 |  | Harcama kategorisi |
| `DESCRIPTION` | VARCHAR2 |  | Açıklama |
| `UNIT_OF_MEASURE` | VARCHAR2 |  | Ölçü birimi |
| `END_DATE_ACTIVE` | DATE |  | Etkinliğin bitiş tarihi |
| `START_DATE_ACTIVE` | DATE |  | Etkinliğin başlangıç tarihi |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |
| `LAST_UPDATED_BY` | NUMBER |  | Son değiştiren kullanıcı |
| `LAST_UPDATE_DATE` | DATE |  | Son değişiklik tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `EXPENDITURE_CATEGORY` | [`PA_EXPENDITURE_CATEGORIES`](#pa_expenditure_categories) | EXPENDITURE_CATEGORY ile eşleşir |

## PA_EXPENDITURE_CATEGORIES

Harcama kategorileri

**Birincil anahtar:** `EXPENDITURE_CATEGORY`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `EXPENDITURE_CATEGORY` | VARCHAR2 |  | Harcama kategorisi * |
| `DESCRIPTION` | VARCHAR2 |  | Açıklama * |
| `START_DATE_ACTIVE` | DATE |  | Etkinliğin başlangıç tarihi * |
| `END_DATE_ACTIVE` | DATE |  | Etkinliğin bitiş tarihi * |

## PA_COST_DISTRIBUTION_LINES_ALL

Harcama maliyet dağıtımları

> Sorgularda görülen, açıklaması yazılmayan alanlar: `ACCT_BURDENED_COST`, `CR_CODE_COMBINATION_ID`, `PA_PERIOD_NAME`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `EXPENDITURE_ITEM_ID` | NUMBER |  | Harcama kalemi |
| `AMOUNT` | NUMBER |  | Tutar |
| `DR_CODE_COMBINATION_ID` | NUMBER |  | Borçlandırılan hesap |
| `LINE_TYPE` | VARCHAR2 |  | Satır türü |
| `TRANSFER_STATUS_CODE` | VARCHAR2 |  | Aktarma durumu |
| `BURDENED_COST` | NUMBER |  | Yüklenmiş maliyet |
| `GL_DATE` | DATE |  | Muhasebe (GL) tarihi |
| `LINE_NUM` | NUMBER |  | Satır numarası |
| `TRANSFERRED_DATE` | DATE |  | Aktarıldığı tarih |
| `REQUEST_ID` | NUMBER |  | Eşzamanlı istek * |
| `TRANSFER_REJECTION_REASON` | VARCHAR2 |  | Aktarım ret nedeni * |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `EXPENDITURE_ITEM_ID` | [`PA_EXPENDITURE_ITEMS_ALL`](#pa_expenditure_items_all) | EXPENDITURE_ITEM_ID ile eşleşir |

## PA_TRANSACTION_SOURCES

Hareket kaynakları

> Sorgularda görülen, açıklaması yazılmayan alanlar: `ALLOW_ADJUSTMENTS_FLAG`, `ALLOW_DUPLICATE_REFERENCE_FLAG`, `CC_PROCESS_FLAG`, `PURGEABLE_FLAG`, `SKIP_TC_VALIDATION_FLAG`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `TRANSACTION_SOURCE` | VARCHAR2 |  | Hareketin kaynağı |
| `USER_TRANSACTION_SOURCE` | VARCHAR2 |  | Hareket kaynağı adı |
| `BATCH_SIZE` | NUMBER |  | Parti büyüklüğü |
| `GL_ACCOUNTED_FLAG` | VARCHAR2 |  | Muhasebeleşti mi? |
| `MODIFY_INTERFACE_FLAG` | VARCHAR2 |  | Aktarım kaydı değiştirilebilir mi? |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |
| `LAST_UPDATED_BY` | NUMBER |  | Son değiştiren kullanıcı |
| `LAST_UPDATE_DATE` | DATE |  | Son değişiklik tarihi |

## PA_TRANSACTION_INTERFACE_ALL

Proje hareketi aktarım tablosu

> Bütün faaliyet birimlerini birlikte tutar: `ORG_ID` süzgeci yazın.

> Sorgularda görülen, açıklaması yazılmayan alanlar: `ACCT_RAW_COST`, `EXPENDITURE_COMMENT`, `TRANSACTION_REJECTION_CODE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `EXPENDITURE_ITEM_DATE` | DATE |  | Harcama tarihi |
| `TRANSACTION_SOURCE` | VARCHAR2 |  | Hareketin kaynağı |
| `BATCH_NAME` | VARCHAR2 |  | Toplu iş adı |
| `EXPENDITURE_TYPE` | VARCHAR2 |  | Harcama türü |
| `ORG_ID` | NUMBER |  | Faaliyet birimi (org_id) |
| `ORIG_TRANSACTION_REFERENCE` | VARCHAR2 |  | Kaynak hareket referansı |
| `PROJECT_NUMBER` | VARCHAR2 |  | Proje numarası |
| `TASK_NUMBER` | VARCHAR2 |  | Görev numarası |
| `TRANSACTION_STATUS_CODE` | VARCHAR2 |  | Hareket durumu |
| `EXPENDITURE_ID` | NUMBER |  | Harcama * |
| `RAW_COST` | NUMBER |  | Ham maliyet * |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `EXPENDITURE_TYPE` | [`PA_EXPENDITURE_TYPES`](#pa_expenditure_types) | EXPENDITURE_TYPE ile eşleşir |
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | ORGANIZATION_ID ile eşleşir |
| `EXPENDITURE_ID` | [`PA_EXPENDITURES_ALL`](#pa_expenditures_all) | EXPENDITURE_ID ile eşleşir |

## PA_BUDGET_VERSIONS

Proje bütçe sürümleri

> Sorgularda görülen, açıklaması yazılmayan alanlar: `BASELINED_DATE`, `CURRENT_ORIGINAL_FLAG`, `FIN_PLAN_TYPE_ID`, `FIRST_BUDGET_PERIOD`, `ORIGINAL_FLAG`, `RESOURCE_LIST_ID`, `WF_STATUS_CODE`, `WP_VERSION_FLAG`

**Birincil anahtar:** `BUDGET_VERSION_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BUDGET_VERSION_ID` | NUMBER |  | Bütçe sürümü |
| `PROJECT_ID` | NUMBER |  | Proje |
| `BUDGET_STATUS_CODE` | VARCHAR2 |  | Bütçe durumu |
| `BUDGET_TYPE_CODE` | VARCHAR2 |  | Bütçe türü kodu |
| `BUDGET_ENTRY_METHOD_CODE` | VARCHAR2 |  | Bütçe giriş yöntemi |
| `BURDENED_COST` | NUMBER |  | Yüklenmiş maliyet |
| `CHANGE_REASON_CODE` | VARCHAR2 |  | Değişiklik nedeni |
| `CURRENT_FLAG` | VARCHAR2 |  | Güncel kayıt mı? |
| `DESCRIPTION` | VARCHAR2 |  | Açıklama |
| `VERSION_NAME` | VARCHAR2 |  | Sürüm adı |
| `VERSION_NUMBER` | NUMBER |  | Sürüm numarası |
| `REVENUE` | NUMBER |  | Gelir |
| `PM_PRODUCT_CODE` | VARCHAR2 |  | Kaynak ürün kodu * |
| `RAW_COST` | NUMBER |  | Ham maliyet * |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |
| `LAST_UPDATE_DATE` | DATE |  | Son değişiklik tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PROJECT_ID` | [`PA_PROJECTS_ALL`](#pa_projects_all) | PROJECT_ID ile eşleşir |
| `BUDGET_TYPE_CODE` | [`PA_BUDGET_TYPES`](#pa_budget_types) | BUDGET_TYPE_CODE ile eşleşir |

## PA_BUDGET_LINES

Proje bütçe satırları

> Sorgularda görülen, açıklaması yazılmayan alanlar: `BUDGET_LINE_ID`, `BURDEN_COST_RATE`, `BURDEN_COST_RATE_OVERRIDE`, `PROJECT_COST_EXCHANGE_RATE`, `PROJECT_COST_RATE_DATE`, `PROJECT_COST_RATE_DATE_TYPE`, `PROJECT_COST_RATE_TYPE`, `PROJECT_REV_EXCHANGE_RATE`, `PROJECT_REV_RATE_DATE`, `PROJECT_REV_RATE_DATE_TYPE`, `PROJECT_REV_RATE_TYPE`, `PROJFUNC_COST_EXCHANGE_RATE`, `PROJFUNC_COST_RATE_DATE`, `PROJFUNC_COST_RATE_DATE_TYPE`, `PROJFUNC_COST_RATE_TYPE`, `PROJFUNC_REV_EXCHANGE_RATE`, `PROJFUNC_REV_RATE_DATE`, `PROJFUNC_REV_RATE_DATE_TYPE`, `PROJFUNC_REV_RATE_TYPE`, `TRANSFER_PRICE_RATE`, `TXN_BILL_RATE_OVERRIDE`, `TXN_COST_RATE_OVERRIDE`, `TXN_STANDARD_BILL_RATE`, `TXN_STANDARD_COST_RATE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BURDENED_COST` | NUMBER |  | Yüklenmiş maliyet |
| `REVENUE` | NUMBER |  | Gelir |
| `BUDGET_VERSION_ID` | NUMBER |  | Bütçe sürümü |
| `END_DATE` | DATE |  | Bitiş tarihi |
| `PERIOD_NAME` | VARCHAR2 |  | Dönem adı |
| `RAW_COST` | NUMBER |  | Ham maliyet |
| `START_DATE` | DATE |  | Başlangıç tarihi |
| `DESCRIPTION` | VARCHAR2 |  | Açıklama |
| `QUANTITY` | NUMBER |  | Miktar |
| `RESOURCE_ASSIGNMENT_ID` | NUMBER |  | Kaynak ataması |
| `PM_PRODUCT_CODE` | VARCHAR2 |  | Kaynak ürün kodu * |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |
| `LAST_UPDATE_DATE` | DATE |  | Son değişiklik tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BUDGET_VERSION_ID` | [`PA_BUDGET_VERSIONS`](#pa_budget_versions) | BUDGET_VERSION_ID ile eşleşir |
| `RESOURCE_ASSIGNMENT_ID` | [`PA_RESOURCE_ASSIGNMENTS`](#pa_resource_assignments) | RESOURCE_ASSIGNMENT_ID ile eşleşir |

## PA_BUDGET_TYPES

Bütçe türleri

**Birincil anahtar:** `BUDGET_TYPE_CODE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BUDGET_TYPE_CODE` | VARCHAR2 |  | Bütçe türü kodu |
| `BUDGET_TYPE` | VARCHAR2 |  | Bütçe türü |
| `BUDGET_AMOUNT_CODE` | VARCHAR2 |  | Bütçe tutarı türü (maliyet, gelir) |
| `DESCRIPTION` | VARCHAR2 |  | Açıklama * |

## PA_RESOURCE_ASSIGNMENTS

Bütçedeki kaynak atamaları

**Birincil anahtar:** `RESOURCE_ASSIGNMENT_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `RESOURCE_ASSIGNMENT_ID` | NUMBER |  | Kaynak ataması |
| `TASK_ID` | NUMBER |  | Görev |
| `RESOURCE_LIST_MEMBER_ID` | NUMBER |  | Kaynak listesi üyesi |
| `UNIT_OF_MEASURE` | VARCHAR2 |  | Ölçü birimi |
| `BUDGET_VERSION_ID` | NUMBER |  | Bütçe sürümü |
| `PROJECT_ID` | NUMBER |  | Proje * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `TASK_ID` | [`PA_TASKS`](#pa_tasks) | TASK_ID ile eşleşir |
| `BUDGET_VERSION_ID` | [`PA_BUDGET_VERSIONS`](#pa_budget_versions) | BUDGET_VERSION_ID ile eşleşir |
| `PROJECT_ID` | [`PA_PROJECTS_ALL`](#pa_projects_all) | PROJECT_ID ile eşleşir |

## PA_AGREEMENTS_ALL

Proje sözleşmeleri

**Birincil anahtar:** `AGREEMENT_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AGREEMENT_ID` | NUMBER |  | Sözleşme kimliği |
| `CUSTOMER_ID` | NUMBER |  | Müşteri kimliği |
| `AGREEMENT_NUM` | VARCHAR2 |  | Sözleşme numarası |
| `AMOUNT` | NUMBER |  | Tutar * |
| `INVOICE_LIMIT_FLAG` | VARCHAR2 |  | Fatura sözleşmeyle sınırlı mı? * |
| `REVENUE_LIMIT_FLAG` | VARCHAR2 |  | Gelir sözleşmeyle sınırlı mı? * |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |
| `LAST_UPDATE_DATE` | DATE |  | Son değişiklik tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CUSTOMER_ID` | [`HZ_CUST_ACCOUNTS`](06-musteri.md#hz_cust_accounts) | CUST_ACCOUNT_ID ile eşleşir |

## PA_PROJECT_FUNDINGS

Proje finansmanı

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PROJECT_ID` | NUMBER |  | Proje |
| `TASK_ID` | NUMBER |  | Görev |
| `AGREEMENT_ID` | NUMBER |  | Sözleşme kimliği * |
| `ALLOCATED_AMOUNT` | NUMBER |  | Ayrılan tutar * |
| `DATE_ALLOCATED` | DATE |  | Ayrılma tarihi * |
| `FUNDING_CATEGORY` | VARCHAR2 |  | Finansman kategorisi * |
| `PROJECT_ALLOCATED_AMOUNT` | NUMBER |  | Projeye ayrılan tutar * |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PROJECT_ID` | [`PA_PROJECTS_ALL`](#pa_projects_all) | PROJECT_ID ile eşleşir |
| `TASK_ID` | [`PA_TASKS`](#pa_tasks) | TASK_ID ile eşleşir |
| `AGREEMENT_ID` | [`PA_AGREEMENTS_ALL`](#pa_agreements_all) | AGREEMENT_ID ile eşleşir |

## PA_EVENTS

Proje olayları (hakediş, gelir)

> Sorgularda görülen, açıklaması yazılmayan alanlar: `BILLED_FLAG`, `BILL_AMOUNT`, `BILL_TRANS_BILL_AMOUNT`, `BILL_TRANS_CURRENCY_CODE`, `BILL_TRANS_REV_AMOUNT`, `CALLING_PLACE`, `CALLING_PROCESS`, `FUNDING_RATE_TYPE`, `REVENUE_DISTRIBUTED_FLAG`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DESCRIPTION` | VARCHAR2 |  | Açıklama |
| `EVENT_ID` | NUMBER |  | Olay |
| `EVENT_NUM` | NUMBER |  | Olay sırası |
| `EVENT_TYPE` | VARCHAR2 |  | Olay türü |
| `PROJECT_ID` | NUMBER |  | Proje |
| `TASK_ID` | NUMBER |  | Görev |
| `BILL_HOLD_FLAG` | VARCHAR2 |  | Fatura engeli var mı? |
| `COMPLETION_DATE` | DATE |  | Tamamlanma tarihi |
| `REVENUE_AMOUNT` | NUMBER |  | Gelir tutarı |
| `REQUEST_ID` | NUMBER |  | Eşzamanlı istek * |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |
| `LAST_UPDATE_DATE` | DATE |  | Son değişiklik tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PROJECT_ID` | [`PA_PROJECTS_ALL`](#pa_projects_all) | PROJECT_ID ile eşleşir |
| `TASK_ID` | [`PA_TASKS`](#pa_tasks) | TASK_ID ile eşleşir |

## PA_DRAFT_INVOICES_ALL

Taslak proje faturaları

> Bütün faaliyet birimlerini birlikte tutar: `ORG_ID` süzgeci yazın.

> Sorgularda görülen, açıklaması yazılmayan alanlar: `BILL_THROUGH_DATE`, `CANCELED_FLAG`, `CONCESSION_FLAG`, `CREDIT_MEMO_REASON_CODE`, `DRAFT_INVOICE_NUM_CREDITED`, `RA_INVOICE_NUMBER`, `RELEASED_BY_PERSON_ID`, `WRITE_OFF_FLAG`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DRAFT_INVOICE_NUM` | NUMBER |  | Taslak fatura numarası |
| `PROJECT_ID` | NUMBER |  | Proje |
| `RELEASED_DATE` | DATE |  | Serbest bırakıldığı tarih |
| `APPROVED_DATE` | DATE |  | Onay tarihi |
| `GL_DATE` | DATE |  | Muhasebe (GL) tarihi |
| `INVOICE_DATE` | DATE |  | Fatura tarihi |
| `UNBILLED_RECEIVABLE_DR` | NUMBER |  | Faturalanmamış alacak |
| `UNEARNED_REVENUE_CR` | NUMBER |  | Kazanılmamış gelir |
| `AGREEMENT_ID` | NUMBER |  | Sözleşme kimliği * |
| `CUSTOMER_ID` | NUMBER |  | Müşteri kimliği * |
| `ORG_ID` | NUMBER |  | Faaliyet birimi (org_id) * |
| `PA_DATE` | DATE |  | Proje tarihi * |
| `PROGRAM_UPDATE_DATE` | DATE |  | Programın güncelleme tarihi * |
| `REQUEST_ID` | NUMBER |  | Eşzamanlı istek * |
| `TRANSFER_REJECTION_REASON` | VARCHAR2 |  | Aktarım ret nedeni * |
| `TRANSFER_STATUS_CODE` | VARCHAR2 |  | Aktarma durumu * |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |
| `LAST_UPDATED_BY` | NUMBER |  | Son değiştiren kullanıcı |
| `LAST_UPDATE_DATE` | DATE |  | Son değişiklik tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PROJECT_ID` | [`PA_PROJECTS_ALL`](#pa_projects_all) | PROJECT_ID ile eşleşir |
| `AGREEMENT_ID` | [`PA_AGREEMENTS_ALL`](#pa_agreements_all) | AGREEMENT_ID ile eşleşir |
| `CUSTOMER_ID` | [`HZ_CUST_ACCOUNTS`](06-musteri.md#hz_cust_accounts) | CUST_ACCOUNT_ID ile eşleşir |
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | ORGANIZATION_ID ile eşleşir |

## PA_DRAFT_INVOICE_ITEMS

Taslak faturanın satırları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PROJECT_ID` | NUMBER |  | Proje |
| `AMOUNT` | NUMBER |  | Tutar |
| `DRAFT_INVOICE_NUM` | NUMBER |  | Taslak fatura numarası |
| `TASK_ID` | NUMBER |  | Görev |
| `EVENT_NUM` | NUMBER |  | Olay sırası |
| `LINE_NUM` | NUMBER |  | Satır numarası |
| `TEXT` | VARCHAR2 |  | Metin |
| `INVOICE_LINE_TYPE` | VARCHAR2 |  | Fatura satır türü * |
| `INV_AMOUNT` | NUMBER |  | Fatura tutarı (proje) * |
| `INV_EXCHANGE_RATE` | NUMBER |  | Fatura kuru * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PROJECT_ID` | [`PA_PROJECTS_ALL`](#pa_projects_all) | PROJECT_ID ile eşleşir |
| `TASK_ID` | [`PA_TASKS`](#pa_tasks) | TASK_ID ile eşleşir |

## PA_DRAFT_REVENUES_ALL

Taslak proje gelirleri

> Bütün faaliyet birimlerini birlikte tutar: `ORG_ID` süzgeci yazın.

> Sorgularda görülen, açıklaması yazılmayan alanlar: `ACCRUE_THROUGH_DATE`, `GENERATION_ERROR_FLAG`, `UNBILLED_CODE_COMBINATION_ID`, `UNEARNED_CODE_COMBINATION_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AGREEMENT_ID` | NUMBER |  | Sözleşme kimliği |
| `PROJECT_ID` | NUMBER |  | Proje |
| `DRAFT_REVENUE_NUM` | NUMBER |  | Taslak gelir numarası |
| `ORG_ID` | NUMBER |  | Faaliyet birimi (org_id) |
| `PA_DATE` | DATE |  | Proje tarihi |
| `RELEASED_DATE` | DATE |  | Serbest bırakıldığı tarih |
| `UNBILLED_RECEIVABLE_DR` | NUMBER |  | Faturalanmamış alacak |
| `UNEARNED_REVENUE_CR` | NUMBER |  | Kazanılmamış gelir |
| `EVENT_ID` | NUMBER |  | Olay * |
| `PROGRAM_UPDATE_DATE` | DATE |  | Programın güncelleme tarihi * |
| `TRANSFERRED_DATE` | DATE |  | Aktarıldığı tarih * |
| `TRANSFER_REJECTION_REASON` | VARCHAR2 |  | Aktarım ret nedeni * |
| `TRANSFER_STATUS_CODE` | VARCHAR2 |  | Aktarma durumu * |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PROJECT_ID` | [`PA_PROJECTS_ALL`](#pa_projects_all) | PROJECT_ID ile eşleşir |
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | ORGANIZATION_ID ile eşleşir |
| `EVENT_ID` | [`XLA_EVENTS`](02-alt-defter.md#xla_events) | EVENT_ID ile eşleşir |

## PA_CUST_REV_DIST_LINES_ALL

Gelir dağıtım satırları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `EXPENDITURE_ITEM_ID` | NUMBER |  | Harcama kalemi |
| `PROJECT_ID` | NUMBER |  | Proje |
| `DRAFT_REVENUE_NUM` | NUMBER |  | Taslak gelir numarası |
| `DRAFT_INVOICE_ITEM_LINE_NUM` | NUMBER |  | Taslak fatura satırı * |
| `DRAFT_INVOICE_NUM` | NUMBER |  | Taslak fatura numarası * |
| `DRAFT_REVENUE_ITEM_LINE_NUM` | NUMBER |  | Taslak gelir satırı * |
| `LINE_NUM` | NUMBER |  | Satır numarası * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `EXPENDITURE_ITEM_ID` | [`PA_EXPENDITURE_ITEMS_ALL`](#pa_expenditure_items_all) | EXPENDITURE_ITEM_ID ile eşleşir |
| `PROJECT_ID` | [`PA_PROJECTS_ALL`](#pa_projects_all) | PROJECT_ID ile eşleşir |

## PA_PROJECT_ASSETS_ALL

Projeden oluşan varlıklar

> Sorgularda görülen, açıklaması yazılmayan alanlar: `ASSET_DESCRIPTION`, `ASSET_NAME`, `ASSET_UNITS`, `CAPITALIZED_FLAG`, `CAPITAL_HOLD_FLAG`, `ESTIMATED_ASSET_UNITS`, `ESTIMATED_COST`, `ESTIMATED_IN_SERVICE_DATE`, `FA_ASSET_ID`, `PROJECT_ASSET_TYPE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PROJECT_ASSET_ID` | NUMBER |  | Proje varlığı |
| `PROJECT_ID` | NUMBER |  | Proje |
| `ASSET_NUMBER` | VARCHAR2 |  | Varlık numarası |
| `BOOK_TYPE_CODE` | VARCHAR2 |  | Varlık defteri |
| `DATE_PLACED_IN_SERVICE` | DATE |  | Hizmete alınma tarihi |
| `MANUFACTURER_NAME` | VARCHAR2 |  | Üretici adı |
| `MODEL_NUMBER` | VARCHAR2 |  | Model numarası |
| `SERIAL_NUMBER` | VARCHAR2 |  | Seri numarası |
| `TAG_NUMBER` | VARCHAR2 |  | Etiket numarası |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PROJECT_ID` | [`PA_PROJECTS_ALL`](#pa_projects_all) | PROJECT_ID ile eşleşir |
| `BOOK_TYPE_CODE` | [`FA_BOOK_CONTROLS`](09-duran-varlik.md#fa_book_controls) | BOOK_TYPE_CODE ile eşleşir |

## PA_PERIODS_ALL

Proje dönemleri

> Bütün faaliyet birimlerini birlikte tutar: `ORG_ID` süzgeci yazın.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `END_DATE` | DATE |  | Bitiş tarihi * |
| `ORG_ID` | NUMBER |  | Faaliyet birimi (org_id) * |
| `PERIOD_NAME` | VARCHAR2 |  | Dönem adı * |
| `START_DATE` | DATE |  | Başlangıç tarihi * |
| `STATUS` | VARCHAR2 |  | Dönem durumu (proje) * |
| `LAST_UPDATE_DATE` | DATE |  | Son değişiklik tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | ORGANIZATION_ID ile eşleşir |
