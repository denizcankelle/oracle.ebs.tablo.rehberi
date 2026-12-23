# Tedarikçi ve Ödeme Bilgileri Modülü

[← Ana sayfa](../README.md) · 14 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`AP_SUPPLIERS`](#ap_suppliers) | Tedarikçiler (12 ve sonrası) | 43 |
| [`AP_SUPPLIER_SITES_ALL`](#ap_supplier_sites_all) | Tedarikçi adresleri (site) | 59 |
| [`AP_SUPPLIER_CONTACTS`](#ap_supplier_contacts) | Tedarikçi ilgili kişileri | 6 |
| [`PO_VENDORS`](#po_vendors) | 11i tedarikçileri (12'de görünüm) | 16 |
| [`PO_VENDOR_SITES_ALL`](#po_vendor_sites_all) | 11i tedarikçi adresleri (12'de görünüm) | 22 |
| [`PO_VENDOR_CONTACTS`](#po_vendor_contacts) | 11i tedarikçi ilgili kişileri | 9 |
| [`IBY_EXTERNAL_PAYEES_ALL`](#iby_external_payees_all) | Ödeme alıcıları | 9 |
| [`IBY_EXT_BANK_ACCOUNTS`](#iby_ext_bank_accounts) | Tedarikçi ve müşteri banka hesapları | 27 |
| [`IBY_PMT_INSTR_USES_ALL`](#iby_pmt_instr_uses_all) | Banka hesabının alıcıya atanması | 12 |
| [`IBY_ACCOUNT_OWNERS`](#iby_account_owners) | Banka hesabının sahipleri | 5 |
| [`IBY_EXT_PARTY_PMT_MTHDS`](#iby_ext_party_pmt_mthds) | Alıcının ödeme yöntemleri | 8 |
| [`IBY_PAYMENTS_ALL`](#iby_payments_all) | Oluşturulan ödemeler (Payments modülü) | 10 |
| [`IBY_DOCS_PAYABLE_ALL`](#iby_docs_payable_all) | Ödenecek belgeler | 13 |
| [`IBY_PAY_SERVICE_REQUESTS`](#iby_pay_service_requests) | Ödeme işlem istekleri | 6 |

## AP_SUPPLIERS

Tedarikçiler (12 ve sonrası)

> Sorgularda görülen, açıklaması yazılmayan alanlar: `ALLOW_SUBSTITUTE_RECEIPTS_FLAG`, `ALLOW_UNORDERED_RECEIPTS_FLAG`, `DAYS_EARLY_RECEIPT_ALLOWED`, `DAYS_LATE_RECEIPT_ALLOWED`, `ENFORCE_SHIP_TO_LOCATION_CODE`, `EXCLUDE_FREIGHT_FROM_DISCOUNT`, `INVOICE_AMOUNT_LIMIT`, `MIN_ORDER_AMOUNT`, `ORGANIZATION_TYPE_LOOKUP_CODE`, `PRICE_TOLERANCE`, `PURCHASING_HOLD_REASON`, `QTY_RCV_EXCEPTION_CODE`, `QTY_RCV_TOLERANCE`, `RECEIPT_DAYS_EXCEPTION_CODE`, `SMALL_BUSINESS_FLAG`, `TAX_REPORTING_NAME`, `TCA_SYNC_NUM_1099`, `TCA_SYNC_VAT_REG_NUM`, `TCA_SYNC_VENDOR_NAME`

**Birincil anahtar:** `VENDOR_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `VENDOR_ID` | NUMBER |  | Tedarikçi |
| `VENDOR_NAME` | VARCHAR2 |  | Tedarikçi adı |
| `VAT_REGISTRATION_NUM` | VARCHAR2 |  | Vergi kimlik numarası |
| `VENDOR_TYPE_LOOKUP_CODE` | VARCHAR2 |  | Tedarikçi türü |
| `PARTY_ID` | NUMBER |  | Taraf |
| `END_DATE_ACTIVE` | DATE |  | Etkinliğin bitiş tarihi |
| `NUM_1099` | VARCHAR2 |  | Vergi numarası (1099) |
| `PAYMENT_CURRENCY_CODE` | VARCHAR2 |  | Ödeme para birimi |
| `ENABLED_FLAG` | VARCHAR2 |  | Etkin işareti |
| `TERMS_ID` | NUMBER |  | Ödeme koşulu (borçlar) |
| `VENDOR_NAME_ALT` | VARCHAR2 |  | Tedarikçinin diğer adı |
| `EMPLOYEE_ID` | NUMBER |  | Çalışan |
| `PAY_DATE_BASIS_LOOKUP_CODE` | VARCHAR2 |  | Ödeme tarihi esası |
| `START_DATE_ACTIVE` | DATE |  | Etkinliğin başlangıç tarihi |
| `TERMS_DATE_BASIS` | VARCHAR2 |  | Vade başlangıç esası |
| `ALLOW_AWT_FLAG` | VARCHAR2 |  | Stopaj uygulanabilir mi? |
| `FEDERAL_REPORTABLE_FLAG` | VARCHAR2 |  | Vergi idaresine bildirilir mi? |
| `INSPECTION_REQUIRED_FLAG` | VARCHAR2 |  | Muayene gerekli mi? |
| `INVOICE_CURRENCY_CODE` | VARCHAR2 |  | Fatura para birimi |
| `MATCH_OPTION` | VARCHAR2 |  | Fatura eşleştirme seçeneği (sipariş, kabul) |
| `RECEIPT_REQUIRED_FLAG` | VARCHAR2 |  | Teslim alma gerekli mi? |
| `RECEIVING_ROUTING_ID` | NUMBER |  | Mal kabul rotası |
| `TYPE_1099` | VARCHAR2 |  | Vergi bildirim türü (1099) |
| `VAT_CODE` | VARCHAR2 |  | Vergi kodu (11i) |
| `BANK_ACCOUNT_NUM` | VARCHAR2 |  | Banka hesap numarası |
| `CUSTOMER_NUM` | VARCHAR2 |  | Müşteri numarası (ekstre) |
| `HOLD_ALL_PAYMENTS_FLAG` | VARCHAR2 |  | Bütün ödemeler durdurulsun mu? |
| `HOLD_FLAG` | VARCHAR2 |  | Engelli mi? |
| `INDIVIDUAL_1099` | VARCHAR2 |  | Kişisel vergi numarası |
| `OFFSET_TAX_FLAG` | VARCHAR2 |  | Mahsup vergisi mi? |
| `ONE_TIME_FLAG` | VARCHAR2 |  | Tek seferlik mi? |
| `STATE_REPORTABLE_FLAG` | VARCHAR2 |  | Eyalete bildirilir mi? |
| `AUTO_TAX_CALC_FLAG` | VARCHAR2 |  | Vergi otomatik hesaplansın mı? |
| `AWT_GROUP_ID` | NUMBER |  | Stopaj grubu |
| `HOLD_UNMATCHED_INVOICES_FLAG` | VARCHAR2 |  | Eşleşmeyen faturalar durdurulsun mu? |
| `PARENT_VENDOR_ID` | NUMBER |  | Ana tedarikçi |
| `PAY_AWT_GROUP_ID` | NUMBER |  | Ödeme stopaj grubu |
| `PAY_GROUP_LOOKUP_CODE` | VARCHAR2 |  | Ödeme grubu |
| `SEGMENT1` | VARCHAR2 |  | Tedarikçi numarası |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |
| `LAST_UPDATED_BY` | NUMBER |  | Son değiştiren kullanıcı |
| `LAST_UPDATE_DATE` | DATE |  | Son değişiklik tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PARTY_ID` | [`HZ_PARTIES`](06-musteri.md#hz_parties) | PARTY_ID ile eşleşir |
| `PAYMENT_CURRENCY_CODE` | [`FND_CURRENCIES`](21-kurulus.md#fnd_currencies) | CURRENCY_CODE ile eşleşir |
| `TERMS_ID` | [`AP_TERMS_TL`](03-borclar.md#ap_terms_tl) | TERM_ID ile eşleşir |
| `EMPLOYEE_ID` | [`PER_ALL_PEOPLE_F`](20-insan-kaynaklari.md#per_all_people_f) | PERSON_ID ile eşleşir |
| `INVOICE_CURRENCY_CODE` | [`FND_CURRENCIES`](21-kurulus.md#fnd_currencies) | CURRENCY_CODE ile eşleşir |

## AP_SUPPLIER_SITES_ALL

Tedarikçi adresleri (site)

> Bütün faaliyet birimlerini birlikte tutar: `ORG_ID` süzgeci yazın.

> Sorgularda görülen, açıklaması yazılmayan alanlar: `ALWAYS_TAKE_DISC_FLAG`, `AP_TAX_ROUNDING_RULE`, `CREATE_DEBIT_MEMO_FLAG`, `FOB_LOOKUP_CODE`, `FREIGHT_TERMS_LOOKUP_CODE`, `PAY_ON_RECEIPT_SUMMARY_CODE`, `PRIMARY_PAY_SITE_FLAG`, `SHIPPING_CONTROL`

**Birincil anahtar:** `VENDOR_SITE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `VENDOR_SITE_ID` | NUMBER |  | Tedarikçi adresi |
| `VENDOR_SITE_CODE` | VARCHAR2 |  | Tedarikçi adres kodu |
| `VENDOR_ID` | NUMBER |  | Tedarikçi |
| `ADDRESS_LINE1` | VARCHAR2 |  | Adresin 1. satırı |
| `ADDRESS_LINE2` | VARCHAR2 |  | Adresin 2. satırı |
| `ORG_ID` | NUMBER |  | Faaliyet birimi (org_id) |
| `COUNTRY` | VARCHAR2 |  | Ülke |
| `CITY` | VARCHAR2 |  | Şehir |
| `ADDRESS_LINE3` | VARCHAR2 |  | Adresin 3. satırı |
| `STATE` | VARCHAR2 |  | İl veya eyalet adı |
| `ZIP` | VARCHAR2 |  | Posta kodu bilgisi |
| `INACTIVE_DATE` | DATE |  | Pasif olma tarihi |
| `PAY_SITE_FLAG` | VARCHAR2 |  | Ödeme adresi mi? |
| `PURCHASING_SITE_FLAG` | VARCHAR2 |  | Satınalma adresi mi? |
| `VENDOR_SITE_CODE_ALT` | VARCHAR2 |  | Tedarikçi adresinin diğer adı |
| `PAY_GROUP_LOOKUP_CODE` | VARCHAR2 |  | Ödeme grubu |
| `RFQ_ONLY_SITE_FLAG` | VARCHAR2 |  | Yalnızca teklif adresi mi? |
| `TERMS_ID` | NUMBER |  | Ödeme koşulu (borçlar) |
| `ACCTS_PAY_CODE_COMBINATION_ID` | NUMBER |  | Satıcılar (borç) hesabı |
| `HOLD_ALL_PAYMENTS_FLAG` | VARCHAR2 |  | Bütün ödemeler durdurulsun mu? |
| `PREPAY_CODE_COMBINATION_ID` | NUMBER |  | Avans hesabı |
| `VAT_REGISTRATION_NUM` | VARCHAR2 |  | Vergi kimlik numarası |
| `ALLOW_AWT_FLAG` | VARCHAR2 |  | Stopaj uygulanabilir mi? |
| `AREA_CODE` | VARCHAR2 |  | Telefon alan kodu |
| `AWT_GROUP_ID` | NUMBER |  | Stopaj grubu |
| `COUNTY` | VARCHAR2 |  | İlçe |
| `FAX` | VARCHAR2 |  | Faks |
| `FAX_AREA_CODE` | VARCHAR2 |  | Faks alan kodu |
| `FUTURE_DATED_PAYMENT_CCID` | NUMBER |  | Vadeli ödeme hesabı |
| `PARTY_SITE_ID` | NUMBER |  | Tarafın adresi |
| `PCARD_SITE_FLAG` | VARCHAR2 |  | Satınalma kartı adresi mi? |
| `PHONE` | VARCHAR2 |  | Telefon |
| `PROVINCE` | VARCHAR2 |  | İl veya eyalet (kod) |
| `BILL_TO_LOCATION_ID` | NUMBER |  | Fatura yeri |
| `DISTRIBUTION_SET_ID` | NUMBER |  | Dağıtım kümesi |
| `EMAIL_ADDRESS` | VARCHAR2 |  | E-posta adresi |
| `INVOICE_CURRENCY_CODE` | VARCHAR2 |  | Fatura para birimi |
| `PAYMENT_CURRENCY_CODE` | VARCHAR2 |  | Ödeme para birimi |
| `PAY_DATE_BASIS_LOOKUP_CODE` | VARCHAR2 |  | Ödeme tarihi esası |
| `SHIP_TO_LOCATION_ID` | NUMBER |  | Teslim edilecek yer |
| `SUPPLIER_NOTIF_METHOD` | VARCHAR2 |  | Tedarikçiye bildirim yöntemi |
| `TERMS_DATE_BASIS` | VARCHAR2 |  | Vade başlangıç esası |
| `ADDRESS_LINE4` | VARCHAR2 |  | Adresin 4. satırı |
| `AUTO_TAX_CALC_FLAG` | VARCHAR2 |  | Vergi otomatik hesaplansın mı? |
| `HOLD_FUTURE_PAYMENTS_FLAG` | VARCHAR2 |  | Gelecek ödemeler durdurulsun mu? |
| `MATCH_OPTION` | VARCHAR2 |  | Fatura eşleştirme seçeneği (sipariş, kabul) |
| `PAY_ON_CODE` | VARCHAR2 |  | Otomatik fatura koşulu |
| `TAX_REPORTING_SITE_FLAG` | VARCHAR2 |  | Vergi bildirim adresi mi? |
| `VAT_CODE` | VARCHAR2 |  | Vergi kodu (11i) |
| `AMOUNT_INCLUDES_TAX_FLAG` | VARCHAR2 |  | Tutara vergi dahil mi? |
| `HOLD_UNMATCHED_INVOICES_FLAG` | VARCHAR2 |  | Eşleşmeyen faturalar durdurulsun mu? |
| `LOCATION_ID` | NUMBER |  | Yer kimliği |
| `OFFSET_TAX_FLAG` | VARCHAR2 |  | Mahsup vergisi mi? |
| `PAYMENT_PRIORITY` | NUMBER |  | Ödeme önceliği |
| `PAY_AWT_GROUP_ID` | NUMBER |  | Ödeme stopaj grubu |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |
| `LAST_UPDATED_BY` | NUMBER |  | Son değiştiren kullanıcı |
| `LAST_UPDATE_DATE` | DATE |  | Son değişiklik tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `VENDOR_ID` | [`AP_SUPPLIERS`](#ap_suppliers) | VENDOR_ID ile eşleşir |
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | ORGANIZATION_ID ile eşleşir |
| `TERMS_ID` | [`AP_TERMS_TL`](03-borclar.md#ap_terms_tl) | TERM_ID ile eşleşir |
| `ACCTS_PAY_CODE_COMBINATION_ID` | [`GL_CODE_COMBINATIONS`](01-genel-muhasebe.md#gl_code_combinations) | CODE_COMBINATION_ID ile eşleşir |
| `PARTY_SITE_ID` | [`HZ_PARTY_SITES`](06-musteri.md#hz_party_sites) | PARTY_SITE_ID ile eşleşir |
| `INVOICE_CURRENCY_CODE` | [`FND_CURRENCIES`](21-kurulus.md#fnd_currencies) | CURRENCY_CODE ile eşleşir |
| `PAYMENT_CURRENCY_CODE` | [`FND_CURRENCIES`](21-kurulus.md#fnd_currencies) | CURRENCY_CODE ile eşleşir |
| `SHIP_TO_LOCATION_ID` | [`HR_LOCATIONS_ALL`](21-kurulus.md#hr_locations_all) | LOCATION_ID ile eşleşir |

## AP_SUPPLIER_CONTACTS

Tedarikçi ilgili kişileri

> Sorgularda görülen, açıklaması yazılmayan alanlar: `PARTY`

**Birincil anahtar:** `VENDOR_CONTACT_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `VENDOR_CONTACT_ID` | NUMBER |  | Tedarikçi ilgili kişisi * |
| `PER_PARTY_ID` | NUMBER |  | İlgili kişinin taraf kimliği |
| `RELATIONSHIP_ID` | NUMBER |  | İlişki |
| `VENDOR_SITE_ID` | NUMBER |  | Tedarikçi adresi * |
| `ORG_PARTY_SITE_ID` | NUMBER |  | Tedarikçinin taraf adresi * |
| `INACTIVE_DATE` | DATE |  | Pasif olma tarihi * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `VENDOR_SITE_ID` | [`AP_SUPPLIER_SITES_ALL`](#ap_supplier_sites_all) | VENDOR_SITE_ID ile eşleşir |

## PO_VENDORS

11i tedarikçileri (12'de görünüm)

> Sürüm 12'de asıl kayıtlar `AP_SUPPLIERS` tablosundadır; bu ad geriye dönük uyumluluk için durur.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `VENDOR_NAME` | VARCHAR2 |  | Tedarikçi adı |
| `VENDOR_ID` | NUMBER |  | Tedarikçi |
| `VENDOR_TYPE_LOOKUP_CODE` | VARCHAR2 |  | Tedarikçi türü |
| `PAY_GROUP_LOOKUP_CODE` | VARCHAR2 |  | Ödeme grubu |
| `CUSTOMER_NUM` | VARCHAR2 |  | Müşteri numarası (ekstre) |
| `EMPLOYEE_ID` | NUMBER |  | Çalışan |
| `END_DATE_ACTIVE` | DATE |  | Etkinliğin bitiş tarihi |
| `NUM_1099` | VARCHAR2 |  | Vergi numarası (1099) |
| `PARENT_VENDOR_ID` | NUMBER |  | Ana tedarikçi |
| `PARTY_ID` | NUMBER |  | Taraf |
| `TERMS_ID` | NUMBER |  | Ödeme koşulu (borçlar) |
| `TYPE_1099` | VARCHAR2 |  | Vergi bildirim türü (1099) |
| `VAT_CODE` | VARCHAR2 |  | Vergi kodu (11i) |
| `VAT_REGISTRATION_NUM` | VARCHAR2 |  | Vergi kimlik numarası |
| `SEGMENT1` | VARCHAR2 |  | Tedarikçi numarası |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `VENDOR_ID` | [`AP_SUPPLIERS`](#ap_suppliers) | VENDOR_ID ile eşleşir |
| `EMPLOYEE_ID` | [`PER_ALL_PEOPLE_F`](20-insan-kaynaklari.md#per_all_people_f) | PERSON_ID ile eşleşir |
| `PARTY_ID` | [`HZ_PARTIES`](06-musteri.md#hz_parties) | PARTY_ID ile eşleşir |
| `TERMS_ID` | [`AP_TERMS_TL`](03-borclar.md#ap_terms_tl) | TERM_ID ile eşleşir |

## PO_VENDOR_SITES_ALL

11i tedarikçi adresleri (12'de görünüm)

> Sürüm 12'de asıl kayıtlar `AP_SUPPLIER_SITES_ALL` tablosundadır; bu ad geriye dönük uyumluluk için durur.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `VENDOR_SITE_CODE` | VARCHAR2 |  | Tedarikçi adres kodu |
| `VENDOR_SITE_ID` | NUMBER |  | Tedarikçi adresi |
| `VENDOR_ID` | NUMBER |  | Tedarikçi |
| `ADDRESS_LINE1` | VARCHAR2 |  | Adresin 1. satırı |
| `CITY` | VARCHAR2 |  | Şehir |
| `STATE` | VARCHAR2 |  | İl veya eyalet adı |
| `ZIP` | VARCHAR2 |  | Posta kodu bilgisi |
| `ADDRESS_LINE2` | VARCHAR2 |  | Adresin 2. satırı |
| `ADDRESS_LINE3` | VARCHAR2 |  | Adresin 3. satırı |
| `ADDRESS_LINE4` | VARCHAR2 |  | Adresin 4. satırı |
| `AREA_CODE` | VARCHAR2 |  | Telefon alan kodu |
| `COUNTRY` | VARCHAR2 |  | Ülke |
| `COUNTY` | VARCHAR2 |  | İlçe |
| `EMAIL_ADDRESS` | VARCHAR2 |  | E-posta adresi |
| `FAX` | VARCHAR2 |  | Faks |
| `FAX_AREA_CODE` | VARCHAR2 |  | Faks alan kodu |
| `PAY_SITE_FLAG` | VARCHAR2 |  | Ödeme adresi mi? |
| `PHONE` | VARCHAR2 |  | Telefon |
| `PROVINCE` | VARCHAR2 |  | İl veya eyalet (kod) |
| `PURCHASING_SITE_FLAG` | VARCHAR2 |  | Satınalma adresi mi? |
| `SUPPLIER_NOTIF_METHOD` | VARCHAR2 |  | Tedarikçiye bildirim yöntemi |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `VENDOR_SITE_ID` | [`AP_SUPPLIER_SITES_ALL`](#ap_supplier_sites_all) | VENDOR_SITE_ID ile eşleşir |
| `VENDOR_ID` | [`AP_SUPPLIERS`](#ap_suppliers) | VENDOR_ID ile eşleşir |

## PO_VENDOR_CONTACTS

11i tedarikçi ilgili kişileri

> Sürüm 12'de asıl kayıtlar `AP_SUPPLIER_CONTACTS` tablosundadır; bu ad geriye dönük uyumluluk için durur.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `FIRST_NAME` | VARCHAR2 |  | Ad (kişi) |
| `LAST_NAME` | VARCHAR2 |  | Soyadı |
| `EMAIL_ADDRESS` | VARCHAR2 |  | E-posta adresi |
| `PHONE` | VARCHAR2 |  | Telefon |
| `VENDOR_SITE_ID` | NUMBER |  | Tedarikçi adresi |
| `AREA_CODE` | VARCHAR2 |  | Telefon alan kodu |
| `INACTIVE_DATE` | DATE |  | Pasif olma tarihi |
| `MIDDLE_NAME` | VARCHAR2 |  | İkinci ad |
| `VENDOR_CONTACT_ID` | NUMBER |  | Tedarikçi ilgili kişisi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `VENDOR_SITE_ID` | [`AP_SUPPLIER_SITES_ALL`](#ap_supplier_sites_all) | VENDOR_SITE_ID ile eşleşir |
| `VENDOR_CONTACT_ID` | [`AP_SUPPLIER_CONTACTS`](#ap_supplier_contacts) | VENDOR_CONTACT_ID ile eşleşir |

## IBY_EXTERNAL_PAYEES_ALL

Ödeme alıcıları

> Bütün faaliyet birimlerini birlikte tutar: `ORG_ID` süzgeci yazın.

**Birincil anahtar:** `EXT_PAYEE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `EXT_PAYEE_ID` | NUMBER |  | Ödeme alıcısı |
| `SUPPLIER_SITE_ID` | NUMBER |  | Tedarikçi adresi (kimlik) |
| `PAYEE_PARTY_ID` | NUMBER |  | Alıcının taraf kimliği |
| `PARTY_SITE_ID` | NUMBER |  | Tarafın adresi |
| `ORG_ID` | NUMBER |  | Faaliyet birimi (org_id) |
| `PAYMENT_FUNCTION` | VARCHAR2 |  | Ödeme işlevi |
| `REMIT_ADVICE_DELIVERY_METHOD` | VARCHAR2 |  | Ödeme bildirimi gönderme şekli |
| `REMIT_ADVICE_EMAIL` | VARCHAR2 |  | Ödeme bildirimi e-postası |
| `LAST_UPDATE_DATE` | DATE |  | Son değişiklik tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PARTY_SITE_ID` | [`HZ_PARTY_SITES`](06-musteri.md#hz_party_sites) | PARTY_SITE_ID ile eşleşir |
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | ORGANIZATION_ID ile eşleşir |

## IBY_EXT_BANK_ACCOUNTS

Tedarikçi ve müşteri banka hesapları

> Sorgularda görülen, açıklaması yazılmayan alanlar: `BANK_ACCOUNT_NUM_ELECTRONIC`, `BA_MASK_SETTING`, `BA_UNMASK_LENGTH`

**Birincil anahtar:** `EXT_BANK_ACCOUNT_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `EXT_BANK_ACCOUNT_ID` | NUMBER |  | Alıcının banka hesabı |
| `BRANCH_ID` | NUMBER |  | Şube kimliği |
| `BANK_ACCOUNT_NUM` | VARCHAR2 |  | Banka hesap numarası |
| `BANK_ACCOUNT_NAME` | VARCHAR2 |  | Banka hesabı adı |
| `BANK_ID` | NUMBER |  | Banka |
| `MASKED_BANK_ACCOUNT_NUM` | VARCHAR2 |  | Maskeli banka hesap numarası |
| `CURRENCY_CODE` | VARCHAR2 |  | Para birimi |
| `IBAN` | VARCHAR2 |  | IBAN numarası |
| `MASKED_IBAN` | VARCHAR2 |  | Maskeli IBAN |
| `BANK_ACCOUNT_NAME_ALT` | VARCHAR2 |  | Banka hesabı diğer adı |
| `BANK_ACCOUNT_TYPE` | VARCHAR2 |  | Banka hesabı türü |
| `CHECK_DIGITS` | VARCHAR2 |  | Kontrol basamağı |
| `ACCOUNT_SUFFIX` | VARCHAR2 |  | Hesap son eki |
| `CONTACT_EMAIL` | VARCHAR2 |  | İlgili kişi e-postası |
| `CONTACT_FAX` | VARCHAR2 |  | İlgili kişi faksı |
| `CONTACT_NAME` | VARCHAR2 |  | İlgili kişi adı |
| `CONTACT_PHONE` | VARCHAR2 |  | İlgili kişi telefonu |
| `DESCRIPTION` | VARCHAR2 |  | Açıklama |
| `END_DATE` | DATE |  | Bitiş tarihi |
| `FOREIGN_PAYMENT_USE_FLAG` | VARCHAR2 |  | Dövizli ödeme yapılabilir mi? |
| `SECONDARY_ACCOUNT_REFERENCE` | VARCHAR2 |  | İkincil hesap referansı |
| `COUNTRY_CODE` | VARCHAR2 |  | Ülke kodu |
| `START_DATE` | DATE |  | Başlangıç tarihi |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |
| `LAST_UPDATED_BY` | NUMBER |  | Son değiştiren kullanıcı |
| `LAST_UPDATE_DATE` | DATE |  | Son değişiklik tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CURRENCY_CODE` | [`FND_CURRENCIES`](21-kurulus.md#fnd_currencies) | CURRENCY_CODE ile eşleşir |

## IBY_PMT_INSTR_USES_ALL

Banka hesabının alıcıya atanması

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `INSTRUMENT_ID` | NUMBER |  | Ödeme aracı |
| `EXT_PMT_PARTY_ID` | NUMBER |  | Ödeme tarafı |
| `INSTRUMENT_TYPE` | VARCHAR2 |  | Ödeme aracı türü |
| `END_DATE` | DATE |  | Bitiş tarihi |
| `PAYMENT_FUNCTION` | VARCHAR2 |  | Ödeme işlevi |
| `START_DATE` | DATE |  | Başlangıç tarihi |
| `INSTRUMENT_PAYMENT_USE_ID` | NUMBER |  | Ödeme aracı kullanımı |
| `ORDER_OF_PREFERENCE` | NUMBER |  | Kullanım önceliği |
| `PAYMENT_FLOW` | VARCHAR2 |  | Ödeme akışı |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |
| `LAST_UPDATE_DATE` | DATE |  | Son değişiklik tarihi |

## IBY_ACCOUNT_OWNERS

Banka hesabının sahipleri

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ACCOUNT_OWNER_PARTY_ID` | NUMBER |  | Hesap sahibinin taraf kimliği |
| `EXT_BANK_ACCOUNT_ID` | NUMBER |  | Alıcının banka hesabı |
| `PRIMARY_FLAG` | VARCHAR2 |  | Birincil mi? |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `EXT_BANK_ACCOUNT_ID` | [`IBY_EXT_BANK_ACCOUNTS`](#iby_ext_bank_accounts) | EXT_BANK_ACCOUNT_ID ile eşleşir |

## IBY_EXT_PARTY_PMT_MTHDS

Alıcının ödeme yöntemleri

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PAYMENT_METHOD_CODE` | VARCHAR2 |  | Ödeme yöntemi |
| `EXT_PMT_PARTY_ID` | NUMBER |  | Ödeme tarafı |
| `INACTIVE_DATE` | DATE |  | Pasif olma tarihi |
| `PRIMARY_FLAG` | VARCHAR2 |  | Birincil mi? |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |
| `LAST_UPDATED_BY` | NUMBER |  | Son değiştiren kullanıcı |
| `LAST_UPDATE_DATE` | DATE |  | Son değişiklik tarihi |

## IBY_PAYMENTS_ALL

Oluşturulan ödemeler (Payments modülü)

**Birincil anahtar:** `PAYMENT_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PAYMENT_ID` | NUMBER |  | Ödeme kaydı * |
| `PAYMENT_DATE` | DATE |  | Ödemenin tarihi |
| `PAYMENT_INSTRUCTION_ID` | NUMBER |  | Ödeme talimatı |
| `PAYMENT_SERVICE_REQUEST_ID` | NUMBER |  | Ödeme işlem isteği * |
| `PAYMENT_STATUS` | VARCHAR2 |  | Ödeme durumu * |
| `PAYMENT_AMOUNT` | NUMBER |  | Ödeme tutarı * |
| `PAYMENT_CURRENCY_CODE` | VARCHAR2 |  | Ödeme para birimi * |
| `PAPER_DOCUMENT_NUMBER` | VARCHAR2 |  | Basılan çek numarası * |
| `PAYMENT_REFERENCE_NUMBER` | VARCHAR2 |  | Ödeme referans numarası * |
| `PAYEE_PARTY_NAME` | VARCHAR2 |  | Ödeme alıcısının adı * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PAYMENT_SERVICE_REQUEST_ID` | [`IBY_PAY_SERVICE_REQUESTS`](#iby_pay_service_requests) | PAYMENT_SERVICE_REQUEST_ID ile eşleşir |
| `PAYMENT_CURRENCY_CODE` | [`FND_CURRENCIES`](21-kurulus.md#fnd_currencies) | CURRENCY_CODE ile eşleşir |

## IBY_DOCS_PAYABLE_ALL

Ödenecek belgeler

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CALLING_APP_DOC_REF_NUMBER` | VARCHAR2 |  | Kaynak belge numarası (fatura) |
| `CALLING_APP_DOC_UNIQUE_REF2` | VARCHAR2 |  | Kaynak belge kimliği 2 (fatura) |
| `DOCUMENT_AMOUNT` | NUMBER |  | Belge tutarı |
| `DOCUMENT_CURRENCY_CODE` | VARCHAR2 |  | Belge para birimi |
| `DOCUMENT_DATE` | DATE |  | Belge tarihi |
| `DOCUMENT_PAYABLE_ID` | NUMBER |  | Ödenecek belge |
| `DOCUMENT_STATUS` | VARCHAR2 |  | Belgenin durumu |
| `DOCUMENT_TYPE` | VARCHAR2 |  | Belgenin türü |
| `PAYEE_PARTY_ID` | NUMBER |  | Alıcının taraf kimliği |
| `PAYMENT_AMOUNT` | NUMBER |  | Ödeme tutarı |
| `PAYMENT_CURRENCY_CODE` | VARCHAR2 |  | Ödeme para birimi |
| `PAYMENT_DATE` | DATE |  | Ödemenin tarihi |
| `PAYMENT_SERVICE_REQUEST_ID` | NUMBER |  | Ödeme işlem isteği |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PAYMENT_CURRENCY_CODE` | [`FND_CURRENCIES`](21-kurulus.md#fnd_currencies) | CURRENCY_CODE ile eşleşir |
| `PAYMENT_SERVICE_REQUEST_ID` | [`IBY_PAY_SERVICE_REQUESTS`](#iby_pay_service_requests) | PAYMENT_SERVICE_REQUEST_ID ile eşleşir |

## IBY_PAY_SERVICE_REQUESTS

Ödeme işlem istekleri

**Birincil anahtar:** `PAYMENT_SERVICE_REQUEST_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PAYMENT_SERVICE_REQUEST_ID` | NUMBER |  | Ödeme işlem isteği |
| `PAYMENT_SERVICE_REQUEST_STATUS` | VARCHAR2 |  | Ödeme işlem isteğinin durumu |
| `CALL_APP_PAY_SERVICE_REQ_CODE` | VARCHAR2 |  | Ödeme işlem isteği adı |
| `CALLING_APP_ID` | NUMBER |  | İsteği yapan uygulama * |
| `PROCESS_TYPE` | VARCHAR2 |  | Süreç türü * |
| `INTERNAL_BANK_ACCOUNT_ID` | NUMBER |  | Şirketin banka hesabı * |
