# Nakit Yönetimi (CE) Modülü

[← Ana sayfa](../README.md) · 11 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`CE_BANK_ACCOUNTS`](#ce_bank_accounts) | Şirketin banka hesapları | 15 |
| [`CE_BANK_ACCT_USES_ALL`](#ce_bank_acct_uses_all) | Banka hesabının faaliyet birimlerinde kullanımı | 9 |
| [`CE_BANK_BRANCHES_V`](#ce_bank_branches_v) | Banka ve şube görünümü | 12 |
| [`CE_GL_ACCOUNTS_CCID`](#ce_gl_accounts_ccid) | Banka hesabının muhasebe hesapları | 13 |
| [`CE_STATEMENT_HEADERS`](#ce_statement_headers) | Banka ekstresi başlıkları | 10 |
| [`CE_STATEMENT_LINES`](#ce_statement_lines) | Banka ekstresi satırları | 11 |
| [`CE_STATEMENT_RECONCILS_ALL`](#ce_statement_reconcils_all) | Ekstre satırlarının mutabakatı | 8 |
| [`CE_STATEMENT_HEADERS_INT`](#ce_statement_headers_int) | Ekstre aktarım başlıkları | 8 |
| [`CE_STATEMENT_LINES_INTERFACE`](#ce_statement_lines_interface) | Ekstre aktarım satırları | 12 |
| [`CE_PAYMENT_DOCUMENTS`](#ce_payment_documents) | Ödeme belgeleri (çek stokları) | 8 |
| [`CE_CASHFLOWS`](#ce_cashflows) | Nakit akış kayıtları | 10 |

## CE_BANK_ACCOUNTS

Şirketin banka hesapları

> Sorgularda görülen, açıklaması yazılmayan alanlar: `ACCOUNT_CLASSIFICATION`, `ACCOUNT_OWNER_ORG_ID`, `AP_USE_ALLOWED_FLAG`, `AR_USE_ALLOWED_FLAG`, `FX_CHARGE_CCID`, `IBAN_NUMBER`, `MULTI_CURRENCY_ALLOWED_FLAG`, `SHORT_ACCOUNT_NAME`

**Birincil anahtar:** `BANK_ACCOUNT_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BANK_ACCOUNT_ID` | NUMBER |  | Banka hesabı |
| `BANK_ACCOUNT_NAME` | VARCHAR2 |  | Banka hesabı adı |
| `BANK_BRANCH_ID` | NUMBER |  | Banka şubesi |
| `BANK_ACCOUNT_NUM` | VARCHAR2 |  | Banka hesap numarası |
| `CURRENCY_CODE` | VARCHAR2 |  | Para birimi |
| `BANK_ID` | NUMBER |  | Banka |
| `MASKED_ACCOUNT_NUM` | VARCHAR2 |  | Maskeli hesap numarası |
| `ASSET_CODE_COMBINATION_ID` | NUMBER |  | Varlık hesabı |
| `BANK_ACCOUNT_NAME_ALT` | VARCHAR2 |  | Banka hesabı diğer adı |
| `MASKED_IBAN` | VARCHAR2 |  | Maskeli IBAN |
| `ACCOUNT_OWNER_PARTY_ID` | NUMBER |  | Hesap sahibinin taraf kimliği * |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |
| `LAST_UPDATED_BY` | NUMBER |  | Son değiştiren kullanıcı |
| `LAST_UPDATE_DATE` | DATE |  | Son değişiklik tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CURRENCY_CODE` | [`FND_CURRENCIES`](21-kurulus.md#fnd_currencies) | CURRENCY_CODE ile eşleşir |
| `ASSET_CODE_COMBINATION_ID` | [`GL_CODE_COMBINATIONS`](01-genel-muhasebe.md#gl_code_combinations) | CODE_COMBINATION_ID ile eşleşir |

## CE_BANK_ACCT_USES_ALL

Banka hesabının faaliyet birimlerinde kullanımı

> Bütün faaliyet birimlerini birlikte tutar: `ORG_ID` süzgeci yazın.

**Birincil anahtar:** `BANK_ACCT_USE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BANK_ACCT_USE_ID` | NUMBER |  | Banka hesabı kullanımı |
| `BANK_ACCOUNT_ID` | NUMBER |  | Banka hesabı |
| `ORG_ID` | NUMBER |  | Faaliyet birimi (org_id) |
| `AP_USE_ENABLE_FLAG` | VARCHAR2 |  | Borçlarda kullanılabilir mi? |
| `AR_USE_ENABLE_FLAG` | VARCHAR2 |  | Alacaklarda kullanılabilir mi? |
| `LEGAL_ENTITY_ID` | NUMBER |  | Tüzel kişi * |
| `PAY_USE_ENABLE_FLAG` | VARCHAR2 |  | Bordroda kullanılabilir mi? * |
| `XTR_USE_ENABLE_FLAG` | VARCHAR2 |  | Hazinede kullanılabilir mi? * |
| `END_DATE` | DATE |  | Bitiş tarihi * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BANK_ACCOUNT_ID` | [`CE_BANK_ACCOUNTS`](#ce_bank_accounts) | BANK_ACCOUNT_ID ile eşleşir |
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | ORGANIZATION_ID ile eşleşir |
| `LEGAL_ENTITY_ID` | [`XLE_ENTITY_PROFILES`](21-kurulus.md#xle_entity_profiles) | LEGAL_ENTITY_ID ile eşleşir |

## CE_BANK_BRANCHES_V

Banka ve şube görünümü

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BANK_NAME` | VARCHAR2 |  | Banka adı |
| `BRANCH_PARTY_ID` | NUMBER |  | Şubenin taraf kimliği |
| `BANK_BRANCH_NAME` | VARCHAR2 |  | Şube adı |
| `BRANCH_NUMBER` | VARCHAR2 |  | Şube kodu |
| `EFT_SWIFT_CODE` | VARCHAR2 |  | SWIFT kodu |
| `BANK_NUMBER` | VARCHAR2 |  | Banka kodu |
| `BANK_BRANCH_TYPE` | VARCHAR2 |  | Şube türü |
| `BANK_PARTY_ID` | NUMBER |  | Bankanın taraf kimliği |
| `BANK_BRANCH_NAME_ALT` | VARCHAR2 |  | Şubenin diğer adı |
| `BANK_HOME_COUNTRY` | VARCHAR2 |  | Bankanın ülkesi |
| `BANK_NAME_ALT` | VARCHAR2 |  | Bankanın diğer adı |
| `COUNTRY` | VARCHAR2 |  | Ülke |

## CE_GL_ACCOUNTS_CCID

Banka hesabının muhasebe hesapları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BANK_ACCT_USE_ID` | NUMBER |  | Banka hesabı kullanımı |
| `AP_ASSET_CCID` | NUMBER |  | Borçlardaki varlık hesabı |
| `AR_ASSET_CCID` | NUMBER |  | Alacaklardaki varlık hesabı |
| `ASSET_CODE_COMBINATION_ID` | NUMBER |  | Varlık hesabı |
| `BANK_CHARGES_CCID` | NUMBER |  | Banka masrafı hesabı |
| `ON_ACCOUNT_CCID` | NUMBER |  | Avans (mahsup edilmemiş) hesabı |
| `REMITTANCE_CCID` | NUMBER |  | Bankaya verilen tahsilat hesabı |
| `UNAPPLIED_CCID` | NUMBER |  | Uygulanmamış tahsilat hesabı |
| `UNIDENTIFIED_CCID` | NUMBER |  | Kime ait olduğu bilinmeyen tahsilat hesabı |
| `XTR_ASSET_CCID` | NUMBER |  | Hazine varlık hesabı |
| `BANK_ERRORS_CCID` | NUMBER |  | Banka hataları hesabı * |
| `CASH_CLEARING_CCID` | NUMBER |  | Yoldaki para (geçici) hesabı * |
| `FUTURE_DATED_PAYMENT_CCID` | NUMBER |  | Vadeli ödeme hesabı * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BANK_ACCT_USE_ID` | [`CE_BANK_ACCT_USES_ALL`](#ce_bank_acct_uses_all) | BANK_ACCT_USE_ID ile eşleşir |
| `ASSET_CODE_COMBINATION_ID` | [`GL_CODE_COMBINATIONS`](01-genel-muhasebe.md#gl_code_combinations) | CODE_COMBINATION_ID ile eşleşir |

## CE_STATEMENT_HEADERS

Banka ekstresi başlıkları

**Birincil anahtar:** `STATEMENT_HEADER_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `STATEMENT_HEADER_ID` | NUMBER |  | Ekstre |
| `STATEMENT_NUMBER` | VARCHAR2 |  | Ekstre numarası |
| `STATEMENT_DATE` | DATE |  | Ekstre tarihi |
| `BANK_ACCOUNT_ID` | NUMBER |  | Banka hesabı |
| `CONTROL_BEGIN_BALANCE` | NUMBER |  | Ekstre açılış bakiyesi |
| `CONTROL_END_BALANCE` | NUMBER |  | Ekstre kapanış bakiyesi |
| `GL_DATE` | DATE |  | Muhasebe (GL) tarihi |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |
| `LAST_UPDATED_BY` | NUMBER |  | Son değiştiren kullanıcı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BANK_ACCOUNT_ID` | [`CE_BANK_ACCOUNTS`](#ce_bank_accounts) | BANK_ACCOUNT_ID ile eşleşir |

## CE_STATEMENT_LINES

Banka ekstresi satırları

**Birincil anahtar:** `STATEMENT_LINE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `STATEMENT_LINE_ID` | NUMBER |  | Ekstre satırı |
| `BANK_TRX_NUMBER` | VARCHAR2 |  | Banka hareket numarası |
| `LINE_NUMBER` | NUMBER |  | Satır no |
| `STATEMENT_HEADER_ID` | NUMBER |  | Ekstre |
| `STATUS` | VARCHAR2 |  | Durum |
| `AMOUNT` | NUMBER |  | Tutar |
| `TRX_CODE` | VARCHAR2 |  | Banka hareket kodu |
| `TRX_DATE` | DATE |  | Fatura (işlem) tarihi |
| `TRX_TYPE` | VARCHAR2 |  | Belge türü |
| `CURRENCY_CODE` | VARCHAR2 |  | Para birimi |
| `ORIGINAL_AMOUNT` | NUMBER |  | İlk tutar (işlem) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `STATEMENT_HEADER_ID` | [`CE_STATEMENT_HEADERS`](#ce_statement_headers) | STATEMENT_HEADER_ID ile eşleşir |
| `CURRENCY_CODE` | [`FND_CURRENCIES`](21-kurulus.md#fnd_currencies) | CURRENCY_CODE ile eşleşir |

## CE_STATEMENT_RECONCILS_ALL

Ekstre satırlarının mutabakatı

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `STATEMENT_LINE_ID` | NUMBER |  | Ekstre satırı |
| `REFERENCE_ID` | NUMBER |  | Referans kaydı |
| `REFERENCE_TYPE` | VARCHAR2 |  | Referans türü |
| `CURRENT_RECORD_FLAG` | VARCHAR2 |  | Son durum kaydı mı? |
| `STATUS_FLAG` | VARCHAR2 |  | Durum işareti |
| `AUTO_RECONCILED_FLAG` | VARCHAR2 |  | Otomatik mi eşleşti? * |
| `REQUEST_ID` | NUMBER |  | Eşzamanlı istek * |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `STATEMENT_LINE_ID` | [`CE_STATEMENT_LINES`](#ce_statement_lines) | STATEMENT_LINE_ID ile eşleşir |

## CE_STATEMENT_HEADERS_INT

Ekstre aktarım başlıkları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BANK_ACCOUNT_NUM` | VARCHAR2 |  | Banka hesap numarası |
| `CURRENCY_CODE` | VARCHAR2 |  | Para birimi |
| `STATEMENT_NUMBER` | VARCHAR2 |  | Ekstre numarası |
| `STATEMENT_DATE` | DATE |  | Ekstre tarihi * |
| `CONTROL_BEGIN_BALANCE` | NUMBER |  | Ekstre açılış bakiyesi * |
| `CONTROL_END_BALANCE` | NUMBER |  | Ekstre kapanış bakiyesi * |
| `RECORD_STATUS_FLAG` | VARCHAR2 |  | Aktarım durumu * |
| `ORG_ID` | NUMBER |  | Faaliyet birimi (org_id) * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CURRENCY_CODE` | [`FND_CURRENCIES`](21-kurulus.md#fnd_currencies) | CURRENCY_CODE ile eşleşir |
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | ORGANIZATION_ID ile eşleşir |

## CE_STATEMENT_LINES_INTERFACE

Ekstre aktarım satırları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BANK_ACCOUNT_NUM` | VARCHAR2 |  | Banka hesap numarası * |
| `STATEMENT_NUMBER` | VARCHAR2 |  | Ekstre numarası * |
| `LINE_NUMBER` | NUMBER |  | Satır no * |
| `TRX_DATE` | DATE |  | Fatura (işlem) tarihi * |
| `TRX_CODE` | VARCHAR2 |  | Banka hareket kodu * |
| `EFFECTIVE_DATE` | DATE |  | Yürürlük tarihi * |
| `TRX_TEXT` | VARCHAR2 |  | Hareket açıklaması * |
| `INVOICE_TEXT` | VARCHAR2 |  | Bankanın verdiği fatura numarası * |
| `CUSTOMER_TEXT` | VARCHAR2 |  | Bankanın verdiği müşteri adı * |
| `AMOUNT` | NUMBER |  | Tutar * |
| `CURRENCY_CODE` | VARCHAR2 |  | Para birimi * |
| `BANK_TRX_NUMBER` | VARCHAR2 |  | Banka hareket numarası * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CURRENCY_CODE` | [`FND_CURRENCIES`](21-kurulus.md#fnd_currencies) | CURRENCY_CODE ile eşleşir |

## CE_PAYMENT_DOCUMENTS

Ödeme belgeleri (çek stokları)

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PAYMENT_DOCUMENT_ID` | NUMBER |  | Ödeme belgesi (çek stoku) |
| `PAYMENT_DOCUMENT_NAME` | VARCHAR2 |  | Ödeme belgesi adı |
| `ATTRIBUTE_CATEGORY` | VARCHAR2 |  | Açıklayıcı alan bağlamı * |
| `FORMAT_CODE` | VARCHAR2 |  | Biçim kodu * |
| `INTERNAL_BANK_ACCOUNT_ID` | NUMBER |  | Şirketin banka hesabı * |
| `FIRST_AVAILABLE_DOCUMENT_NUM` | NUMBER |  | İlk kullanılabilir çek numarası * |
| `LAST_AVAILABLE_DOCUMENT_NUMBER` | NUMBER |  | Son kullanılabilir çek numarası * |
| `INACTIVE_DATE` | DATE |  | Pasif olma tarihi * |

## CE_CASHFLOWS

Nakit akış kayıtları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CASHFLOW_AMOUNT` | NUMBER |  | Nakit akış tutarı |
| `CASHFLOW_CURRENCY_CODE` | VARCHAR2 |  | Nakit akış para birimi |
| `CASHFLOW_ID` | NUMBER |  | Nakit akış kaydı |
| `BANK_TRXN_NUMBER` | VARCHAR2 |  | Banka işlem numarası |
| `BASE_AMOUNT` | NUMBER |  | Tutar (şirket para birimi) |
| `CASHFLOW_BANK_ACCOUNT_ID` | NUMBER |  | Nakit akışının banka hesabı |
| `CASHFLOW_DATE` | DATE |  | Nakit akış tarihi |
| `CASHFLOW_DIRECTION` | VARCHAR2 |  | Nakit akış yönü |
| `CASHFLOW_LEGAL_ENTITY_ID` | NUMBER |  | Nakit akışının tüzel kişisi |
| `CASHFLOW_STATUS_CODE` | VARCHAR2 |  | Nakit akış durumu |
