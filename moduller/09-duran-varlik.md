# Duran Varlık (FA) Modülü

[← Ana sayfa](../README.md) · 20 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`FA_ADDITIONS_B`](#fa_additions_b) | Duran varlıklar | 12 |
| [`FA_ADDITIONS_TL`](#fa_additions_tl) | Duran varlık açıklamaları | 3 |
| [`FA_BOOKS`](#fa_books) | Varlığın defterlerdeki mali bilgisi | 15 |
| [`FA_BOOK_CONTROLS`](#fa_book_controls) | Varlık defteri tanımları | 9 |
| [`FA_CATEGORIES_B`](#fa_categories_b) | Varlık kategorileri | 6 |
| [`FA_CATEGORY_BOOKS`](#fa_category_books) | Kategorinin defter hesapları | 5 |
| [`FA_ASSET_HISTORY`](#fa_asset_history) | Varlığın kategori ve birim geçmişi | 7 |
| [`FA_DISTRIBUTION_HISTORY`](#fa_distribution_history) | Varlığın yer, zimmet ve gider hesabı geçmişi | 11 |
| [`FA_TRANSACTION_HEADERS`](#fa_transaction_headers) | Varlık hareketleri | 8 |
| [`FA_ADJUSTMENTS`](#fa_adjustments) | Varlık muhasebe kayıtları | 9 |
| [`FA_RETIREMENTS`](#fa_retirements) | Varlık elden çıkarmaları | 17 |
| [`FA_DEPRN_SUMMARY`](#fa_deprn_summary) | Varlık bazında amortisman özeti | 7 |
| [`FA_DEPRN_DETAIL`](#fa_deprn_detail) | Dağıtım bazında amortisman ayrıntısı | 9 |
| [`FA_DEPRN_PERIODS`](#fa_deprn_periods) | Amortisman dönemleri | 8 |
| [`FA_LOCATIONS`](#fa_locations) | Varlık yerleri | 6 |
| [`FA_MASS_ADDITIONS`](#fa_mass_additions) | Toplu varlık ekleme kayıtları | 27 |
| [`FA_ASSET_INVOICES`](#fa_asset_invoices) | Varlığın fatura bağlantıları | 10 |
| [`FA_ASSET_KEYWORDS`](#fa_asset_keywords) | Varlık anahtarları | 3 |
| [`FA_METHODS`](#fa_methods) | Amortisman yöntemleri | 8 |
| [`FA_LOOKUPS`](#fa_lookups) | Varlık kod listeleri | 5 |

## FA_ADDITIONS_B

Duran varlıklar

> Sorgularda görülen, açıklaması yazılmayan alanlar: `CURRENT_UNITS`, `NEW_USED`, `OWNED_LEASED`, `PARENT_ASSET_ID`, `PROPERTY_1245_1250_CODE`, `PROPERTY_TYPE_CODE`

**Birincil anahtar:** `ASSET_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ASSET_ID` | NUMBER |  | Varlık kimliği |
| `ASSET_NUMBER` | VARCHAR2 |  | Varlık numarası |
| `ASSET_KEY_CCID` | NUMBER |  | Varlık anahtarı |
| `ASSET_TYPE` | VARCHAR2 |  | Varlık türü |
| `TAG_NUMBER` | VARCHAR2 |  | Etiket numarası |
| `IN_USE_FLAG` | VARCHAR2 |  | Kullanımda mı? |
| `SERIAL_NUMBER` | VARCHAR2 |  | Seri numarası |
| `ASSET_CATEGORY_ID` | NUMBER |  | Varlık kategorisi |
| `MANUFACTURER_NAME` | VARCHAR2 |  | Üretici adı |
| `MODEL_NUMBER` | VARCHAR2 |  | Model numarası |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |
| `LAST_UPDATED_BY` | NUMBER |  | Son değiştiren kullanıcı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ASSET_CATEGORY_ID` | [`FA_CATEGORIES_B`](#fa_categories_b) | CATEGORY_ID ile eşleşir |

## FA_ADDITIONS_TL

Duran varlık açıklamaları

> Her dil için ayrı satır vardır: `LANGUAGE = USERENV('LANG')` süzgeci yazın.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ASSET_ID` | NUMBER |  | Varlık kimliği |
| `DESCRIPTION` | VARCHAR2 |  | Açıklama |
| `LANGUAGE` | VARCHAR2 |  | Dil |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ASSET_ID` | [`FA_ADDITIONS_B`](#fa_additions_b) | ASSET_ID ile eşleşir |

## FA_BOOKS

Varlığın defterlerdeki mali bilgisi

> Sorgularda görülen, açıklaması yazılmayan alanlar: `ADJUSTED_COST`, `ADJUSTED_RATE`, `BONUS_RULE`, `GROUP_ASSET_ID`, `PRORATE_DATE`, `RECOVERABLE_COST`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BOOK_TYPE_CODE` | VARCHAR2 |  | Varlık defteri |
| `ASSET_ID` | NUMBER |  | Varlık kimliği |
| `DATE_PLACED_IN_SERVICE` | DATE |  | Hizmete alınma tarihi |
| `COST` | NUMBER |  | Maliyet |
| `DATE_INEFFECTIVE` | DATE |  | Yürürlük bitiş anı |
| `PERIOD_COUNTER_FULLY_RETIRED` | NUMBER |  | Tamamen elden çıkarıldığı dönem sayacı |
| `DEPRN_METHOD_CODE` | VARCHAR2 |  | Amortisman yöntemi |
| `LIFE_IN_MONTHS` | NUMBER |  | Ömür (ay) |
| `DATE_EFFECTIVE` | DATE |  | Yürürlük başlangıç anı |
| `TRANSACTION_HEADER_ID_IN` | NUMBER |  | Kaydı açan varlık hareketi |
| `ORIGINAL_COST` | NUMBER |  | İlk maliyet |
| `SALVAGE_VALUE` | NUMBER |  | Hurda değeri |
| `TRANSACTION_HEADER_ID_OUT` | NUMBER |  | Kaydı kapatan varlık hareketi |
| `DEPRECIATE_FLAG` | VARCHAR2 |  | Amortisman ayrılsın mı? |
| `PRORATE_CONVENTION_CODE` | VARCHAR2 |  | Amortisman başlangıç kuralı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BOOK_TYPE_CODE` | [`FA_BOOK_CONTROLS`](#fa_book_controls) | BOOK_TYPE_CODE ile eşleşir |
| `ASSET_ID` | [`FA_ADDITIONS_B`](#fa_additions_b) | ASSET_ID ile eşleşir |

## FA_BOOK_CONTROLS

Varlık defteri tanımları

**Birincil anahtar:** `BOOK_TYPE_CODE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BOOK_TYPE_CODE` | VARCHAR2 |  | Varlık defteri |
| `DISTRIBUTION_SOURCE_BOOK` | VARCHAR2 |  | Dağıtımın kaynak defteri |
| `SET_OF_BOOKS_ID` | NUMBER |  | Defter kimliği (11i, SOB) |
| `BOOK_CLASS` | VARCHAR2 |  | Defter sınıfı |
| `BOOK_TYPE_NAME` | VARCHAR2 |  | Varlık defteri adı |
| `CURRENT_FISCAL_YEAR` | NUMBER |  | Geçerli mali yıl |
| `ACCOUNTING_FLEX_STRUCTURE` | NUMBER |  | Hesap yapısı numarası |
| `FISCAL_YEAR_NAME` | VARCHAR2 |  | Mali yıl tanımı |
| `INITIAL_PERIOD_COUNTER` | NUMBER |  | İlk dönem sayacı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `SET_OF_BOOKS_ID` | [`GL_LEDGERS`](01-genel-muhasebe.md#gl_ledgers) | LEDGER_ID ile eşleşir |

## FA_CATEGORIES_B

Varlık kategorileri

**Birincil anahtar:** `CATEGORY_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CATEGORY_ID` | NUMBER |  | Kategori |
| `ENABLED_FLAG` | VARCHAR2 |  | Etkin işareti * |
| `END_DATE_ACTIVE` | DATE |  | Etkinliğin bitiş tarihi * |
| `START_DATE_ACTIVE` | DATE |  | Etkinliğin başlangıç tarihi * |
| `SEGMENT1` | VARCHAR2 |  | Birinci segment |
| `SEGMENT2` | VARCHAR2 |  | İkinci segment |

## FA_CATEGORY_BOOKS

Kategorinin defter hesapları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BOOK_TYPE_CODE` | VARCHAR2 |  | Varlık defteri |
| `CATEGORY_ID` | NUMBER |  | Kategori |
| `ASSET_COST_ACCT` | VARCHAR2 |  | Varlık maliyet hesabı |
| `CIP_COST_ACCT` | VARCHAR2 |  | Yapılmakta olan yatırım hesabı |
| `DEPRN_RESERVE_ACCT` | VARCHAR2 |  | Birikmiş amortisman hesabı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BOOK_TYPE_CODE` | [`FA_BOOK_CONTROLS`](#fa_book_controls) | BOOK_TYPE_CODE ile eşleşir |
| `CATEGORY_ID` | [`FA_CATEGORIES_B`](#fa_categories_b) | CATEGORY_ID ile eşleşir |

## FA_ASSET_HISTORY

Varlığın kategori ve birim geçmişi

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ASSET_ID` | NUMBER |  | Varlık kimliği |
| `CATEGORY_ID` | NUMBER |  | Kategori |
| `DATE_EFFECTIVE` | DATE |  | Yürürlük başlangıç anı |
| `DATE_INEFFECTIVE` | DATE |  | Yürürlük bitiş anı |
| `ASSET_TYPE` | VARCHAR2 |  | Varlık türü |
| `UNITS` | NUMBER |  | Birim sayısı |
| `TRANSACTION_HEADER_ID_IN` | NUMBER |  | Kaydı açan varlık hareketi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ASSET_ID` | [`FA_ADDITIONS_B`](#fa_additions_b) | ASSET_ID ile eşleşir |
| `CATEGORY_ID` | [`FA_CATEGORIES_B`](#fa_categories_b) | CATEGORY_ID ile eşleşir |

## FA_DISTRIBUTION_HISTORY

Varlığın yer, zimmet ve gider hesabı geçmişi

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CODE_COMBINATION_ID` | NUMBER |  | Hesap birleşimi kimliği |
| `ASSET_ID` | NUMBER |  | Varlık kimliği |
| `DATE_INEFFECTIVE` | DATE |  | Yürürlük bitiş anı |
| `BOOK_TYPE_CODE` | VARCHAR2 |  | Varlık defteri |
| `DISTRIBUTION_ID` | NUMBER |  | Dağıtım kimliği |
| `DATE_EFFECTIVE` | DATE |  | Yürürlük başlangıç anı |
| `LOCATION_ID` | NUMBER |  | Varlık yeri |
| `UNITS_ASSIGNED` | NUMBER |  | Atanan varlık birimi |
| `ASSIGNED_TO` | VARCHAR2 |  | Atandığı kişi |
| `TRANSACTION_HEADER_ID_IN` | NUMBER |  | Kaydı açan varlık hareketi |
| `TRANSACTION_HEADER_ID_OUT` | NUMBER |  | Kaydı kapatan varlık hareketi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CODE_COMBINATION_ID` | [`GL_CODE_COMBINATIONS`](01-genel-muhasebe.md#gl_code_combinations) | CODE_COMBINATION_ID ile eşleşir |
| `ASSET_ID` | [`FA_ADDITIONS_B`](#fa_additions_b) | ASSET_ID ile eşleşir |
| `BOOK_TYPE_CODE` | [`FA_BOOK_CONTROLS`](#fa_book_controls) | BOOK_TYPE_CODE ile eşleşir |
| `LOCATION_ID` | [`FA_LOCATIONS`](#fa_locations) | LOCATION_ID ile eşleşir |

## FA_TRANSACTION_HEADERS

Varlık hareketleri

**Birincil anahtar:** `TRANSACTION_HEADER_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `TRANSACTION_HEADER_ID` | NUMBER |  | Varlık hareketi |
| `ASSET_ID` | NUMBER |  | Varlık kimliği |
| `DATE_EFFECTIVE` | DATE |  | Yürürlük başlangıç anı |
| `BOOK_TYPE_CODE` | VARCHAR2 |  | Varlık defteri |
| `TRANSACTION_TYPE_CODE` | VARCHAR2 |  | Hareket türü kodu |
| `EVENT_ID` | NUMBER |  | Olay |
| `TRANSACTION_DATE_ENTERED` | DATE |  | Hareketin girildiği tarih |
| `TRANSACTION_NAME` | VARCHAR2 |  | Hareket adı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ASSET_ID` | [`FA_ADDITIONS_B`](#fa_additions_b) | ASSET_ID ile eşleşir |
| `BOOK_TYPE_CODE` | [`FA_BOOK_CONTROLS`](#fa_book_controls) | BOOK_TYPE_CODE ile eşleşir |
| `EVENT_ID` | [`XLA_EVENTS`](02-alt-defter.md#xla_events) | EVENT_ID ile eşleşir |

## FA_ADJUSTMENTS

Varlık muhasebe kayıtları

> Sorgularda görülen, açıklaması yazılmayan alanlar: `ADJUSTMENT_LINE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ADJUSTMENT_TYPE` | VARCHAR2 |  | Düzeltme türü |
| `BOOK_TYPE_CODE` | VARCHAR2 |  | Varlık defteri |
| `DEBIT_CREDIT_FLAG` | VARCHAR2 |  | Borç mu alacak mı? |
| `DISTRIBUTION_ID` | NUMBER |  | Dağıtım kimliği |
| `PERIOD_COUNTER_CREATED` | NUMBER |  | Oluşturulduğu dönem sayacı |
| `ADJUSTMENT_AMOUNT` | NUMBER |  | Düzeltme tutarı |
| `ASSET_ID` | NUMBER |  | Varlık kimliği |
| `SOURCE_TYPE_CODE` | VARCHAR2 |  | Kaynak türü kodu |
| `TRANSACTION_HEADER_ID` | NUMBER |  | Varlık hareketi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BOOK_TYPE_CODE` | [`FA_BOOK_CONTROLS`](#fa_book_controls) | BOOK_TYPE_CODE ile eşleşir |
| `ASSET_ID` | [`FA_ADDITIONS_B`](#fa_additions_b) | ASSET_ID ile eşleşir |
| `TRANSACTION_HEADER_ID` | [`FA_TRANSACTION_HEADERS`](#fa_transaction_headers) | TRANSACTION_HEADER_ID ile eşleşir |

## FA_RETIREMENTS

Varlık elden çıkarmaları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `RETIREMENT_ID` | NUMBER |  | Elden çıkarma kaydı * |
| `BOOK_TYPE_CODE` | VARCHAR2 |  | Varlık defteri * |
| `ASSET_ID` | NUMBER |  | Varlık kimliği * |
| `TRANSACTION_HEADER_ID_IN` | NUMBER |  | Kaydı açan varlık hareketi * |
| `TRANSACTION_HEADER_ID_OUT` | NUMBER |  | Kaydı kapatan varlık hareketi * |
| `DATE_RETIRED` | DATE |  | Elden çıkarma tarihi * |
| `DATE_EFFECTIVE` | DATE |  | Yürürlük başlangıç anı * |
| `COST_RETIRED` | NUMBER |  | Elden çıkarılan maliyet * |
| `UNITS` | NUMBER |  | Birim sayısı * |
| `STATUS` | VARCHAR2 |  | Durum * |
| `PROCEEDS_OF_SALE` | NUMBER |  | Satış bedeli * |
| `COST_OF_REMOVAL` | NUMBER |  | Sökme ve kaldırma maliyeti * |
| `GAIN_LOSS_AMOUNT` | NUMBER |  | Kâr veya zarar * |
| `NBV_RETIRED` | NUMBER |  | Elden çıkarılan net defter değeri * |
| `RETIREMENT_TYPE_CODE` | VARCHAR2 |  | Elden çıkarma türü * |
| `REFERENCE_NUM` | VARCHAR2 |  | Referans numarası * |
| `SOLD_TO` | VARCHAR2 |  | Satılan kişi veya kuruluş * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BOOK_TYPE_CODE` | [`FA_BOOK_CONTROLS`](#fa_book_controls) | BOOK_TYPE_CODE ile eşleşir |
| `ASSET_ID` | [`FA_ADDITIONS_B`](#fa_additions_b) | ASSET_ID ile eşleşir |

## FA_DEPRN_SUMMARY

Varlık bazında amortisman özeti

**Birincil anahtar:** `ASSET_ID`, `BOOK_TYPE_CODE`, `PERIOD_COUNTER`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ASSET_ID` | NUMBER |  | Varlık kimliği |
| `BOOK_TYPE_CODE` | VARCHAR2 |  | Varlık defteri |
| `PERIOD_COUNTER` | NUMBER |  | Dönem sayacı |
| `DEPRN_RESERVE` | NUMBER |  | Birikmiş amortisman |
| `YTD_DEPRN` | NUMBER |  | Yılbaşından bugüne amortisman |
| `DEPRN_AMOUNT` | NUMBER |  | Dönem amortismanı |
| `DEPRN_RUN_DATE` | DATE |  | Amortisman çalıştırma tarihi * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ASSET_ID` | [`FA_ADDITIONS_B`](#fa_additions_b) | ASSET_ID ile eşleşir |
| `BOOK_TYPE_CODE` | [`FA_BOOK_CONTROLS`](#fa_book_controls) | BOOK_TYPE_CODE ile eşleşir |

## FA_DEPRN_DETAIL

Dağıtım bazında amortisman ayrıntısı

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PERIOD_COUNTER` | NUMBER |  | Dönem sayacı |
| `ASSET_ID` | NUMBER |  | Varlık kimliği |
| `BOOK_TYPE_CODE` | VARCHAR2 |  | Varlık defteri |
| `DISTRIBUTION_ID` | NUMBER |  | Dağıtım kimliği |
| `ADDITION_COST_TO_CLEAR` | NUMBER |  | Aktarılacak ek maliyet |
| `COST` | NUMBER |  | Maliyet |
| `DEPRN_RESERVE` | NUMBER |  | Birikmiş amortisman |
| `DEPRN_SOURCE_CODE` | VARCHAR2 |  | Amortisman kaynağı |
| `EVENT_ID` | NUMBER |  | Olay |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ASSET_ID` | [`FA_ADDITIONS_B`](#fa_additions_b) | ASSET_ID ile eşleşir |
| `BOOK_TYPE_CODE` | [`FA_BOOK_CONTROLS`](#fa_book_controls) | BOOK_TYPE_CODE ile eşleşir |
| `EVENT_ID` | [`XLA_EVENTS`](02-alt-defter.md#xla_events) | EVENT_ID ile eşleşir |

## FA_DEPRN_PERIODS

Amortisman dönemleri

**Birincil anahtar:** `BOOK_TYPE_CODE`, `PERIOD_COUNTER`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BOOK_TYPE_CODE` | VARCHAR2 |  | Varlık defteri |
| `PERIOD_COUNTER` | NUMBER |  | Dönem sayacı |
| `PERIOD_NAME` | VARCHAR2 |  | Dönem adı |
| `PERIOD_CLOSE_DATE` | DATE |  | Dönemin kapanış tarihi |
| `PERIOD_OPEN_DATE` | DATE |  | Dönemin açılış tarihi |
| `FISCAL_YEAR` | NUMBER |  | Mali yıl |
| `CALENDAR_PERIOD_CLOSE_DATE` | DATE |  | Takvim dönemi kapanışı |
| `CALENDAR_PERIOD_OPEN_DATE` | DATE |  | Takvim dönemi başlangıcı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BOOK_TYPE_CODE` | [`FA_BOOK_CONTROLS`](#fa_book_controls) | BOOK_TYPE_CODE ile eşleşir |

## FA_LOCATIONS

Varlık yerleri

**Birincil anahtar:** `LOCATION_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOCATION_ID` | NUMBER |  | Varlık yeri |
| `ENABLED_FLAG` | VARCHAR2 |  | Etkin işareti * |
| `SUMMARY_FLAG` | VARCHAR2 |  | Özet hesap mı? * |
| `SEGMENT1` | VARCHAR2 |  | Birinci segment |
| `SEGMENT2` | VARCHAR2 |  | İkinci segment |
| `SEGMENT3` | VARCHAR2 |  | Üçüncü segment |

## FA_MASS_ADDITIONS

Toplu varlık ekleme kayıtları

> Sorgularda görülen, açıklaması yazılmayan alanlar: `ADD_TO_ASSET_ID`, `AMORTIZE_FLAG`, `ATTRIBUTE_CATEGORY_CODE`, `EXPENSE_CODE_COMBINATION_ID`, `FEEDER_SYSTEM_NAME`, `FIXED_ASSETS_UNITS`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ASSET_NUMBER` | VARCHAR2 |  | Varlık numarası |
| `BOOK_TYPE_CODE` | VARCHAR2 |  | Varlık defteri |
| `DESCRIPTION` | VARCHAR2 |  | Açıklama |
| `FIXED_ASSETS_COST` | NUMBER |  | Varlığın maliyeti |
| `MASS_ADDITION_ID` | NUMBER |  | Toplu ekleme kaydı |
| `POSTING_STATUS` | VARCHAR2 |  | Kaydetme durumu |
| `QUEUE_NAME` | VARCHAR2 |  | Kuyruk adı |
| `AP_DISTRIBUTION_LINE_NUMBER` | NUMBER |  | Dağıtım satır numarası (eski) |
| `ASSET_CATEGORY_ID` | NUMBER |  | Varlık kategorisi |
| `ASSET_TYPE` | VARCHAR2 |  | Varlık türü |
| `ASSIGNED_TO` | VARCHAR2 |  | Atandığı kişi |
| `DATE_PLACED_IN_SERVICE` | DATE |  | Hizmete alınma tarihi |
| `DEPRECIATE_FLAG` | VARCHAR2 |  | Amortisman ayrılsın mı? |
| `INVOICE_NUMBER` | VARCHAR2 |  | Fatura no |
| `LOCATION_ID` | NUMBER |  | Varlık yeri |
| `PO_NUMBER` | VARCHAR2 |  | Satınalma siparişi numarası |
| `PO_VENDOR_ID` | NUMBER |  | Siparişteki tedarikçi |
| `PROJECT_ID` | NUMBER |  | Proje |
| `SERIAL_NUMBER` | VARCHAR2 |  | Seri numarası |
| `TAG_NUMBER` | VARCHAR2 |  | Etiket numarası |
| `TASK_ID` | NUMBER |  | Görev |
| `ASSET_KEY_CCID` | NUMBER |  | Varlık anahtarı * |
| `INVOICE_DISTRIBUTION_ID` | NUMBER |  | Fatura dağıtımı * |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |
| `LAST_UPDATED_BY` | NUMBER |  | Son değiştiren kullanıcı |
| `LAST_UPDATE_DATE` | DATE |  | Son değişiklik tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BOOK_TYPE_CODE` | [`FA_BOOK_CONTROLS`](#fa_book_controls) | BOOK_TYPE_CODE ile eşleşir |
| `ASSET_CATEGORY_ID` | [`FA_CATEGORIES_B`](#fa_categories_b) | CATEGORY_ID ile eşleşir |
| `PROJECT_ID` | [`PA_PROJECTS_ALL`](19-proje.md#pa_projects_all) | PROJECT_ID ile eşleşir |
| `TASK_ID` | [`PA_TASKS`](19-proje.md#pa_tasks) | TASK_ID ile eşleşir |
| `INVOICE_DISTRIBUTION_ID` | [`AP_INVOICE_DISTRIBUTIONS_ALL`](03-borclar.md#ap_invoice_distributions_all) | INVOICE_DISTRIBUTION_ID ile eşleşir |

## FA_ASSET_INVOICES

Varlığın fatura bağlantıları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DESCRIPTION` | VARCHAR2 |  | Açıklama |
| `INVOICE_NUMBER` | VARCHAR2 |  | Fatura no |
| `PO_NUMBER` | VARCHAR2 |  | Satınalma siparişi numarası |
| `PO_VENDOR_ID` | NUMBER |  | Siparişteki tedarikçi |
| `FIXED_ASSETS_COST` | NUMBER |  | Varlığın maliyeti |
| `AP_DISTRIBUTION_LINE_NUMBER` | NUMBER |  | Dağıtım satır numarası (eski) |
| `ASSET_ID` | NUMBER |  | Varlık kimliği |
| `DATE_INEFFECTIVE` | DATE |  | Yürürlük bitiş anı |
| `INVOICE_DATE` | DATE |  | Fatura tarihi |
| `INVOICE_LINE_NUMBER` | NUMBER |  | Fatura satır numarası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ASSET_ID` | [`FA_ADDITIONS_B`](#fa_additions_b) | ASSET_ID ile eşleşir |

## FA_ASSET_KEYWORDS

Varlık anahtarları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CODE_COMBINATION_ID` | NUMBER |  | Varlık anahtarı kimliği * |
| `ENABLED_FLAG` | VARCHAR2 |  | Etkin işareti * |
| `SEGMENT1` | VARCHAR2 |  | Birinci segment * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CODE_COMBINATION_ID` | [`GL_CODE_COMBINATIONS`](01-genel-muhasebe.md#gl_code_combinations) | CODE_COMBINATION_ID ile eşleşir |

## FA_METHODS

Amortisman yöntemleri

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `METHOD_ID` | NUMBER |  | Yöntem kimliği * |
| `METHOD_CODE` | VARCHAR2 |  | Yöntem kodu * |
| `LIFE_IN_MONTHS` | NUMBER |  | Ömür (ay) * |
| `NAME` | VARCHAR2 |  | Ad * |
| `RATE_SOURCE_RULE` | VARCHAR2 |  | Oranın kaynağı (hesap, tablo) * |
| `DEPRN_BASIS_RULE` | VARCHAR2 |  | Amortisman esası (maliyet, net değer) * |
| `DEPRECIATE_LASTYEAR_FLAG` | VARCHAR2 |  | Son yılda amortisman ayrılsın mı? * |
| `STL_METHOD_FLAG` | VARCHAR2 |  | Doğrusal yöntem mi? * |

## FA_LOOKUPS

Varlık kod listeleri

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOOKUP_CODE` | VARCHAR2 |  | Kod |
| `LOOKUP_TYPE` | VARCHAR2 |  | Kod listesi türü |
| `MEANING` | VARCHAR2 |  | Anlamı |
| `DESCRIPTION` | VARCHAR2 |  | Açıklama * |
| `ENABLED_FLAG` | VARCHAR2 |  | Etkin işareti * |
