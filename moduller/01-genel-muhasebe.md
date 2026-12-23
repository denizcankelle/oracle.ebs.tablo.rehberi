# Genel Muhasebe (GL) Modülü

[← Ana sayfa](../README.md) · 32 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`GL_LEDGERS`](#gl_ledgers) | Defterler (ledger): hesap planı, takvim, para birimi | 10 |
| [`GL_SETS_OF_BOOKS`](#gl_sets_of_books) | 11i sürümündeki defter tanımları (12'de görünüm) | 7 |
| [`GL_LEDGER_SET_NORM_ASSIGN`](#gl_ledger_set_norm_assign) | Defter kümelerine bağlı defterler | 3 |
| [`GL_CODE_COMBINATIONS`](#gl_code_combinations) | Muhasebe hesapları (segment birleşimleri) | 15 |
| [`GL_CODE_COMBINATIONS_KFV`](#gl_code_combinations_kfv) | Hesapların birleşik yazılı görünümü | 12 |
| [`GL_JE_BATCHES`](#gl_je_batches) | Yevmiye toplu işleri | 15 |
| [`GL_JE_HEADERS`](#gl_je_headers) | Yevmiye fişi başlıkları | 39 |
| [`GL_JE_LINES`](#gl_je_lines) | Yevmiye fişi satırları | 30 |
| [`GL_JE_SOURCES_TL`](#gl_je_sources_tl) | Yevmiye kaynakları (Payables, Receivables gibi) | 9 |
| [`GL_JE_CATEGORIES_TL`](#gl_je_categories_tl) | Yevmiye kategorileri | 9 |
| [`GL_BALANCES`](#gl_balances) | Hesapların dönemlik bakiyeleri | 17 |
| [`GL_DAILY_BALANCES`](#gl_daily_balances) | Hesapların günlük ortalama bakiyeleri | 8 |
| [`GL_PERIODS`](#gl_periods) | Muhasebe takvimindeki dönemler | 14 |
| [`GL_PERIOD_SETS`](#gl_period_sets) | Muhasebe takvimleri | 3 |
| [`GL_PERIOD_TYPES`](#gl_period_types) | Dönem türleri | 5 |
| [`GL_PERIOD_STATUSES`](#gl_period_statuses) | Dönemlerin uygulama bazında açık veya kapalı durumu | 15 |
| [`GL_IMPORT_REFERENCES`](#gl_import_references) | Yevmiye satırının alt defter bağlantısı | 4 |
| [`GL_INTERFACE`](#gl_interface) | Dışarıdan yevmiye aktarım tablosu | 20 |
| [`GL_DAILY_RATES`](#gl_daily_rates) | Günlük döviz kurları | 7 |
| [`GL_DAILY_CONVERSION_TYPES`](#gl_daily_conversion_types) | Kur türleri | 3 |
| [`GL_TRANSLATION_RATES`](#gl_translation_rates) | Dönem çevrim kurları | 6 |
| [`GL_BUDGETS`](#gl_budgets) | Bütçeler | 9 |
| [`GL_BUDGET_VERSIONS`](#gl_budget_versions) | Bütçe sürümleri | 6 |
| [`GL_BUDGET_ENTITIES`](#gl_budget_entities) | Bütçe kuruluşları | 4 |
| [`GL_BUDGET_ASSIGNMENTS`](#gl_budget_assignments) | Bütçe kuruluşuna bağlı hesaplar | 7 |
| [`GL_ENCUMBRANCE_TYPES`](#gl_encumbrance_types) | Taahhüt türleri | 4 |
| [`GL_BC_PACKETS`](#gl_bc_packets) | Bütçe denetimi paketleri | 14 |
| [`GL_SUMMARY_TEMPLATES`](#gl_summary_templates) | Özet hesap şablonları | 7 |
| [`GL_ACCESS_SETS`](#gl_access_sets) | Defter erişim kümeleri | 10 |
| [`GL_JE_LINES_RECON`](#gl_je_lines_recon) | Yevmiye satırlarının mutabakatı | 6 |
| [`GL_ALLOC_BATCHES`](#gl_alloc_batches) | Dağıtım (allocation) toplu işleri | 6 |
| [`GL_RECURRING_HEADERS`](#gl_recurring_headers) | Yinelenen yevmiye başlıkları | 9 |

## GL_LEDGERS

Defterler (ledger): hesap planı, takvim, para birimi

> Sorgularda görülen, açıklaması yazılmayan alanlar: `GL_LEDGERS`, `LEDGER`

**Birincil anahtar:** `LEDGER_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LEDGER_ID` | NUMBER |  | Defter |
| `NAME` | VARCHAR2 |  | Ad |
| `CURRENCY_CODE` | VARCHAR2 |  | Para birimi |
| `SHORT_NAME` | VARCHAR2 |  | Kısa ad |
| `PERIOD_SET_NAME` | VARCHAR2 |  | Takvim |
| `CHART_OF_ACCOUNTS_ID` | NUMBER |  | Hesap planı |
| `ACCOUNTED_PERIOD_TYPE` | VARCHAR2 |  | Defterin dönem türü |
| `LEDGER_CATEGORY_CODE` | VARCHAR2 |  | Defter kategorisi (birincil, ikincil) |
| `OBJECT_TYPE_CODE` | VARCHAR2 |  | Nesne türü kodu |
| `DESCRIPTION` | VARCHAR2 |  | Açıklama |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CURRENCY_CODE` | [`FND_CURRENCIES`](21-kurulus.md#fnd_currencies) | CURRENCY_CODE ile eşleşir |

## GL_SETS_OF_BOOKS

11i sürümündeki defter tanımları (12'de görünüm)

> Sürüm 12'de asıl kayıtlar `GL_LEDGERS` tablosundadır; bu ad geriye dönük uyumluluk için durur.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SET_OF_BOOKS_ID` | NUMBER |  | Defter kimliği (11i, SOB) |
| `NAME` | VARCHAR2 |  | Ad |
| `CURRENCY_CODE` | VARCHAR2 |  | Para birimi |
| `CHART_OF_ACCOUNTS_ID` | NUMBER |  | Hesap planı |
| `SHORT_NAME` | VARCHAR2 |  | Kısa ad |
| `ACCOUNTED_PERIOD_TYPE` | VARCHAR2 |  | Defterin dönem türü |
| `PERIOD_SET_NAME` | VARCHAR2 |  | Takvim |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `SET_OF_BOOKS_ID` | [`GL_LEDGERS`](#gl_ledgers) | LEDGER_ID ile eşleşir |
| `CURRENCY_CODE` | [`FND_CURRENCIES`](21-kurulus.md#fnd_currencies) | CURRENCY_CODE ile eşleşir |

## GL_LEDGER_SET_NORM_ASSIGN

Defter kümelerine bağlı defterler

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LEDGER_SET_ID` | NUMBER |  | Defter kümesi * |
| `LEDGER_ID` | NUMBER |  | Defter * |
| `STATUS_CODE` | VARCHAR2 |  | Durum kodu * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `LEDGER_ID` | [`GL_LEDGERS`](#gl_ledgers) | LEDGER_ID ile eşleşir |

## GL_CODE_COMBINATIONS

Muhasebe hesapları (segment birleşimleri)

> Sorgularda görülen, açıklaması yazılmayan alanlar: `ACCOUNT_TYPE`, `DETAIL_BUDGETING_ALLOWED_FLAG`

**Birincil anahtar:** `CODE_COMBINATION_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CODE_COMBINATION_ID` | NUMBER |  | Hesap birleşimi kimliği |
| `CHART_OF_ACCOUNTS_ID` | NUMBER |  | Hesap planı |
| `SUMMARY_FLAG` | VARCHAR2 |  | Özet hesap mı? |
| `DETAIL_POSTING_ALLOWED_FLAG` | VARCHAR2 |  | Kayıt girilebilir mi? (değer) |
| `ENABLED_FLAG` | VARCHAR2 |  | Etkin işareti |
| `END_DATE_ACTIVE` | DATE |  | Etkinliğin bitiş tarihi |
| `START_DATE_ACTIVE` | DATE |  | Etkinliğin başlangıç tarihi |
| `TEMPLATE_ID` | NUMBER |  | Şablon |
| `SEGMENT1` | VARCHAR2 |  | Hesap planının 1. segmenti (anlamı kuruluma göre değişir) |
| `SEGMENT2` | VARCHAR2 |  | Hesap planının 2. segmenti (anlamı kuruluma göre değişir) |
| `SEGMENT3` | VARCHAR2 |  | Hesap planının 3. segmenti (anlamı kuruluma göre değişir) |
| `SEGMENT4` | VARCHAR2 |  | Hesap planının 4. segmenti (anlamı kuruluma göre değişir) |
| `SEGMENT5` | VARCHAR2 |  | Hesap planının 5. segmenti (anlamı kuruluma göre değişir) |
| `LAST_UPDATED_BY` | NUMBER |  | Son değiştiren kullanıcı |
| `LAST_UPDATE_DATE` | DATE |  | Son değişiklik tarihi |

## GL_CODE_COMBINATIONS_KFV

Hesapların birleşik yazılı görünümü

> Sorgularda görülen, açıklaması yazılmayan alanlar: `ALTERNATE_CODE_COMBINATION_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CONCATENATED_SEGMENTS` | VARCHAR2 |  | Birleşik segmentler (hesap kodu) |
| `CODE_COMBINATION_ID` | NUMBER |  | Hesap birleşimi kimliği |
| `CHART_OF_ACCOUNTS_ID` | NUMBER |  | Hesap planı |
| `GL_ACCOUNT_TYPE` | VARCHAR2 |  | Muhasebe hesabı türü |
| `SUMMARY_FLAG` | VARCHAR2 |  | Özet hesap mı? |
| `ENABLED_FLAG` | VARCHAR2 |  | Etkin işareti |
| `END_DATE_ACTIVE` | DATE |  | Etkinliğin bitiş tarihi |
| `START_DATE_ACTIVE` | DATE |  | Etkinliğin başlangıç tarihi |
| `DETAIL_BUDGETING_ALLOWED` | VARCHAR2 |  | Bütçelenebilir mi? |
| `DETAIL_POSTING_ALLOWED` | VARCHAR2 |  | Kayıt girilebilir mi? |
| `TEMPLATE_ID` | NUMBER |  | Şablon |
| `CONTEXT` | VARCHAR2 |  | Bağlam |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CODE_COMBINATION_ID` | [`GL_CODE_COMBINATIONS`](#gl_code_combinations) | CODE_COMBINATION_ID ile eşleşir |

## GL_JE_BATCHES

Yevmiye toplu işleri

**Birincil anahtar:** `JE_BATCH_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `JE_BATCH_ID` | NUMBER |  | Yevmiye toplu işi |
| `NAME` | VARCHAR2 |  | Ad |
| `STATUS` | VARCHAR2 |  | Durum (P deftere işlendi, U işlenmedi) |
| `APPROVAL_STATUS_CODE` | VARCHAR2 |  | Onay durumu |
| `POSTED_DATE` | DATE |  | Kaydetme tarihi |
| `APPROVER_EMPLOYEE_ID` | NUMBER |  | Onaylayan çalışan |
| `AVERAGE_JOURNAL_FLAG` | VARCHAR2 |  | Ortalama bakiye fişi mi? |
| `BUDGETARY_CONTROL_STATUS` | VARCHAR2 |  | Bütçe denetimi durumu |
| `POSTED_BY` | NUMBER |  | Kaydeden |
| `REQUEST_ID` | NUMBER |  | Eşzamanlı istek * |
| `RUNNING_TOTAL_DR` | NUMBER |  | Yürüyen borç toplamı * |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |
| `LAST_UPDATED_BY` | NUMBER |  | Son değiştiren kullanıcı |
| `LAST_UPDATE_DATE` | DATE |  | Son değişiklik tarihi |

## GL_JE_HEADERS

Yevmiye fişi başlıkları

> Sorgularda görülen, açıklaması yazılmayan alanlar: `JE_FROM_SLA_FLAG`

**Birincil anahtar:** `JE_HEADER_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `JE_HEADER_ID` | NUMBER |  | Yevmiye fişi |
| `DOC_SEQUENCE_VALUE` | NUMBER |  | Belge sıra numarası |
| `JE_SOURCE` | VARCHAR2 |  | Yevmiye kaynağı |
| `JE_CATEGORY` | VARCHAR2 |  | Yevmiye kategorisi |
| `STATUS` | VARCHAR2 |  | Durum (P deftere işlendi, U işlenmedi) |
| `PERIOD_NAME` | VARCHAR2 |  | Dönem adı |
| `POSTED_DATE` | DATE |  | Kaydetme tarihi |
| `DEFAULT_EFFECTIVE_DATE` | DATE |  | Muhasebe (yürürlük) tarihi |
| `DESCRIPTION` | VARCHAR2 |  | Açıklama |
| `NAME` | VARCHAR2 |  | Ad |
| `ACTUAL_FLAG` | VARCHAR2 |  | Kayıt türü: gerçekleşen, bütçe, taahhüt |
| `CURRENCY_CODE` | VARCHAR2 |  | Para birimi |
| `LEDGER_ID` | NUMBER |  | Defter |
| `JE_BATCH_ID` | NUMBER |  | Yevmiye toplu işi |
| `CURRENCY_CONVERSION_DATE` | DATE |  | Döviz kuru tarihi |
| `CURRENCY_CONVERSION_RATE` | NUMBER |  | Döviz kuru değeri |
| `CURRENCY_CONVERSION_TYPE` | VARCHAR2 |  | Döviz kuru türü |
| `ENCUMBRANCE_TYPE_ID` | NUMBER |  | Taahhüt türü kimliği |
| `RUNNING_TOTAL_ACCOUNTED_CR` | NUMBER |  | Yürüyen alacak toplamı (defter para birimi) |
| `RUNNING_TOTAL_ACCOUNTED_DR` | NUMBER |  | Yürüyen borç toplamı (defter para birimi) |
| `BUDGET_VERSION_ID` | NUMBER |  | Bütçe sürümü |
| `TAX_STATUS_CODE` | VARCHAR2 |  | Vergi durumu |
| `EXTERNAL_REFERENCE` | VARCHAR2 |  | Dış referans |
| `ACCRUAL_REV_JE_HEADER_ID` | NUMBER |  | Ters tahakkuk fişi |
| `ACCRUAL_REV_PERIOD_NAME` | VARCHAR2 |  | Ters tahakkuk dönemi |
| `ACCRUAL_REV_STATUS` | VARCHAR2 |  | Ters tahakkuk durumu |
| `RUNNING_TOTAL_CR` | NUMBER |  | Yürüyen alacak toplamı |
| `RUNNING_TOTAL_DR` | NUMBER |  | Yürüyen borç toplamı |
| `ACCRUAL_REV_CHANGE_SIGN_FLAG` | VARCHAR2 |  | Ters tahakkukta işaret değişsin mi? |
| `ACCRUAL_REV_EFFECTIVE_DATE` | DATE |  | Ters tahakkuk tarihi |
| `DATE_CREATED` | DATE |  | Oluşma tarihi |
| `ORIGINATING_BAL_SEG_VALUE` | VARCHAR2 |  | Çıkış yapan dengeleyen segment değeri |
| `SET_OF_BOOKS_ID` | NUMBER |  | Defter kimliği (11i, SOB) |
| `CLOSE_ACCT_SEQ_VALUE` | VARCHAR2 |  | Kapanış sıra değeri |
| `DOC_SEQUENCE_ID` | NUMBER |  | Belge numara serisi |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |
| `LAST_UPDATED_BY` | NUMBER |  | Son değiştiren kullanıcı |
| `LAST_UPDATE_DATE` | DATE |  | Son değişiklik tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CURRENCY_CODE` | [`FND_CURRENCIES`](21-kurulus.md#fnd_currencies) | CURRENCY_CODE ile eşleşir |
| `LEDGER_ID` | [`GL_LEDGERS`](#gl_ledgers) | LEDGER_ID ile eşleşir |
| `JE_BATCH_ID` | [`GL_JE_BATCHES`](#gl_je_batches) | JE_BATCH_ID ile eşleşir |
| `ENCUMBRANCE_TYPE_ID` | [`GL_ENCUMBRANCE_TYPES`](#gl_encumbrance_types) | ENCUMBRANCE_TYPE_ID ile eşleşir |
| `BUDGET_VERSION_ID` | [`GL_BUDGET_VERSIONS`](#gl_budget_versions) | BUDGET_VERSION_ID ile eşleşir |
| `SET_OF_BOOKS_ID` | [`GL_LEDGERS`](#gl_ledgers) | LEDGER_ID ile eşleşir |
| `DOC_SEQUENCE_ID` | [`FND_DOCUMENT_SEQUENCES`](22-sistem.md#fnd_document_sequences) | DOC_SEQUENCE_ID ile eşleşir |

## GL_JE_LINES

Yevmiye fişi satırları

> Sorgularda görülen, açıklaması yazılmayan alanlar: `REFERENCE_10`, `STAT_AMOUNT`, `SUBLEDGER_DOC_SEQUENCE_ID`

**Birincil anahtar:** `JE_HEADER_ID`, `JE_LINE_NUM`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `JE_HEADER_ID` | NUMBER |  | Yevmiye fişi |
| `JE_LINE_NUM` | NUMBER |  | Yevmiye satır numarası |
| `ACCOUNTED_CR` | NUMBER |  | Alacak (defter para birimi) |
| `ACCOUNTED_DR` | NUMBER |  | Borç (defter para birimi) |
| `ENTERED_CR` | NUMBER |  | Alacak (işlem para birimi) |
| `ENTERED_DR` | NUMBER |  | Borç (işlem para birimi) |
| `CODE_COMBINATION_ID` | NUMBER |  | Hesap birleşimi kimliği |
| `DESCRIPTION` | VARCHAR2 |  | Açıklama |
| `PERIOD_NAME` | VARCHAR2 |  | Dönem adı |
| `EFFECTIVE_DATE` | DATE |  | Yürürlük tarihi |
| `LEDGER_ID` | NUMBER |  | Defter |
| `STATUS` | VARCHAR2 |  | Durum (P deftere işlendi, U işlenmedi) |
| `TAX_CODE_ID` | NUMBER |  | Vergi kodu kimliği |
| `CONTEXT` | VARCHAR2 |  | Bağlam |
| `SUBLEDGER_DOC_SEQUENCE_VALUE` | NUMBER |  | Alt defter belge sıra numarası |
| `REFERENCE_6` | VARCHAR2 |  | Referans 6 (alt defter) |
| `AMOUNT_INCLUDES_TAX_FLAG` | VARCHAR2 |  | Tutara vergi dahil mi? |
| `JGZZ_RECON_DATE_11I` | DATE |  | Mutabakat tarihi (11i) |
| `JGZZ_RECON_REF_11I` | VARCHAR2 |  | Mutabakat referansı (11i) |
| `REFERENCE_5` | VARCHAR2 |  | Referans 5 (alt defter) |
| `REFERENCE_8` | VARCHAR2 |  | Referans 8 (alt defter) |
| `TAXABLE_LINE_FLAG` | VARCHAR2 |  | Vergilendirilebilir satır mı? |
| `TAX_LINE_FLAG` | VARCHAR2 |  | Vergi satırı mı? |
| `TAX_TYPE_CODE` | VARCHAR2 |  | Vergi türü |
| `GL_SL_LINK_ID` | NUMBER |  | Alt defter bağlantı numarası |
| `REFERENCE_2` | VARCHAR2 |  | Referans 2 (alt defter) |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |
| `LAST_UPDATED_BY` | NUMBER |  | Son değiştiren kullanıcı |
| `LAST_UPDATE_DATE` | DATE |  | Son değişiklik tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `JE_HEADER_ID` | [`GL_JE_HEADERS`](#gl_je_headers) | JE_HEADER_ID ile eşleşir |
| `CODE_COMBINATION_ID` | [`GL_CODE_COMBINATIONS`](#gl_code_combinations) | CODE_COMBINATION_ID ile eşleşir |
| `LEDGER_ID` | [`GL_LEDGERS`](#gl_ledgers) | LEDGER_ID ile eşleşir |

## GL_JE_SOURCES_TL

Yevmiye kaynakları (Payables, Receivables gibi)

> Her dil için ayrı satır vardır: `LANGUAGE = USERENV('LANG')` süzgeci yazın.

> Sorgularda görülen, açıklaması yazılmayan alanlar: `OVERRIDE_EDITS_FLAG`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `JE_SOURCE_NAME` | VARCHAR2 |  | Yevmiye kaynağı (kod) |
| `USER_JE_SOURCE_NAME` | VARCHAR2 |  | Yevmiye kaynağı adı |
| `DESCRIPTION` | VARCHAR2 |  | Açıklama * |
| `JOURNAL_APPROVAL_FLAG` | VARCHAR2 |  | Yevmiye onayı gerekli mi? * |
| `LANGUAGE` | VARCHAR2 |  | Dil * |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |
| `LAST_UPDATED_BY` | NUMBER |  | Son değiştiren kullanıcı |
| `LAST_UPDATE_DATE` | DATE |  | Son değişiklik tarihi |

## GL_JE_CATEGORIES_TL

Yevmiye kategorileri

> Her dil için ayrı satır vardır: `LANGUAGE = USERENV('LANG')` süzgeci yazın.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `JE_CATEGORY_NAME` | VARCHAR2 |  | Yevmiye kategorisi (kod) |
| `USER_JE_CATEGORY_NAME` | VARCHAR2 |  | Yevmiye kategorisi adı |
| `DESCRIPTION` | VARCHAR2 |  | Açıklama * |
| `JE_CATEGORY_KEY` | VARCHAR2 |  | Kategori anahtarı * |
| `LANGUAGE` | VARCHAR2 |  | Dil * |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |
| `LAST_UPDATED_BY` | NUMBER |  | Son değiştiren kullanıcı |
| `LAST_UPDATE_DATE` | DATE |  | Son değişiklik tarihi |

## GL_BALANCES

Hesapların dönemlik bakiyeleri

> Sorgularda görülen, açıklaması yazılmayan alanlar: `BEGIN_BALANCE_CR_BEQ`, `BEGIN_BALANCE_DR_BEQ`, `PERIOD_NET_CR_BEQ`, `PERIOD_NET_DR_BEQ`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CODE_COMBINATION_ID` | NUMBER |  | Hesap birleşimi kimliği |
| `ACTUAL_FLAG` | VARCHAR2 |  | Kayıt türü: gerçekleşen, bütçe, taahhüt |
| `CURRENCY_CODE` | VARCHAR2 |  | Para birimi |
| `LEDGER_ID` | NUMBER |  | Defter |
| `PERIOD_NAME` | VARCHAR2 |  | Dönem adı |
| `PERIOD_NET_CR` | NUMBER |  | Dönem alacak hareketi |
| `PERIOD_NET_DR` | NUMBER |  | Dönem borç hareketi |
| `BEGIN_BALANCE_CR` | NUMBER |  | Dönem başı alacak bakiyesi |
| `BEGIN_BALANCE_DR` | NUMBER |  | Dönem başı borç bakiyesi |
| `TRANSLATED_FLAG` | VARCHAR2 |  | Çevrilmiş bakiye mi? |
| `BUDGET_VERSION_ID` | NUMBER |  | Bütçe sürümü |
| `TEMPLATE_ID` | NUMBER |  | Şablon |
| `ENCUMBRANCE_TYPE_ID` | NUMBER |  | Taahhüt türü kimliği |
| `PERIOD_YEAR` | NUMBER |  | Dönem yılı |
| `SET_OF_BOOKS_ID` | NUMBER |  | Defter kimliği (11i, SOB) |
| `LAST_UPDATED_BY` | NUMBER |  | Son değiştiren kullanıcı |
| `LAST_UPDATE_DATE` | DATE |  | Son değişiklik tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CODE_COMBINATION_ID` | [`GL_CODE_COMBINATIONS`](#gl_code_combinations) | CODE_COMBINATION_ID ile eşleşir |
| `CURRENCY_CODE` | [`FND_CURRENCIES`](21-kurulus.md#fnd_currencies) | CURRENCY_CODE ile eşleşir |
| `LEDGER_ID` | [`GL_LEDGERS`](#gl_ledgers) | LEDGER_ID ile eşleşir |
| `BUDGET_VERSION_ID` | [`GL_BUDGET_VERSIONS`](#gl_budget_versions) | BUDGET_VERSION_ID ile eşleşir |
| `ENCUMBRANCE_TYPE_ID` | [`GL_ENCUMBRANCE_TYPES`](#gl_encumbrance_types) | ENCUMBRANCE_TYPE_ID ile eşleşir |
| `SET_OF_BOOKS_ID` | [`GL_LEDGERS`](#gl_ledgers) | LEDGER_ID ile eşleşir |

## GL_DAILY_BALANCES

Hesapların günlük ortalama bakiyeleri

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LEDGER_ID` | NUMBER |  | Defter * |
| `CODE_COMBINATION_ID` | NUMBER |  | Hesap birleşimi kimliği * |
| `CURRENCY_CODE` | VARCHAR2 |  | Para birimi * |
| `CURRENCY_TYPE` | VARCHAR2 |  | Para birimi türü (işlem, defter, çevrilmiş) * |
| `ACTUAL_FLAG` | VARCHAR2 |  | Kayıt türü: gerçekleşen, bütçe, taahhüt * |
| `PERIOD_NAME` | VARCHAR2 |  | Dönem adı * |
| `PERIOD_START_DATE` | DATE |  | Dönemin ilk günü * |
| `PERIOD_END_DATE` | DATE |  | Dönemin son günü * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `LEDGER_ID` | [`GL_LEDGERS`](#gl_ledgers) | LEDGER_ID ile eşleşir |
| `CODE_COMBINATION_ID` | [`GL_CODE_COMBINATIONS`](#gl_code_combinations) | CODE_COMBINATION_ID ile eşleşir |
| `CURRENCY_CODE` | [`FND_CURRENCIES`](21-kurulus.md#fnd_currencies) | CURRENCY_CODE ile eşleşir |

## GL_PERIODS

Muhasebe takvimindeki dönemler

**Birincil anahtar:** `PERIOD_SET_NAME`, `PERIOD_NAME`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PERIOD_SET_NAME` | VARCHAR2 |  | Takvim |
| `PERIOD_NAME` | VARCHAR2 |  | Dönem adı |
| `END_DATE` | DATE |  | Bitiş tarihi |
| `START_DATE` | DATE |  | Başlangıç tarihi |
| `PERIOD_NUM` | NUMBER |  | Dönem numarası |
| `PERIOD_TYPE` | VARCHAR2 |  | Dönem türü |
| `ADJUSTMENT_PERIOD_FLAG` | VARCHAR2 |  | Düzeltme dönemi mi? |
| `PERIOD_YEAR` | NUMBER |  | Dönem yılı |
| `ENTERED_PERIOD_NAME` | VARCHAR2 |  | Girildiği dönem |
| `QUARTER_NUM` | NUMBER |  | Çeyrek |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |
| `LAST_UPDATED_BY` | NUMBER |  | Son değiştiren kullanıcı |
| `LAST_UPDATE_DATE` | DATE |  | Son değişiklik tarihi |

## GL_PERIOD_SETS

Muhasebe takvimleri

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PERIOD_SET_NAME` | VARCHAR2 |  | Takvim * |
| `DESCRIPTION` | VARCHAR2 |  | Açıklama * |
| `SECURITY_FLAG` | VARCHAR2 |  | Erişim kısıtı var mı? * |

## GL_PERIOD_TYPES

Dönem türleri

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PERIOD_TYPE` | VARCHAR2 |  | Dönem türü |
| `USER_PERIOD_TYPE` | VARCHAR2 |  | Dönem türü adı |
| `NUMBER_PER_FISCAL_YEAR` | NUMBER |  | Yıldaki dönem sayısı |
| `YEAR_TYPE_IN_NAME` | VARCHAR2 |  | Dönem adındaki yıl türü |
| `DESCRIPTION` | VARCHAR2 |  | Açıklama * |

## GL_PERIOD_STATUSES

Dönemlerin uygulama bazında açık veya kapalı durumu

> Sorgularda görülen, açıklaması yazılmayan alanlar: `START_PERIOD`

**Birincil anahtar:** `APPLICATION_ID`, `LEDGER_ID`, `PERIOD_NAME`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `APPLICATION_ID` | NUMBER |  | Uygulama kimliği |
| `LEDGER_ID` | NUMBER |  | Defter |
| `PERIOD_NAME` | VARCHAR2 |  | Dönem adı |
| `END_DATE` | DATE |  | Bitiş tarihi |
| `CLOSING_STATUS` | VARCHAR2 |  | Dönem durumu (O açık, C kapalı, F ileri, N hiç açılmadı, P kalıcı kapalı) |
| `SET_OF_BOOKS_ID` | NUMBER |  | Defter kimliği (11i, SOB) |
| `START_DATE` | DATE |  | Başlangıç tarihi |
| `PERIOD_YEAR` | NUMBER |  | Dönem yılı |
| `ADJUSTMENT_PERIOD_FLAG` | VARCHAR2 |  | Düzeltme dönemi mi? |
| `EFFECTIVE_PERIOD_NUM` | NUMBER |  | Geçerli dönem numarası |
| `PERIOD_NUM` | NUMBER |  | Dönem numarası |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |
| `LAST_UPDATED_BY` | NUMBER |  | Son değiştiren kullanıcı |
| `LAST_UPDATE_DATE` | DATE |  | Son değişiklik tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `APPLICATION_ID` | [`FND_APPLICATION`](22-sistem.md#fnd_application) | APPLICATION_ID ile eşleşir |
| `LEDGER_ID` | [`GL_LEDGERS`](#gl_ledgers) | LEDGER_ID ile eşleşir |
| `SET_OF_BOOKS_ID` | [`GL_LEDGERS`](#gl_ledgers) | LEDGER_ID ile eşleşir |

## GL_IMPORT_REFERENCES

Yevmiye satırının alt defter bağlantısı

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `JE_HEADER_ID` | NUMBER |  | Yevmiye fişi |
| `GL_SL_LINK_ID` | NUMBER |  | Alt defter bağlantı numarası |
| `JE_LINE_NUM` | NUMBER |  | Yevmiye satır numarası |
| `GL_SL_LINK_TABLE` | VARCHAR2 |  | Alt defter bağlantı tablosu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `JE_HEADER_ID` | [`GL_JE_HEADERS`](#gl_je_headers) | JE_HEADER_ID ile eşleşir |

## GL_INTERFACE

Dışarıdan yevmiye aktarım tablosu

> Sorgularda görülen, açıklaması yazılmayan alanlar: `REFERENCE1`, `REFERENCE4`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `USER_JE_SOURCE_NAME` | VARCHAR2 |  | Yevmiye kaynağı adı |
| `ACCOUNTING_DATE` | DATE |  | Muhasebe tarihi |
| `STATUS` | VARCHAR2 |  | Durum |
| `ACCOUNTED_CR` | NUMBER |  | Alacak (defter para birimi) |
| `ACCOUNTED_DR` | NUMBER |  | Borç (defter para birimi) |
| `ENTERED_CR` | NUMBER |  | Alacak (işlem para birimi) |
| `ENTERED_DR` | NUMBER |  | Borç (işlem para birimi) |
| `LEDGER_ID` | NUMBER |  | Defter |
| `SET_OF_BOOKS_ID` | NUMBER |  | Defter kimliği (11i, SOB) |
| `ACTUAL_FLAG` | VARCHAR2 |  | Kayıt türü: gerçekleşen, bütçe, taahhüt |
| `CODE_COMBINATION_ID` | NUMBER |  | Hesap birleşimi kimliği |
| `CURRENCY_CODE` | VARCHAR2 |  | Para birimi |
| `DATE_CREATED` | DATE |  | Oluşma tarihi |
| `GROUP_ID` | NUMBER |  | Grup |
| `REQUEST_ID` | NUMBER |  | Eşzamanlı istek |
| `TRANSACTION_DATE` | DATE |  | Hareket tarihi |
| `USER_JE_CATEGORY_NAME` | VARCHAR2 |  | Yevmiye kategorisi adı |
| `ENCUMBRANCE_TYPE_ID` | NUMBER |  | Taahhüt türü kimliği * |
| `PERIOD_NAME` | VARCHAR2 |  | Dönem adı * |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `LEDGER_ID` | [`GL_LEDGERS`](#gl_ledgers) | LEDGER_ID ile eşleşir |
| `SET_OF_BOOKS_ID` | [`GL_LEDGERS`](#gl_ledgers) | LEDGER_ID ile eşleşir |
| `CODE_COMBINATION_ID` | [`GL_CODE_COMBINATIONS`](#gl_code_combinations) | CODE_COMBINATION_ID ile eşleşir |
| `CURRENCY_CODE` | [`FND_CURRENCIES`](21-kurulus.md#fnd_currencies) | CURRENCY_CODE ile eşleşir |
| `ENCUMBRANCE_TYPE_ID` | [`GL_ENCUMBRANCE_TYPES`](#gl_encumbrance_types) | ENCUMBRANCE_TYPE_ID ile eşleşir |

## GL_DAILY_RATES

Günlük döviz kurları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CONVERSION_TYPE` | VARCHAR2 |  | Kur türü |
| `CONVERSION_RATE` | NUMBER |  | Döviz kuru |
| `TO_CURRENCY` | VARCHAR2 |  | Hedef para birimi |
| `FROM_CURRENCY` | VARCHAR2 |  | Kaynak para birimi |
| `CONVERSION_DATE` | DATE |  | Kur tarihi |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `TO_CURRENCY` | [`FND_CURRENCIES`](21-kurulus.md#fnd_currencies) | CURRENCY_CODE ile eşleşir |
| `FROM_CURRENCY` | [`FND_CURRENCIES`](21-kurulus.md#fnd_currencies) | CURRENCY_CODE ile eşleşir |

## GL_DAILY_CONVERSION_TYPES

Kur türleri

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `USER_CONVERSION_TYPE` | VARCHAR2 |  | Kur türü adı |
| `CONVERSION_TYPE` | VARCHAR2 |  | Kur türü |
| `DESCRIPTION` | VARCHAR2 |  | Açıklama * |

## GL_TRANSLATION_RATES

Dönem çevrim kurları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SET_OF_BOOKS_ID` | NUMBER |  | Defter kimliği (11i, SOB) * |
| `PERIOD_NAME` | VARCHAR2 |  | Dönem adı * |
| `TO_CURRENCY_CODE` | VARCHAR2 |  | Hedef para birimi (çevrim) * |
| `ACTUAL_FLAG` | VARCHAR2 |  | Kayıt türü: gerçekleşen, bütçe, taahhüt * |
| `AVG_RATE` | NUMBER |  | Ortalama kur * |
| `EOP_RATE` | NUMBER |  | Dönem sonu kuru * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `SET_OF_BOOKS_ID` | [`GL_LEDGERS`](#gl_ledgers) | LEDGER_ID ile eşleşir |

## GL_BUDGETS

Bütçeler

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BUDGET_NAME` | VARCHAR2 |  | Bütçe adı * |
| `BUDGET_TYPE` | VARCHAR2 |  | Bütçe türü * |
| `LEDGER_ID` | NUMBER |  | Defter * |
| `STATUS` | VARCHAR2 |  | Durum * |
| `DATE_CREATED` | DATE |  | Oluşma tarihi * |
| `REQUIRE_BUDGET_JOURNALS_FLAG` | VARCHAR2 |  | Bütçe yevmiyesi zorunlu mu? * |
| `FIRST_VALID_PERIOD_NAME` | VARCHAR2 |  | Bütçenin ilk dönemi * |
| `LAST_VALID_PERIOD_NAME` | VARCHAR2 |  | Bütçenin son dönemi * |
| `DESCRIPTION` | VARCHAR2 |  | Açıklama * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `LEDGER_ID` | [`GL_LEDGERS`](#gl_ledgers) | LEDGER_ID ile eşleşir |

## GL_BUDGET_VERSIONS

Bütçe sürümleri

**Birincil anahtar:** `BUDGET_VERSION_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BUDGET_VERSION_ID` | NUMBER |  | Bütçe sürümü |
| `BUDGET_NAME` | VARCHAR2 |  | Bütçe adı |
| `BUDGET_TYPE` | VARCHAR2 |  | Bütçe türü * |
| `STATUS` | VARCHAR2 |  | Durum * |
| `DATE_CREATED` | DATE |  | Oluşma tarihi * |
| `DESCRIPTION` | VARCHAR2 |  | Açıklama * |

## GL_BUDGET_ENTITIES

Bütçe kuruluşları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BUDGET_ENTITY_ID` | NUMBER |  | Bütçe kuruluşu |
| `LEDGER_ID` | NUMBER |  | Defter |
| `NAME` | VARCHAR2 |  | Ad |
| `DESCRIPTION` | VARCHAR2 |  | Açıklama * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `LEDGER_ID` | [`GL_LEDGERS`](#gl_ledgers) | LEDGER_ID ile eşleşir |

## GL_BUDGET_ASSIGNMENTS

Bütçe kuruluşuna bağlı hesaplar

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LEDGER_ID` | NUMBER |  | Defter * |
| `BUDGET_ENTITY_ID` | NUMBER |  | Bütçe kuruluşu * |
| `CURRENCY_CODE` | VARCHAR2 |  | Para birimi * |
| `CODE_COMBINATION_ID` | NUMBER |  | Hesap birleşimi kimliği * |
| `RANGE_ID` | NUMBER |  | Hesap aralığı * |
| `ENTRY_CODE` | VARCHAR2 |  | Giriş türü * |
| `ORDERING_VALUE` | NUMBER |  | Sıralama değeri * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `LEDGER_ID` | [`GL_LEDGERS`](#gl_ledgers) | LEDGER_ID ile eşleşir |
| `CURRENCY_CODE` | [`FND_CURRENCIES`](21-kurulus.md#fnd_currencies) | CURRENCY_CODE ile eşleşir |
| `CODE_COMBINATION_ID` | [`GL_CODE_COMBINATIONS`](#gl_code_combinations) | CODE_COMBINATION_ID ile eşleşir |

## GL_ENCUMBRANCE_TYPES

Taahhüt türleri

**Birincil anahtar:** `ENCUMBRANCE_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ENCUMBRANCE_TYPE_ID` | NUMBER |  | Taahhüt türü kimliği |
| `ENCUMBRANCE_TYPE` | VARCHAR2 |  | Taahhüt türü |
| `ENABLED_FLAG` | VARCHAR2 |  | Etkin işareti * |
| `DESCRIPTION` | VARCHAR2 |  | Açıklama * |

## GL_BC_PACKETS

Bütçe denetimi paketleri

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PACKET_ID` | NUMBER |  | Denetim paketi * |
| `LEDGER_ID` | NUMBER |  | Defter * |
| `CODE_COMBINATION_ID` | NUMBER |  | Hesap birleşimi kimliği * |
| `ACTUAL_FLAG` | VARCHAR2 |  | Kayıt türü: gerçekleşen, bütçe, taahhüt * |
| `PERIOD_NAME` | VARCHAR2 |  | Dönem adı * |
| `PERIOD_YEAR` | NUMBER |  | Dönem yılı * |
| `PERIOD_NUM` | NUMBER |  | Dönem numarası * |
| `BUDGET_VERSION_ID` | NUMBER |  | Bütçe sürümü * |
| `ENTERED_DR` | NUMBER |  | Borç (işlem para birimi) * |
| `ENTERED_CR` | NUMBER |  | Alacak (işlem para birimi) * |
| `ACCOUNTED_DR` | NUMBER |  | Borç (defter para birimi) * |
| `ACCOUNTED_CR` | NUMBER |  | Alacak (defter para birimi) * |
| `STATUS_CODE` | VARCHAR2 |  | Durum kodu * |
| `RESULT_CODE` | VARCHAR2 |  | Sonuç kodu * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `LEDGER_ID` | [`GL_LEDGERS`](#gl_ledgers) | LEDGER_ID ile eşleşir |
| `CODE_COMBINATION_ID` | [`GL_CODE_COMBINATIONS`](#gl_code_combinations) | CODE_COMBINATION_ID ile eşleşir |

## GL_SUMMARY_TEMPLATES

Özet hesap şablonları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `TEMPLATE_ID` | NUMBER |  | Şablon |
| `TEMPLATE_NAME` | VARCHAR2 |  | Şablon adı |
| `CONCATENATED_DESCRIPTION` | VARCHAR2 |  | Birleşik açıklama |
| `LEDGER_ID` | NUMBER |  | Defter |
| `START_ACTUALS_PERIOD_NAME` | VARCHAR2 |  | Gerçekleşenlerin başladığı dönem |
| `DESCRIPTION` | VARCHAR2 |  | Açıklama |
| `STATUS` | VARCHAR2 |  | Durum |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `LEDGER_ID` | [`GL_LEDGERS`](#gl_ledgers) | LEDGER_ID ile eşleşir |

## GL_ACCESS_SETS

Defter erişim kümeleri

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ACCESS_SET_ID` | NUMBER |  | Defter erişim kümesi |
| `CHART_OF_ACCOUNTS_ID` | NUMBER |  | Hesap planı |
| `NAME` | VARCHAR2 |  | Ad * |
| `DESCRIPTION` | VARCHAR2 |  | Açıklama * |
| `PERIOD_SET_NAME` | VARCHAR2 |  | Takvim * |
| `ACCOUNTED_PERIOD_TYPE` | VARCHAR2 |  | Defterin dönem türü * |
| `SECURITY_SEGMENT_CODE` | VARCHAR2 |  | Kısıtlanan segment * |
| `DEFAULT_LEDGER_ID` | NUMBER |  | Varsayılan defter * |
| `ENABLED_FLAG` | VARCHAR2 |  | Etkin işareti * |
| `AUTOMATICALLY_CREATED_FLAG` | VARCHAR2 |  | Sistem mi oluşturdu? * |

## GL_JE_LINES_RECON

Yevmiye satırlarının mutabakatı

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `JGZZ_RECON_REF` | VARCHAR2 |  | Mutabakat referansı |
| `JGZZ_RECON_DATE` | DATE |  | Mutabakat tarihi |
| `JE_HEADER_ID` | NUMBER |  | Yevmiye fişi |
| `JE_LINE_NUM` | NUMBER |  | Yevmiye satır numarası |
| `JGZZ_RECON_ID` | NUMBER |  | Mutabakat kaydı * |
| `JGZZ_RECON_STATUS` | VARCHAR2 |  | Mutabakat durumu * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `JE_HEADER_ID` | [`GL_JE_HEADERS`](#gl_je_headers) | JE_HEADER_ID ile eşleşir |

## GL_ALLOC_BATCHES

Dağıtım (allocation) toplu işleri

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ALLOCATION_BATCH_ID` | NUMBER |  | Dağıtım toplu işi (GL) * |
| `NAME` | VARCHAR2 |  | Ad * |
| `CHART_OF_ACCOUNTS_ID` | NUMBER |  | Hesap planı * |
| `VALIDATION_STATUS` | VARCHAR2 |  | Doğrulama durumu * |
| `ACTUAL_FLAG` | VARCHAR2 |  | Kayıt türü: gerçekleşen, bütçe, taahhüt * |
| `DESCRIPTION` | VARCHAR2 |  | Açıklama * |

## GL_RECURRING_HEADERS

Yinelenen yevmiye başlıkları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `RECURRING_HEADER_ID` | NUMBER |  | Yinelenen yevmiye * |
| `RECURRING_BATCH_ID` | NUMBER |  | Yinelenen yevmiye toplu işi * |
| `NAME` | VARCHAR2 |  | Ad * |
| `LEDGER_ID` | NUMBER |  | Defter * |
| `JE_CATEGORY_NAME` | VARCHAR2 |  | Yevmiye kategorisi (kod) * |
| `CURRENCY_CODE` | VARCHAR2 |  | Para birimi * |
| `ENABLED_FLAG` | VARCHAR2 |  | Etkin işareti * |
| `START_DATE_ACTIVE` | DATE |  | Etkinliğin başlangıç tarihi * |
| `END_DATE_ACTIVE` | DATE |  | Etkinliğin bitiş tarihi * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `LEDGER_ID` | [`GL_LEDGERS`](#gl_ledgers) | LEDGER_ID ile eşleşir |
| `CURRENCY_CODE` | [`FND_CURRENCIES`](21-kurulus.md#fnd_currencies) | CURRENCY_CODE ile eşleşir |
