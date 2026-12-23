# Alt Defter Muhasebesi (XLA) Modülü

[← Ana sayfa](../README.md) · 9 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`XLA_TRANSACTION_ENTITIES`](#xla_transaction_entities) | Alt defter hareketinin kimliği (fatura, ödeme, tahsilat) | 10 |
| [`XLA_EVENTS`](#xla_events) | Muhasebe olayları | 11 |
| [`XLA_AE_HEADERS`](#xla_ae_headers) | Alt defter fişi başlıkları | 27 |
| [`XLA_AE_LINES`](#xla_ae_lines) | Alt defter fişi satırları | 27 |
| [`XLA_DISTRIBUTION_LINKS`](#xla_distribution_links) | Alt defter satırı ile hareket dağıtımı bağlantısı | 20 |
| [`XLA_ACCOUNTING_ERRORS`](#xla_accounting_errors) | Muhasebeleştirme hataları | 14 |
| [`XLA_ENTITY_ID_MAPPINGS`](#xla_entity_id_mappings) | Kimlik sütunlarının kaynak alan karşılıkları | 6 |
| [`XLA_EVENT_TYPES_TL`](#xla_event_types_tl) | Muhasebe olay türleri | 6 |
| [`XLA_TRIAL_BALANCES`](#xla_trial_balances) | Açık hesap mizanı (borçlar) verisi | 8 |

## XLA_TRANSACTION_ENTITIES

Alt defter hareketinin kimliği (fatura, ödeme, tahsilat)

**Birincil anahtar:** `ENTITY_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ENTITY_ID` | NUMBER |  | Kaynak belge kimliği |
| `APPLICATION_ID` | NUMBER |  | Uygulama kimliği |
| `ENTITY_CODE` | VARCHAR2 |  | Belge türü (AP_INVOICES, AP_PAYMENTS, TRANSACTIONS, RECEIPTS, ADJUSTMENTS gibi) |
| `TRANSACTION_NUMBER` | VARCHAR2 |  | Hareket numarası |
| `LEDGER_ID` | NUMBER |  | Defter |
| `SOURCE_ID_INT_2` | NUMBER |  | Kaynak kimliği 2 |
| `SOURCE_ID_INT_3` | NUMBER |  | Kaynak kimliği 3 |
| `SECURITY_ID_INT_2` | NUMBER |  | Güvenlik kimliği 2 |
| `SOURCE_ID_INT_1` | NUMBER |  | Kaynak belgenin kimliği (fatura, ödeme veya tahsilat) |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `APPLICATION_ID` | [`FND_APPLICATION`](22-sistem.md#fnd_application) | APPLICATION_ID ile eşleşir |
| `LEDGER_ID` | [`GL_LEDGERS`](01-genel-muhasebe.md#gl_ledgers) | LEDGER_ID ile eşleşir |

## XLA_EVENTS

Muhasebe olayları

> Sorgularda görülen, açıklaması yazılmayan alanlar: `BUDGETARY_CONTROL_FLAG`

**Birincil anahtar:** `EVENT_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `EVENT_ID` | NUMBER |  | Olay |
| `APPLICATION_ID` | NUMBER |  | Uygulama kimliği |
| `ENTITY_ID` | NUMBER |  | Kaynak belge kimliği |
| `EVENT_TYPE_CODE` | VARCHAR2 |  | Olay türü kodu |
| `EVENT_STATUS_CODE` | VARCHAR2 |  | Olay durumu (U işlenmedi, P işlendi, I eksik, N işlem gerekmez) |
| `EVENT_DATE` | DATE |  | Olay tarihi |
| `PROCESS_STATUS_CODE` | VARCHAR2 |  | İşleme durumu |
| `EVENT_NUMBER` | NUMBER |  | Olay numarası |
| `TRANSACTION_DATE` | DATE |  | Hareket tarihi |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `APPLICATION_ID` | [`FND_APPLICATION`](22-sistem.md#fnd_application) | APPLICATION_ID ile eşleşir |
| `ENTITY_ID` | [`XLA_TRANSACTION_ENTITIES`](#xla_transaction_entities) | ENTITY_ID ile eşleşir |

## XLA_AE_HEADERS

Alt defter fişi başlıkları

**Birincil anahtar:** `AE_HEADER_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AE_HEADER_ID` | NUMBER |  | Alt defter fişi |
| `APPLICATION_ID` | NUMBER |  | Uygulama kimliği |
| `ACCOUNTING_DATE` | DATE |  | Muhasebe tarihi |
| `ENTITY_ID` | NUMBER |  | Kaynak belge kimliği |
| `GL_TRANSFER_STATUS_CODE` | VARCHAR2 |  | Muhasebeye aktarma durumu |
| `PERIOD_NAME` | VARCHAR2 |  | Dönem adı |
| `JE_CATEGORY_NAME` | VARCHAR2 |  | Yevmiye kategorisi (kod) |
| `EVENT_ID` | NUMBER |  | Olay |
| `GL_TRANSFER_DATE` | DATE |  | Muhasebeye aktarılma tarihi |
| `DOC_SEQUENCE_VALUE` | NUMBER |  | Belge sıra numarası |
| `DESCRIPTION` | VARCHAR2 |  | Açıklama |
| `PRODUCT_RULE_CODE` | VARCHAR2 |  | Ürün kural kodu |
| `ACCOUNTING_ENTRY_TYPE_CODE` | VARCHAR2 |  | Muhasebe kaydının türü |
| `LEDGER_ID` | NUMBER |  | Defter |
| `ACCOUNTING_ENTRY_STATUS_CODE` | VARCHAR2 |  | Muhasebe kaydının durumu (F kesin, D taslak, I geçersiz) |
| `EVENT_TYPE_CODE` | VARCHAR2 |  | Olay türü kodu |
| `BALANCE_TYPE_CODE` | VARCHAR2 |  | Bakiye türü |
| `COMPLETED_DATE` | DATE |  | Bitiş zamanı |
| `GROUP_ID` | NUMBER |  | Grup |
| `REQUEST_ID` | NUMBER |  | Eşzamanlı istek |
| `UPG_BATCH_ID` | NUMBER |  | Yükseltme toplu işi |
| `CLOSE_ACCT_SEQ_VALUE` | VARCHAR2 |  | Kapanış sıra değeri |
| `DOC_SEQUENCE_ID` | NUMBER |  | Belge numara serisi |
| `PROGRAM_UPDATE_DATE` | DATE |  | Programın güncelleme tarihi |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |
| `LAST_UPDATE_DATE` | DATE |  | Son değişiklik tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `APPLICATION_ID` | [`FND_APPLICATION`](22-sistem.md#fnd_application) | APPLICATION_ID ile eşleşir |
| `ENTITY_ID` | [`XLA_TRANSACTION_ENTITIES`](#xla_transaction_entities) | ENTITY_ID ile eşleşir |
| `EVENT_ID` | [`XLA_EVENTS`](#xla_events) | EVENT_ID ile eşleşir |
| `LEDGER_ID` | [`GL_LEDGERS`](01-genel-muhasebe.md#gl_ledgers) | LEDGER_ID ile eşleşir |
| `DOC_SEQUENCE_ID` | [`FND_DOCUMENT_SEQUENCES`](22-sistem.md#fnd_document_sequences) | DOC_SEQUENCE_ID ile eşleşir |

## XLA_AE_LINES

Alt defter fişi satırları

> Sorgularda görülen, açıklaması yazılmayan alanlar: `BUSINESS_CLASS_CODE`

**Birincil anahtar:** `AE_HEADER_ID`, `AE_LINE_NUM`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AE_HEADER_ID` | NUMBER |  | Alt defter fişi |
| `AE_LINE_NUM` | NUMBER |  | Alt defter fişi satır numarası |
| `CODE_COMBINATION_ID` | NUMBER |  | Hesap birleşimi kimliği |
| `APPLICATION_ID` | NUMBER |  | Uygulama kimliği |
| `ACCOUNTED_DR` | NUMBER |  | Borç (defter para birimi) |
| `ENTERED_CR` | NUMBER |  | Alacak (işlem para birimi) |
| `ENTERED_DR` | NUMBER |  | Borç (işlem para birimi) |
| `ACCOUNTED_CR` | NUMBER |  | Alacak (defter para birimi) |
| `GL_SL_LINK_ID` | NUMBER |  | Alt defter bağlantı numarası |
| `DESCRIPTION` | VARCHAR2 |  | Açıklama |
| `ACCOUNTING_CLASS_CODE` | VARCHAR2 |  | Muhasebe sınıfı |
| `GL_SL_LINK_TABLE` | VARCHAR2 |  | Alt defter bağlantı tablosu |
| `CURRENCY_CODE` | VARCHAR2 |  | Para birimi |
| `CURRENCY_CONVERSION_DATE` | DATE |  | Döviz kuru tarihi |
| `CURRENCY_CONVERSION_RATE` | NUMBER |  | Döviz kuru değeri |
| `DISPLAYED_LINE_NUMBER` | NUMBER |  | Görünen satır numarası |
| `LEDGER_ID` | NUMBER |  | Defter |
| `PARTY_ID` | NUMBER |  | Taraf |
| `PARTY_TYPE_CODE` | VARCHAR2 |  | Taraf türü kodu (C müşteri, S tedarikçi) |
| `PARTY_SITE_ID` | NUMBER |  | Tarafın adresi |
| `ACCOUNTING_DATE` | DATE |  | Muhasebe tarihi |
| `CURRENCY_CONVERSION_TYPE` | VARCHAR2 |  | Döviz kuru türü |
| `JGZZ_RECON_REF` | VARCHAR2 |  | Mutabakat referansı |
| `SOURCE_ID` | NUMBER |  | Kaynak kayıt |
| `SOURCE_TABLE` | VARCHAR2 |  | Kaynak tablo |
| `ENCUMBRANCE_TYPE_ID` | NUMBER |  | Taahhüt türü kimliği * |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AE_HEADER_ID` | [`XLA_AE_HEADERS`](#xla_ae_headers) | AE_HEADER_ID ile eşleşir |
| `CODE_COMBINATION_ID` | [`GL_CODE_COMBINATIONS`](01-genel-muhasebe.md#gl_code_combinations) | CODE_COMBINATION_ID ile eşleşir |
| `APPLICATION_ID` | [`FND_APPLICATION`](22-sistem.md#fnd_application) | APPLICATION_ID ile eşleşir |
| `CURRENCY_CODE` | [`FND_CURRENCIES`](21-kurulus.md#fnd_currencies) | CURRENCY_CODE ile eşleşir |
| `LEDGER_ID` | [`GL_LEDGERS`](01-genel-muhasebe.md#gl_ledgers) | LEDGER_ID ile eşleşir |
| `PARTY_ID` | [`HZ_PARTIES`](06-musteri.md#hz_parties) | PARTY_ID ile eşleşir |
| `PARTY_SITE_ID` | [`HZ_PARTY_SITES`](06-musteri.md#hz_party_sites) | PARTY_SITE_ID ile eşleşir |
| `ENCUMBRANCE_TYPE_ID` | [`GL_ENCUMBRANCE_TYPES`](01-genel-muhasebe.md#gl_encumbrance_types) | ENCUMBRANCE_TYPE_ID ile eşleşir |

## XLA_DISTRIBUTION_LINKS

Alt defter satırı ile hareket dağıtımı bağlantısı

> Sorgularda görülen, açıklaması yazılmayan alanlar: `ACCOUNTING_LINE_TYPE_CODE`, `SOURCE_DISTRIBUTION_ID_CHAR_4`, `SOURCE_DISTRIBUTION_ID_NUM_5`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AE_HEADER_ID` | NUMBER |  | Alt defter fişi |
| `AE_LINE_NUM` | NUMBER |  | Alt defter fişi satır numarası |
| `SOURCE_DISTRIBUTION_TYPE` | VARCHAR2 |  | Kaynak dağıtım türü |
| `APPLICATION_ID` | NUMBER |  | Uygulama kimliği |
| `ACCOUNTING_LINE_CODE` | VARCHAR2 |  | Muhasebe satır kuralı |
| `EVENT_ID` | NUMBER |  | Olay |
| `EVENT_CLASS_CODE` | VARCHAR2 |  | Olay sınıfı |
| `EVENT_TYPE_CODE` | VARCHAR2 |  | Olay türü kodu |
| `LINE_DEFINITION_CODE` | VARCHAR2 |  | Satır tanımı |
| `ROUNDING_CLASS_CODE` | VARCHAR2 |  | Yuvarlama sınıfı |
| `UNROUNDED_ACCOUNTED_CR` | NUMBER |  | Yuvarlanmamış alacak (defter para birimi) |
| `UNROUNDED_ENTERED_CR` | NUMBER |  | Yuvarlanmamış alacak (işlem para birimi) |
| `UNROUNDED_ACCOUNTED_DR` | NUMBER |  | Yuvarlanmamış borç (defter para birimi) |
| `UNROUNDED_ENTERED_DR` | NUMBER |  | Yuvarlanmamış borç (işlem para birimi) |
| `SOURCE_DISTRIBUTION_ID_NUM_2` | NUMBER |  | Kaynak dağıtım numarası 2 |
| `APPLIED_TO_DISTRIBUTION_TYPE` | VARCHAR2 |  | Uygulanan dağıtımın türü |
| `APPLIED_TO_ENTITY_CODE` | VARCHAR2 |  | Uygulanan belgenin türü |
| `REF_AE_HEADER_ID` | NUMBER |  | Referans alt defter fişi |
| `TEMP_LINE_NUM` | NUMBER |  | Geçici satır numarası |
| `SOURCE_DISTRIBUTION_ID_NUM_1` | NUMBER |  | Kaynak dağıtımın kimliği |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AE_HEADER_ID` | [`XLA_AE_HEADERS`](#xla_ae_headers) | AE_HEADER_ID ile eşleşir |
| `APPLICATION_ID` | [`FND_APPLICATION`](22-sistem.md#fnd_application) | APPLICATION_ID ile eşleşir |
| `EVENT_ID` | [`XLA_EVENTS`](#xla_events) | EVENT_ID ile eşleşir |

## XLA_ACCOUNTING_ERRORS

Muhasebeleştirme hataları

> Sorgularda görülen, açıklaması yazılmayan alanlar: `ACCOUNTING_BATCH_ID`, `ACCOUNTING_ERROR_ID`, `ERROR_SOURCE_CODE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `EVENT_ID` | NUMBER |  | Olay |
| `AE_LINE_NUM` | NUMBER |  | Alt defter fişi satır numarası |
| `APPLICATION_ID` | NUMBER |  | Uygulama kimliği |
| `ENCODED_MSG` | VARCHAR2 |  | Kodlanmış mesaj |
| `MESSAGE_NUMBER` | NUMBER |  | Mesaj numarası |
| `AE_HEADER_ID` | NUMBER |  | Alt defter fişi |
| `ENTITY_ID` | NUMBER |  | Kaynak belge kimliği |
| `LEDGER_ID` | NUMBER |  | Defter |
| `REQUEST_ID` | NUMBER |  | Eşzamanlı istek |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |
| `LAST_UPDATED_BY` | NUMBER |  | Son değiştiren kullanıcı |
| `LAST_UPDATE_DATE` | DATE |  | Son değişiklik tarihi |
| `LAST_UPDATE_LOGIN` | NUMBER |  | Son değişiklik oturumu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `EVENT_ID` | [`XLA_EVENTS`](#xla_events) | EVENT_ID ile eşleşir |
| `APPLICATION_ID` | [`FND_APPLICATION`](22-sistem.md#fnd_application) | APPLICATION_ID ile eşleşir |
| `AE_HEADER_ID` | [`XLA_AE_HEADERS`](#xla_ae_headers) | AE_HEADER_ID ile eşleşir |
| `ENTITY_ID` | [`XLA_TRANSACTION_ENTITIES`](#xla_transaction_entities) | ENTITY_ID ile eşleşir |
| `LEDGER_ID` | [`GL_LEDGERS`](01-genel-muhasebe.md#gl_ledgers) | LEDGER_ID ile eşleşir |

## XLA_ENTITY_ID_MAPPINGS

Kimlik sütunlarının kaynak alan karşılıkları

> Sorgularda görülen, açıklaması yazılmayan alanlar: `SOURCE_ID_COL_NAME_3`, `SOURCE_ID_COL_NAME_4`, `TRANSACTION_ID_COL_NAME_3`, `TRANSACTION_ID_COL_NAME_4`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `APPLICATION_ID` | NUMBER |  | Uygulama kimliği |
| `ENTITY_CODE` | VARCHAR2 |  | Belge türü kodu (kaynak) |
| `SOURCE_ID_COL_NAME_2` | VARCHAR2 |  | Kaynak kimliğinin durduğu sütun 2 |
| `TRANSACTION_ID_COL_NAME_2` | VARCHAR2 |  | Kaynak tablodaki kimlik sütunu 2 |
| `SOURCE_ID_COL_NAME_1` | VARCHAR2 |  | Kaynak kimliğinin durduğu sütun 1 (SOURCE_ID_INT_1 gibi) |
| `TRANSACTION_ID_COL_NAME_1` | VARCHAR2 |  | Kaynak tablodaki kimlik sütunu 1 (INVOICE_ID gibi) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `APPLICATION_ID` | [`FND_APPLICATION`](22-sistem.md#fnd_application) | APPLICATION_ID ile eşleşir |

## XLA_EVENT_TYPES_TL

Muhasebe olay türleri

> Her dil için ayrı satır vardır: `LANGUAGE = USERENV('LANG')` süzgeci yazın.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `EVENT_TYPE_CODE` | VARCHAR2 |  | Olay türü kodu |
| `LANGUAGE` | VARCHAR2 |  | Dil |
| `APPLICATION_ID` | NUMBER |  | Uygulama kimliği |
| `NAME` | VARCHAR2 |  | Ad |
| `ENTITY_CODE` | VARCHAR2 |  | Belge türü kodu (kaynak) |
| `EVENT_CLASS_CODE` | VARCHAR2 |  | Olay sınıfı * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `APPLICATION_ID` | [`FND_APPLICATION`](22-sistem.md#fnd_application) | APPLICATION_ID ile eşleşir |

## XLA_TRIAL_BALANCES

Açık hesap mizanı (borçlar) verisi

> Sorgularda görülen, açıklaması yazılmayan alanlar: `DIFF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ACCTD_ROUNDED_CR` | NUMBER |  | Alacak (yuvarlanmış, defter para birimi) |
| `ACCTD_ROUNDED_DR` | NUMBER |  | Borç (yuvarlanmış, defter para birimi) |
| `APPLIED_TO_ENTITY_ID` | NUMBER |  | Uygulanan belgenin kimliği |
| `CODE_COMBINATION_ID` | NUMBER |  | Hesap birleşimi kimliği |
| `DEFINITION_CODE` | VARCHAR2 |  | Rapor tanımı |
| `ENTITY_ID` | NUMBER |  | Kaynak belge kimliği |
| `PARTY_ID` | NUMBER |  | Taraf |
| `SOURCE_ENTITY_ID` | NUMBER |  | Kaynak belge (mizan) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CODE_COMBINATION_ID` | [`GL_CODE_COMBINATIONS`](01-genel-muhasebe.md#gl_code_combinations) | CODE_COMBINATION_ID ile eşleşir |
| `ENTITY_ID` | [`XLA_TRANSACTION_ENTITIES`](#xla_transaction_entities) | ENTITY_ID ile eşleşir |
| `PARTY_ID` | [`HZ_PARTIES`](06-musteri.md#hz_parties) | PARTY_ID ile eşleşir |
