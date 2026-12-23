# Vergi (E-Business Tax) Modülü

[← Ana sayfa](../README.md) · 11 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`ZX_LINES`](#zx_lines) | Hesaplanan vergi satırları | 18 |
| [`ZX_LINES_DET_FACTORS`](#zx_lines_det_factors) | Vergi belirleme etkenleri | 18 |
| [`ZX_RATES_B`](#zx_rates_b) | Vergi oranları | 13 |
| [`ZX_RATES_TL`](#zx_rates_tl) | Vergi oranı adları | 4 |
| [`ZX_STATUS_B`](#zx_status_b) | Vergi durumları | 8 |
| [`ZX_TAXES_B`](#zx_taxes_b) | Vergiler | 8 |
| [`ZX_REGIMES_B`](#zx_regimes_b) | Vergi rejimleri | 5 |
| [`ZX_RULES_B`](#zx_rules_b) | Vergi kuralları | 12 |
| [`ZX_PARTY_TAX_PROFILE`](#zx_party_tax_profile) | Tarafların vergi profilleri | 15 |
| [`ZX_REGISTRATIONS`](#zx_registrations) | Vergi kayıtları (vergi numaraları) | 19 |
| [`ZX_ACCOUNTS`](#zx_accounts) | Vergi muhasebe hesapları | 8 |

## ZX_LINES

Hesaplanan vergi satırları

**Birincil anahtar:** `TAX_LINE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `TAX_LINE_ID` | NUMBER |  | Vergi satırı * |
| `APPLICATION_ID` | NUMBER |  | Uygulama kimliği |
| `ENTITY_CODE` | VARCHAR2 |  | Belge türü (AP_INVOICES, TRANSACTIONS, PURCHASE_ORDER gibi) |
| `TAX_RATE` | NUMBER |  | Vergi oranı |
| `TRX_ID` | NUMBER |  | Vergi hesaplanan belge |
| `TAX_RATE_CODE` | VARCHAR2 |  | Vergi oranı kodu |
| `TRX_LEVEL_TYPE` | VARCHAR2 |  | Belge düzeyi |
| `TRX_LINE_ID` | NUMBER |  | Belge satırı |
| `TAX` | VARCHAR2 |  | Vergi |
| `EVENT_CLASS_CODE` | VARCHAR2 |  | Olay sınıfı |
| `LINE_AMT` | NUMBER |  | Satır tutarı (vergi) |
| `TAX_AMT` | NUMBER |  | Hesaplanan vergi |
| `INTERNAL_ORGANIZATION_ID` | NUMBER |  | İç organizasyon * |
| `TAXABLE_AMT` | NUMBER |  | Vergi matrahı * |
| `TAX_AMT_FUNCL_CURR` | NUMBER |  | Hesaplanan vergi (defter para birimi) * |
| `TAXABLE_AMT_FUNCL_CURR` | NUMBER |  | Vergi matrahı (defter para birimi) * |
| `TRX_DATE` | DATE |  | Fatura (işlem) tarihi * |
| `CANCEL_FLAG` | VARCHAR2 |  | İptal mi? * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `APPLICATION_ID` | [`FND_APPLICATION`](22-sistem.md#fnd_application) | APPLICATION_ID ile eşleşir |
| `INTERNAL_ORGANIZATION_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | ORGANIZATION_ID ile eşleşir |

## ZX_LINES_DET_FACTORS

Vergi belirleme etkenleri

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `APPLICATION_ID` | NUMBER |  | Uygulama kimliği * |
| `ENTITY_CODE` | VARCHAR2 |  | Belge türü kodu (kaynak) * |
| `EVENT_CLASS_CODE` | VARCHAR2 |  | Olay sınıfı * |
| `TRX_ID` | NUMBER |  | Vergi hesaplanan belge * |
| `TRX_LINE_ID` | NUMBER |  | Belge satırı * |
| `TRX_LEVEL_TYPE` | VARCHAR2 |  | Belge düzeyi * |
| `INTERNAL_ORGANIZATION_ID` | NUMBER |  | İç organizasyon * |
| `TRX_NUMBER` | VARCHAR2 |  | Belge numarası * |
| `TRX_DATE` | DATE |  | Fatura (işlem) tarihi * |
| `LINE_AMT` | NUMBER |  | Satır tutarı (vergi) * |
| `TRX_BUSINESS_CATEGORY` | VARCHAR2 |  | Belgenin iş kategorisi * |
| `PRODUCT_FISC_CLASSIFICATION` | VARCHAR2 |  | Ürünün mali sınıfı * |
| `PRODUCT_CATEGORY` | VARCHAR2 |  | Ürün kategorisi * |
| `PRODUCT_TYPE` | VARCHAR2 |  | Ürün türü (mal, hizmet) * |
| `LINE_INTENDED_USE` | VARCHAR2 |  | Kullanım amacı * |
| `DEFAULT_TAXATION_COUNTRY` | VARCHAR2 |  | Vergilendirme ülkesi * |
| `INPUT_TAX_CLASSIFICATION_CODE` | VARCHAR2 |  | Alış vergi sınıfı * |
| `OUTPUT_TAX_CLASSIFICATION_CODE` | VARCHAR2 |  | Satış vergi sınıfı * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `APPLICATION_ID` | [`FND_APPLICATION`](22-sistem.md#fnd_application) | APPLICATION_ID ile eşleşir |

## ZX_RATES_B

Vergi oranları

> Sorgularda görülen, açıklaması yazılmayan alanlar: `DEFAULT_REC_RATE_CODE`, `RATE_TYPE_CODE`

**Birincil anahtar:** `TAX_RATE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `TAX_RATE_ID` | NUMBER |  | Vergi oranı kimliği |
| `TAX_RATE_CODE` | VARCHAR2 |  | Vergi oranı kodu |
| `PERCENTAGE_RATE` | NUMBER |  | Vergi oranı (yüzde) |
| `EFFECTIVE_TO` | DATE |  | Yürürlük bitişi |
| `ACTIVE_FLAG` | VARCHAR2 |  | Etkin mi? |
| `SOURCE_ID` | NUMBER |  | Kaynak kayıt |
| `EFFECTIVE_FROM` | DATE |  | Yürürlük başlangıcı * |
| `RECOVERY_TYPE_CODE` | VARCHAR2 |  | Vergi indirim türü * |
| `TAX_REGIME_CODE` | VARCHAR2 |  | Vergi rejimi * |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |
| `LAST_UPDATED_BY` | NUMBER |  | Son değiştiren kullanıcı |
| `LAST_UPDATE_DATE` | DATE |  | Son değişiklik tarihi |

## ZX_RATES_TL

Vergi oranı adları

> Her dil için ayrı satır vardır: `LANGUAGE = USERENV('LANG')` süzgeci yazın.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DESCRIPTION` | VARCHAR2 |  | Açıklama * |
| `TAX_RATE_ID` | NUMBER |  | Vergi oranı kimliği * |
| `TAX_RATE_NAME` | VARCHAR2 |  | Vergi oranının adı * |
| `LANGUAGE` | VARCHAR2 |  | Dil * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `TAX_RATE_ID` | [`ZX_RATES_B`](#zx_rates_b) | TAX_RATE_ID ile eşleşir |

## ZX_STATUS_B

Vergi durumları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `EFFECTIVE_FROM` | DATE |  | Yürürlük başlangıcı * |
| `EFFECTIVE_TO` | DATE |  | Yürürlük bitişi * |
| `TAX` | VARCHAR2 |  | Vergi * |
| `TAX_REGIME_CODE` | VARCHAR2 |  | Vergi rejimi * |
| `TAX_STATUS_CODE` | VARCHAR2 |  | Vergi durumu * |
| `TAX_STATUS_ID` | NUMBER |  | Vergi durumu kaydı * |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |

## ZX_TAXES_B

Vergiler

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `TAX_ID` | NUMBER |  | Vergi kimliği * |
| `TAX` | VARCHAR2 |  | Vergi * |
| `TAX_REGIME_CODE` | VARCHAR2 |  | Vergi rejimi * |
| `TAX_TYPE_CODE` | VARCHAR2 |  | Vergi türü * |
| `CONTENT_OWNER_ID` | NUMBER |  | Ayarın sahibi olan taraf * |
| `TAX_CURRENCY_CODE` | VARCHAR2 |  | Vergi para birimi * |
| `EFFECTIVE_FROM` | DATE |  | Yürürlük başlangıcı * |
| `EFFECTIVE_TO` | DATE |  | Yürürlük bitişi * |

## ZX_REGIMES_B

Vergi rejimleri

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `TAX_REGIME_ID` | NUMBER |  | Vergi rejimi kaydı * |
| `TAX_REGIME_CODE` | VARCHAR2 |  | Vergi rejimi * |
| `COUNTRY_CODE` | VARCHAR2 |  | Ülke kodu * |
| `EFFECTIVE_FROM` | DATE |  | Yürürlük başlangıcı * |
| `EFFECTIVE_TO` | DATE |  | Yürürlük bitişi * |

## ZX_RULES_B

Vergi kuralları

> Sorgularda görülen, açıklaması yazılmayan alanlar: `TAX_EVENT_CLASS_CODE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `APPLICATION_ID` | NUMBER |  | Uygulama kimliği * |
| `DET_FACTOR_TEMPL_CODE` | VARCHAR2 |  | Belirleyici etken şablonu * |
| `ENABLED_FLAG` | VARCHAR2 |  | Etkin işareti * |
| `PRIORITY` | NUMBER |  | Öncelik * |
| `RECORD_TYPE_CODE` | VARCHAR2 |  | Kayıt türü * |
| `RECOVERY_TYPE_CODE` | VARCHAR2 |  | Vergi indirim türü * |
| `SERVICE_TYPE_CODE` | VARCHAR2 |  | Hizmet türü * |
| `TAX` | VARCHAR2 |  | Vergi * |
| `TAX_REGIME_CODE` | VARCHAR2 |  | Vergi rejimi * |
| `TAX_RULE_CODE` | VARCHAR2 |  | Vergi kuralı kodu * |
| `TAX_RULE_ID` | NUMBER |  | Vergi kuralı * |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `APPLICATION_ID` | [`FND_APPLICATION`](22-sistem.md#fnd_application) | APPLICATION_ID ile eşleşir |

## ZX_PARTY_TAX_PROFILE

Tarafların vergi profilleri

**Birincil anahtar:** `PARTY_TAX_PROFILE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PARTY_TAX_PROFILE_ID` | NUMBER |  | Vergi profili |
| `PARTY_ID` | NUMBER |  | Taraf |
| `PARTY_TYPE_CODE` | VARCHAR2 |  | Taraf türü kodu (C müşteri, S tedarikçi) |
| `REP_REGISTRATION_NUMBER` | VARCHAR2 |  | Bildirilen vergi kayıt numarası |
| `TAX_CLASSIFICATION_CODE` | VARCHAR2 |  | Vergi sınıfı kodu |
| `ALLOW_OFFSET_TAX_FLAG` | VARCHAR2 |  | Mahsup vergisi uygulanabilir mi? |
| `COUNTRY_CODE` | VARCHAR2 |  | Ülke kodu |
| `INCLUSIVE_TAX_FLAG` | VARCHAR2 |  | Vergi dahil mi? |
| `ROUNDING_RULE_CODE` | VARCHAR2 |  | Yuvarlama kuralı |
| `PROCESS_FOR_APPLICABILITY_FLAG` | VARCHAR2 |  | Uygunluk için işlensin mi? |
| `REGISTRATION_TYPE_CODE` | VARCHAR2 |  | Vergi kaydı türü |
| `ROUNDING_LEVEL_CODE` | VARCHAR2 |  | Yuvarlama düzeyi |
| `SELF_ASSESS_FLAG` | VARCHAR2 |  | Kendi hesapladığımız vergi mi? |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |
| `LAST_UPDATE_DATE` | DATE |  | Son değişiklik tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PARTY_ID` | [`HZ_PARTIES`](06-musteri.md#hz_parties) | PARTY_ID ile eşleşir |

## ZX_REGISTRATIONS

Vergi kayıtları (vergi numaraları)

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `EFFECTIVE_FROM` | DATE |  | Yürürlük başlangıcı |
| `EFFECTIVE_TO` | DATE |  | Yürürlük bitişi |
| `REGISTRATION_NUMBER` | VARCHAR2 |  | Vergi kayıt numarası |
| `TAX_REGIME_CODE` | VARCHAR2 |  | Vergi rejimi |
| `TAX` | VARCHAR2 |  | Vergi |
| `DEFAULT_REGISTRATION_FLAG` | VARCHAR2 |  | Varsayılan vergi kaydı mı? |
| `PARTY_TAX_PROFILE_ID` | NUMBER |  | Vergi profili |
| `REGISTRATION_STATUS_CODE` | VARCHAR2 |  | Vergi kaydı durumu |
| `TAX_AUTHORITY_ID` | NUMBER |  | Vergi dairesi |
| `TAX_JURISDICTION_CODE` | VARCHAR2 |  | Vergi yetki alanı |
| `INCLUSIVE_TAX_FLAG` | VARCHAR2 |  | Vergi dahil mi? |
| `LEGAL_LOCATION_ID` | NUMBER |  | Yasal konum |
| `REGISTRATION_ID` | NUMBER |  | Vergi kaydı |
| `REGISTRATION_REASON_CODE` | VARCHAR2 |  | Vergi kaydı nedeni |
| `REGISTRATION_SOURCE_CODE` | VARCHAR2 |  | Vergi kaydı kaynağı |
| `REGISTRATION_TYPE_CODE` | VARCHAR2 |  | Vergi kaydı türü |
| `REP_PARTY_TAX_NAME` | VARCHAR2 |  | Bildirilen vergi adı |
| `ROUNDING_RULE_CODE` | VARCHAR2 |  | Yuvarlama kuralı |
| `SELF_ASSESS_FLAG` | VARCHAR2 |  | Kendi hesapladığımız vergi mi? |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PARTY_TAX_PROFILE_ID` | [`ZX_PARTY_TAX_PROFILE`](#zx_party_tax_profile) | PARTY_TAX_PROFILE_ID ile eşleşir |

## ZX_ACCOUNTS

Vergi muhasebe hesapları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `TAX_ACCOUNT_ENTITY_CODE` | VARCHAR2 |  | Vergi hesabının bağlı olduğu tür |
| `TAX_ACCOUNT_ENTITY_ID` | NUMBER |  | Vergi hesabının bağlı olduğu kayıt |
| `INTERNAL_ORGANIZATION_ID` | NUMBER |  | İç organizasyon |
| `INTERIM_TAX_CCID` | NUMBER |  | Geçici vergi hesabı |
| `LEDGER_ID` | NUMBER |  | Defter |
| `NON_REC_ACCOUNT_CCID` | NUMBER |  | İndirilemeyen vergi hesabı |
| `TAX_ACCOUNT_CCID` | NUMBER |  | Vergi hesabı (indirilecek veya hesaplanan) |
| `TAX_LIAB_ACCT_CCID` | NUMBER |  | Ödenecek vergi hesabı * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `LEDGER_ID` | [`GL_LEDGERS`](01-genel-muhasebe.md#gl_ledgers) | LEDGER_ID ile eşleşir |
| `TAX_ACCOUNT_CCID` | [`GL_CODE_COMBINATIONS`](01-genel-muhasebe.md#gl_code_combinations) | CODE_COMBINATION_ID ile eşleşir |
