# Alacaklar (AR) Modülü

[← Ana sayfa](../README.md) · 35 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`RA_CUSTOMER_TRX_ALL`](#ra_customer_trx_all) | Müşteri faturası ve dekont başlıkları | 41 |
| [`RA_CUSTOMER_TRX_LINES_ALL`](#ra_customer_trx_lines_all) | Müşteri faturası satırları | 29 |
| [`RA_CUST_TRX_LINE_GL_DIST_ALL`](#ra_cust_trx_line_gl_dist_all) | Fatura satırı muhasebe dağıtımları | 16 |
| [`RA_CUST_TRX_LINE_SALESREPS_ALL`](#ra_cust_trx_line_salesreps_all) | Fatura satırının satış temsilcileri | 7 |
| [`RA_CUST_TRX_TYPES_ALL`](#ra_cust_trx_types_all) | Fatura (işlem) türleri | 18 |
| [`RA_BATCHES_ALL`](#ra_batches_all) | Fatura toplu işleri (alacaklar) | 8 |
| [`RA_BATCH_SOURCES_ALL`](#ra_batch_sources_all) | Fatura kaynakları | 8 |
| [`RA_TERMS_TL`](#ra_terms_tl) | Müşteri ödeme koşulları | 4 |
| [`RA_TERMS_B`](#ra_terms_b) | Müşteri ödeme koşullarının ana kaydı | 13 |
| [`RA_TERMS_LINES`](#ra_terms_lines) | Müşteri ödeme koşulunun satırları | 7 |
| [`RA_RULES`](#ra_rules) | Muhasebe ve faturalama kuralları | 7 |
| [`RA_INTERFACE_LINES_ALL`](#ra_interface_lines_all) | Fatura aktarım satırları (AutoInvoice) | 18 |
| [`RA_INTERFACE_DISTRIBUTIONS_ALL`](#ra_interface_distributions_all) | Fatura aktarım dağıtımları | 7 |
| [`RA_INTERFACE_ERRORS_ALL`](#ra_interface_errors_all) | Fatura aktarım hataları | 6 |
| [`AR_PAYMENT_SCHEDULES_ALL`](#ar_payment_schedules_all) | Alacak taksitleri, vadeler ve kalan tutar | 29 |
| [`AR_CASH_RECEIPTS_ALL`](#ar_cash_receipts_all) | Tahsilatlar | 30 |
| [`AR_CASH_RECEIPT_HISTORY_ALL`](#ar_cash_receipt_history_all) | Tahsilat durum geçmişi | 17 |
| [`AR_RECEIVABLE_APPLICATIONS_ALL`](#ar_receivable_applications_all) | Tahsilat ve dekontların faturalara uygulanması | 27 |
| [`AR_MISC_CASH_DISTRIBUTIONS_ALL`](#ar_misc_cash_distributions_all) | Çeşitli tahsilat dağıtımları | 7 |
| [`AR_ADJUSTMENTS_ALL`](#ar_adjustments_all) | Alacak düzeltmeleri | 12 |
| [`AR_DISTRIBUTIONS_ALL`](#ar_distributions_all) | Tahsilat ve düzeltme muhasebe satırları | 8 |
| [`AR_BATCHES_ALL`](#ar_batches_all) | Tahsilat toplu işleri | 17 |
| [`AR_RECEIPT_METHODS`](#ar_receipt_methods) | Tahsilat yöntemleri | 7 |
| [`AR_RECEIPT_METHOD_ACCOUNTS_ALL`](#ar_receipt_method_accounts_all) | Tahsilat yönteminin banka hesapları | 6 |
| [`AR_RECEIPT_CLASSES`](#ar_receipt_classes) | Tahsilat sınıfları | 5 |
| [`AR_RECEIVABLES_TRX_ALL`](#ar_receivables_trx_all) | Alacak aktiviteleri (düzeltme, silme gibi) | 15 |
| [`AR_MEMO_LINES_ALL_B`](#ar_memo_lines_all_b) | Standart fatura kalemleri | 9 |
| [`AR_COLLECTORS`](#ar_collectors) | Tahsilat sorumluları | 9 |
| [`AR_STATEMENT_CYCLES`](#ar_statement_cycles) | Hesap özeti dönemleri | 4 |
| [`AR_AGING_BUCKETS`](#ar_aging_buckets) | Yaşlandırma tanımları | 4 |
| [`AR_AGING_BUCKET_LINES_B`](#ar_aging_bucket_lines_b) | Yaşlandırma dilimleri | 5 |
| [`AR_SYSTEM_PARAMETERS_ALL`](#ar_system_parameters_all) | Alacaklar sistem ayarları | 4 |
| [`AR_CONS_INV_ALL`](#ar_cons_inv_all) | Birleştirilmiş faturalar | 12 |
| [`AR_LOOKUPS`](#ar_lookups) | Alacaklar kod listeleri | 5 |
| [`RA_SALESREPS_ALL`](#ra_salesreps_all) | Satış temsilcileri (eski görünüm) | 6 |

## RA_CUSTOMER_TRX_ALL

Müşteri faturası ve dekont başlıkları

> Bütün faaliyet birimlerini birlikte tutar: `ORG_ID` süzgeci yazın.

> Sorgularda görülen, açıklaması yazılmayan alanlar: `CUSTOMER_REFERENCE_DATE`, `INTERFACE_HEADER_ATTRIBUTE1`, `INTERFACE_HEADER_ATTRIBUTE10`, `INTERNAL_NOTES`, `PRINTING_COUNT`, `PRINTING_LAST_PRINTED`, `PURCHASE_ORDER_DATE`, `PURCHASE_ORDER_REVISION`, `REMIT_TO_ADDRESS_ID`, `SOLD_TO_SITE_USE_ID`, `SPECIAL_INSTRUCTIONS`, `WAYBILL_NUMBER`

**Birincil anahtar:** `CUSTOMER_TRX_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CUSTOMER_TRX_ID` | NUMBER |  | Fatura (işlem) kimliği |
| `TRX_NUMBER` | VARCHAR2 |  | Belge numarası |
| `TRX_DATE` | DATE |  | Fatura (işlem) tarihi |
| `BILL_TO_CUSTOMER_ID` | NUMBER |  | Fatura müşterisi |
| `CUST_TRX_TYPE_ID` | NUMBER |  | Fatura (işlem) türü |
| `ORG_ID` | NUMBER |  | Faaliyet birimi (org_id) |
| `BILL_TO_SITE_USE_ID` | NUMBER |  | Fatura adresi kullanımı |
| `COMMENTS` | VARCHAR2 |  | Açıklamalar |
| `COMPLETE_FLAG` | VARCHAR2 |  | Tamamlandı mı? |
| `BATCH_SOURCE_ID` | NUMBER |  | Fatura kaynağı |
| `DOC_SEQUENCE_VALUE` | NUMBER |  | Belge sıra numarası |
| `INVOICE_CURRENCY_CODE` | VARCHAR2 |  | Fatura para birimi |
| `PRIMARY_SALESREP_ID` | NUMBER |  | Birincil satış temsilcisi |
| `PURCHASE_ORDER` | VARCHAR2 |  | Müşterinin sipariş numarası |
| `INTERFACE_HEADER_CONTEXT` | VARCHAR2 |  | Aktarım başlığı bağlamı |
| `SHIP_TO_CUSTOMER_ID` | NUMBER |  | Teslimat müşterisi |
| `INVOICING_RULE_ID` | NUMBER |  | Faturalama kuralı |
| `SHIP_TO_SITE_USE_ID` | NUMBER |  | Teslimat adresi kullanımı |
| `TERM_ID` | NUMBER |  | Ödeme koşulu kimliği |
| `PREVIOUS_CUSTOMER_TRX_ID` | NUMBER |  | Dekontun bağlı olduğu fatura |
| `CT_REFERENCE` | VARCHAR2 |  | Fatura referansı |
| `STATUS_TRX` | VARCHAR2 |  | Faturanın durumu |
| `BATCH_ID` | NUMBER |  | Toplu iş |
| `PRINTING_OPTION` | VARCHAR2 |  | Yazdırma seçeneği |
| `CUSTOMER_REFERENCE` | VARCHAR2 |  | Müşteri referansı |
| `EXCHANGE_RATE` | NUMBER |  | Kur değeri |
| `PRINTING_ORIGINAL_DATE` | DATE |  | İlk yazdırma tarihi |
| `RECEIPT_METHOD_ID` | NUMBER |  | Tahsilat yöntemi |
| `SHIP_DATE_ACTUAL` | DATE |  | Fatura üzerindeki sevk tarihi |
| `SOLD_TO_CUSTOMER_ID` | NUMBER |  | Satılan müşteri |
| `SET_OF_BOOKS_ID` | NUMBER |  | Defter kimliği (11i, SOB) |
| `LEGAL_ENTITY_ID` | NUMBER |  | Tüzel kişi |
| `PAYMENT_TRXN_EXTENSION_ID` | NUMBER |  | Ödeme işlemi uzantısı |
| `ATTRIBUTE_CATEGORY` | VARCHAR2 |  | Açıklayıcı alan bağlamı |
| `FOB_POINT` | VARCHAR2 |  | FOB noktası |
| `REASON_CODE` | VARCHAR2 |  | Neden kodu |
| `SHIP_VIA` | VARCHAR2 |  | Sevk eden |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |
| `LAST_UPDATED_BY` | NUMBER |  | Son değiştiren kullanıcı |
| `LAST_UPDATE_DATE` | DATE |  | Son değişiklik tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BILL_TO_CUSTOMER_ID` | [`HZ_CUST_ACCOUNTS`](06-musteri.md#hz_cust_accounts) | CUST_ACCOUNT_ID ile eşleşir |
| `CUST_TRX_TYPE_ID` | [`RA_CUST_TRX_TYPES_ALL`](#ra_cust_trx_types_all) | CUST_TRX_TYPE_ID ile eşleşir |
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | ORGANIZATION_ID ile eşleşir |
| `BILL_TO_SITE_USE_ID` | [`HZ_CUST_SITE_USES_ALL`](06-musteri.md#hz_cust_site_uses_all) | SITE_USE_ID ile eşleşir |
| `BATCH_SOURCE_ID` | [`RA_BATCH_SOURCES_ALL`](#ra_batch_sources_all) | BATCH_SOURCE_ID ile eşleşir |
| `INVOICE_CURRENCY_CODE` | [`FND_CURRENCIES`](21-kurulus.md#fnd_currencies) | CURRENCY_CODE ile eşleşir |
| `PRIMARY_SALESREP_ID` | [`JTF_RS_SALESREPS`](11-siparis.md#jtf_rs_salesreps) | SALESREP_ID ile eşleşir |
| `SHIP_TO_CUSTOMER_ID` | [`HZ_CUST_ACCOUNTS`](06-musteri.md#hz_cust_accounts) | CUST_ACCOUNT_ID ile eşleşir |
| `SHIP_TO_SITE_USE_ID` | [`HZ_CUST_SITE_USES_ALL`](06-musteri.md#hz_cust_site_uses_all) | SITE_USE_ID ile eşleşir |
| `TERM_ID` | [`RA_TERMS_B`](#ra_terms_b) | TERM_ID ile eşleşir |
| `PREVIOUS_CUSTOMER_TRX_ID` | [`RA_CUSTOMER_TRX_ALL`](#ra_customer_trx_all) | CUSTOMER_TRX_ID ile eşleşir (aynı tablo) |
| `RECEIPT_METHOD_ID` | [`AR_RECEIPT_METHODS`](#ar_receipt_methods) | RECEIPT_METHOD_ID ile eşleşir |
| `SOLD_TO_CUSTOMER_ID` | [`HZ_CUST_ACCOUNTS`](06-musteri.md#hz_cust_accounts) | CUST_ACCOUNT_ID ile eşleşir |
| `SET_OF_BOOKS_ID` | [`GL_LEDGERS`](01-genel-muhasebe.md#gl_ledgers) | LEDGER_ID ile eşleşir |
| `LEGAL_ENTITY_ID` | [`XLE_ENTITY_PROFILES`](21-kurulus.md#xle_entity_profiles) | LEGAL_ENTITY_ID ile eşleşir |

## RA_CUSTOMER_TRX_LINES_ALL

Müşteri faturası satırları

> Bütün faaliyet birimlerini birlikte tutar: `ORG_ID` süzgeci yazın.

> Sorgularda görülen, açıklaması yazılmayan alanlar: `HISTORICAL_FLAG`, `TAXABLE_AMOUNT`, `TAX_EXEMPT_NUMBER`, `TAX_EXEMPT_REASON_CODE`, `TRANSLATED_DESCRIPTION`

**Birincil anahtar:** `CUSTOMER_TRX_LINE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CUSTOMER_TRX_LINE_ID` | NUMBER |  | Fatura satırı kimliği |
| `CUSTOMER_TRX_ID` | NUMBER |  | Fatura (işlem) kimliği |
| `LINE_TYPE` | VARCHAR2 |  | Satır türü (LINE, TAX, FREIGHT, CB) |
| `EXTENDED_AMOUNT` | NUMBER |  | Satır tutarı |
| `INVENTORY_ITEM_ID` | NUMBER |  | Stok kimliği |
| `LINE_NUMBER` | NUMBER |  | Satır no |
| `QUANTITY_INVOICED` | NUMBER |  | Faturaya yazılan miktar |
| `DESCRIPTION` | VARCHAR2 |  | Açıklama |
| `WAREHOUSE_ID` | NUMBER |  | Depo (organizasyon) |
| `INTERFACE_LINE_CONTEXT` | VARCHAR2 |  | Aktarım satırı bağlamı |
| `UNIT_SELLING_PRICE` | NUMBER |  | Birim satış fiyatı |
| `TAX_RECOVERABLE` | NUMBER |  | İndirilebilir vergi tutarı |
| `ORG_ID` | NUMBER |  | Faaliyet birimi (org_id) |
| `LINE_RECOVERABLE` | NUMBER |  | Satırın indirilebilir vergisi |
| `SALES_ORDER_LINE` | VARCHAR2 |  | Satış siparişi satır no |
| `ACCOUNTING_RULE_ID` | NUMBER |  | Muhasebe kuralı |
| `SALES_ORDER` | VARCHAR2 |  | Satış siparişi numarası |
| `LINK_TO_CUST_TRX_LINE_ID` | NUMBER |  | Bağlı olduğu fatura satırı |
| `UOM_CODE` | VARCHAR2 |  | Birim kodu |
| `TAX_CLASSIFICATION_CODE` | VARCHAR2 |  | Vergi sınıfı kodu |
| `TAX_RATE` | NUMBER |  | Vergi oranı |
| `PREVIOUS_CUSTOMER_TRX_LINE_ID` | NUMBER |  | Dekontun bağlı olduğu fatura satırı |
| `QUANTITY_CREDITED` | NUMBER |  | Dekontla düşülen miktar |
| `REVENUE_AMOUNT` | NUMBER |  | Gelir tutarı |
| `SALES_ORDER_DATE` | DATE |  | Satış siparişi tarihi |
| `UNIT_STANDARD_PRICE` | NUMBER |  | Standart birim fiyat |
| `REASON_CODE` | VARCHAR2 |  | Neden kodu |
| `TAX_LINE_ID` | NUMBER |  | Vergi satırı |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CUSTOMER_TRX_ID` | [`RA_CUSTOMER_TRX_ALL`](#ra_customer_trx_all) | CUSTOMER_TRX_ID ile eşleşir |
| `INVENTORY_ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | INVENTORY_ITEM_ID ile eşleşir |
| `WAREHOUSE_ID` | [`MTL_PARAMETERS`](13-stok-tanim.md#mtl_parameters) | ORGANIZATION_ID ile eşleşir |
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | ORGANIZATION_ID ile eşleşir |
| `TAX_LINE_ID` | [`ZX_LINES`](08-vergi.md#zx_lines) | TAX_LINE_ID ile eşleşir |

## RA_CUST_TRX_LINE_GL_DIST_ALL

Fatura satırı muhasebe dağıtımları

> Bütün faaliyet birimlerini birlikte tutar: `ORG_ID` süzgeci yazın.

**Birincil anahtar:** `CUST_TRX_LINE_GL_DIST_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CUST_TRX_LINE_GL_DIST_ID` | NUMBER |  | Fatura dağıtım kimliği |
| `CODE_COMBINATION_ID` | NUMBER |  | Hesap birleşimi kimliği |
| `CUSTOMER_TRX_ID` | NUMBER |  | Fatura (işlem) kimliği |
| `CUSTOMER_TRX_LINE_ID` | NUMBER |  | Fatura satırı kimliği |
| `ACCOUNT_CLASS` | VARCHAR2 |  | Hesap sınıfı (REC alacak, REV gelir, TAX vergi, FREIGHT navlun, ROUND yuvarlama, UNEARN kazanılmamış gelir) |
| `ACCTD_AMOUNT` | NUMBER |  | Tutar (defter para birimi) |
| `AMOUNT` | NUMBER |  | Tutar |
| `LATEST_REC_FLAG` | VARCHAR2 |  | Son kayıt mı? |
| `GL_DATE` | DATE |  | Muhasebe (GL) tarihi |
| `ACCOUNT_SET_FLAG` | VARCHAR2 |  | Hesap kümesi mi? |
| `EVENT_ID` | NUMBER |  | Olay |
| `GL_POSTED_DATE` | DATE |  | Muhasebeye aktarma tarihi |
| `ORG_ID` | NUMBER |  | Faaliyet birimi (org_id) |
| `PERCENT` | NUMBER |  | Yüzde |
| `COMMENTS` | VARCHAR2 |  | Açıklamalar * |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CODE_COMBINATION_ID` | [`GL_CODE_COMBINATIONS`](01-genel-muhasebe.md#gl_code_combinations) | CODE_COMBINATION_ID ile eşleşir |
| `CUSTOMER_TRX_ID` | [`RA_CUSTOMER_TRX_ALL`](#ra_customer_trx_all) | CUSTOMER_TRX_ID ile eşleşir |
| `CUSTOMER_TRX_LINE_ID` | [`RA_CUSTOMER_TRX_LINES_ALL`](#ra_customer_trx_lines_all) | CUSTOMER_TRX_LINE_ID ile eşleşir |
| `EVENT_ID` | [`XLA_EVENTS`](02-alt-defter.md#xla_events) | EVENT_ID ile eşleşir |
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | ORGANIZATION_ID ile eşleşir |

## RA_CUST_TRX_LINE_SALESREPS_ALL

Fatura satırının satış temsilcileri

> Bütün faaliyet birimlerini birlikte tutar: `ORG_ID` süzgeci yazın.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CUST_TRX_LINE_SALESREP_ID` | NUMBER |  | Satır temsilci kaydı * |
| `CUSTOMER_TRX_ID` | NUMBER |  | Fatura (işlem) kimliği * |
| `CUSTOMER_TRX_LINE_ID` | NUMBER |  | Fatura satırı kimliği * |
| `SALESREP_ID` | NUMBER |  | Satış temsilcisi * |
| `REVENUE_AMOUNT_SPLIT` | NUMBER |  | Temsilciye yazılan gelir * |
| `REVENUE_PERCENT_SPLIT` | NUMBER |  | Temsilciye yazılan gelir yüzdesi * |
| `ORG_ID` | NUMBER |  | Faaliyet birimi (org_id) * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CUSTOMER_TRX_ID` | [`RA_CUSTOMER_TRX_ALL`](#ra_customer_trx_all) | CUSTOMER_TRX_ID ile eşleşir |
| `CUSTOMER_TRX_LINE_ID` | [`RA_CUSTOMER_TRX_LINES_ALL`](#ra_customer_trx_lines_all) | CUSTOMER_TRX_LINE_ID ile eşleşir |
| `SALESREP_ID` | [`JTF_RS_SALESREPS`](11-siparis.md#jtf_rs_salesreps) | SALESREP_ID ile eşleşir |
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | ORGANIZATION_ID ile eşleşir |

## RA_CUST_TRX_TYPES_ALL

Fatura (işlem) türleri

> Bütün faaliyet birimlerini birlikte tutar: `ORG_ID` süzgeci yazın.

> Sorgularda görülen, açıklaması yazılmayan alanlar: `ADJ_POST_TO_GL`, `ALLOW_FREIGHT_FLAG`, `ALLOW_OVERAPPLICATION_FLAG`, `CREATION_SIGN`, `DEFAULT_PRINTING_OPTION`, `DEFAULT_STATUS`, `EXCLUDE_FROM_LATE_CHARGES`, `NATURAL_APPLICATION_ONLY_FLAG`, `POST_TO_GL`

**Birincil anahtar:** `CUST_TRX_TYPE_ID`, `ORG_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CUST_TRX_TYPE_ID` | NUMBER |  | Fatura (işlem) türü |
| `ORG_ID` | NUMBER |  | Faaliyet birimi (org_id) |
| `NAME` | VARCHAR2 |  | Ad |
| `TYPE` | VARCHAR2 |  | Belge sınıfı (INV fatura, CM alacak dekontu, DM borç dekontu, PMT tahsilat, CB ters ibraz) |
| `DESCRIPTION` | VARCHAR2 |  | Açıklama |
| `ACCOUNTING_AFFECT_FLAG` | VARCHAR2 |  | Muhasebeyi etkiler mi? |
| `GL_ID_REV` | NUMBER |  | Gelir hesabı |
| `CREDIT_MEMO_TYPE_ID` | NUMBER |  | Alacak dekontu türü |
| `GL_ID_REC` | NUMBER |  | Alacak hesabı |
| `END_DATE` | DATE |  | Bitiş tarihi * |
| `GL_ID_CLEARING` | NUMBER |  | Geçici hesap * |
| `GL_ID_FREIGHT` | NUMBER |  | Navlun hesabı * |
| `GL_ID_TAX` | NUMBER |  | Vergi hesabı * |
| `GL_ID_UNBILLED` | NUMBER |  | Faturalanmamış alacak hesabı * |
| `GL_ID_UNEARNED` | NUMBER |  | Kazanılmamış gelir hesabı * |
| `START_DATE` | DATE |  | Başlangıç tarihi * |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | ORGANIZATION_ID ile eşleşir |
| `GL_ID_REV` | [`GL_CODE_COMBINATIONS`](01-genel-muhasebe.md#gl_code_combinations) | CODE_COMBINATION_ID ile eşleşir |
| `GL_ID_REC` | [`GL_CODE_COMBINATIONS`](01-genel-muhasebe.md#gl_code_combinations) | CODE_COMBINATION_ID ile eşleşir |

## RA_BATCHES_ALL

Fatura toplu işleri (alacaklar)

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `NAME` | VARCHAR2 |  | Ad |
| `BATCH_DATE` | DATE |  | Toplu iş tarihi * |
| `BATCH_ID` | NUMBER |  | Toplu iş * |
| `CONTROL_AMOUNT` | NUMBER |  | Denetim toplamı * |
| `CONTROL_COUNT` | NUMBER |  | Denetim adedi * |
| `GL_DATE` | DATE |  | Muhasebe (GL) tarihi * |
| `REQUEST_ID` | NUMBER |  | Eşzamanlı istek * |
| `TYPE` | VARCHAR2 |  | Tür * |

## RA_BATCH_SOURCES_ALL

Fatura kaynakları

> Bütün faaliyet birimlerini birlikte tutar: `ORG_ID` süzgeci yazın.

> Sorgularda görülen, açıklaması yazılmayan alanlar: `LAST_BATCH_NUM`

**Birincil anahtar:** `BATCH_SOURCE_ID`, `ORG_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BATCH_SOURCE_ID` | NUMBER |  | Fatura kaynağı |
| `ORG_ID` | NUMBER |  | Faaliyet birimi (org_id) |
| `NAME` | VARCHAR2 |  | Ad |
| `DESCRIPTION` | VARCHAR2 |  | Açıklama |
| `DEFAULT_INV_TRX_TYPE` | VARCHAR2 |  | Varsayılan fatura türü * |
| `STATUS` | VARCHAR2 |  | Durum (A etkin, I pasif) * |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | ORGANIZATION_ID ile eşleşir |

## RA_TERMS_TL

Müşteri ödeme koşulları

> Her dil için ayrı satır vardır: `LANGUAGE = USERENV('LANG')` süzgeci yazın.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `NAME` | VARCHAR2 |  | Ad |
| `TERM_ID` | NUMBER |  | Ödeme koşulu kimliği |
| `DESCRIPTION` | VARCHAR2 |  | Açıklama |
| `LANGUAGE` | VARCHAR2 |  | Dil |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `TERM_ID` | [`RA_TERMS_B`](#ra_terms_b) | TERM_ID ile eşleşir |

## RA_TERMS_B

Müşteri ödeme koşullarının ana kaydı

**Birincil anahtar:** `TERM_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `TERM_ID` | NUMBER |  | Ödeme koşulu kimliği |
| `BASE_AMOUNT` | NUMBER |  | Tutar (şirket para birimi) |
| `CREDIT_CHECK_FLAG` | VARCHAR2 |  | Kredi denetimi var mı? |
| `FIRST_INSTALLMENT_CODE` | VARCHAR2 |  | Vergi ve navlunun taksitlere dağılımı |
| `PREPAYMENT_FLAG` | VARCHAR2 |  | Ön ödeme mi? |
| `PRINTING_LEAD_DAYS` | NUMBER |  | Yazdırma öncesi gün |
| `BILLING_CYCLE_ID` | NUMBER |  | Faturalama döngüsü * |
| `DUE_CUTOFF_DAY` | NUMBER |  | Ay kesim günü * |
| `END_DATE_ACTIVE` | DATE |  | Etkinliğin bitiş tarihi * |
| `START_DATE_ACTIVE` | DATE |  | Etkinliğin başlangıç tarihi * |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |
| `LAST_UPDATE_DATE` | DATE |  | Son değişiklik tarihi |

## RA_TERMS_LINES

Müşteri ödeme koşulunun satırları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DUE_DATE` | DATE |  | Vade tarihi * |
| `DUE_DAYS` | NUMBER |  | Vade günü * |
| `DUE_DAY_OF_MONTH` | NUMBER |  | Vadenin ay içindeki günü * |
| `DUE_MONTHS_FORWARD` | NUMBER |  | Vade için eklenen ay * |
| `RELATIVE_AMOUNT` | NUMBER |  | Taksitin payı * |
| `SEQUENCE_NUM` | NUMBER |  | Sıra numarası * |
| `TERM_ID` | NUMBER |  | Ödeme koşulu kimliği * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `TERM_ID` | [`RA_TERMS_B`](#ra_terms_b) | TERM_ID ile eşleşir |

## RA_RULES

Muhasebe ve faturalama kuralları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `NAME` | VARCHAR2 |  | Ad |
| `RULE_ID` | NUMBER |  | Kural |
| `TYPE` | VARCHAR2 |  | Kuralın türü (I faturalama, A muhasebe) * |
| `STATUS` | VARCHAR2 |  | Durum * |
| `FREQUENCY` | VARCHAR2 |  | Sıklık * |
| `OCCURRENCES` | NUMBER |  | Tekrar sayısı * |
| `DESCRIPTION` | VARCHAR2 |  | Açıklama * |

## RA_INTERFACE_LINES_ALL

Fatura aktarım satırları (AutoInvoice)

> Bütün faaliyet birimlerini birlikte tutar: `ORG_ID` süzgeci yazın.

> Sorgularda görülen, açıklaması yazılmayan alanlar: `BATCH_SOURCE_NAME`, `INTERFACE_STATUS`, `MEMO_LINE_NAME`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `INTERFACE_LINE_ID` | NUMBER |  | Aktarım satırı |
| `INTERFACE_LINE_CONTEXT` | VARCHAR2 |  | Aktarım satırı bağlamı |
| `ORG_ID` | NUMBER |  | Faaliyet birimi (org_id) |
| `ORIG_SYSTEM_BILL_CUSTOMER_ID` | NUMBER |  | Kaynak sistemdeki fatura müşterisi |
| `TRX_DATE` | DATE |  | Fatura (işlem) tarihi |
| `AMOUNT` | NUMBER |  | Tutar |
| `DESCRIPTION` | VARCHAR2 |  | Açıklama |
| `GL_DATE` | DATE |  | Muhasebe (GL) tarihi |
| `QUANTITY` | NUMBER |  | Miktar |
| `REQUEST_ID` | NUMBER |  | Eşzamanlı istek |
| `TRX_NUMBER` | VARCHAR2 |  | Belge numarası |
| `UNIT_SELLING_PRICE` | NUMBER |  | Birim satış fiyatı |
| `WAREHOUSE_ID` | NUMBER |  | Depo (organizasyon) |
| `LINE_NUMBER` | NUMBER |  | Satır no * |
| `RECEIPT_METHOD_ID` | NUMBER |  | Tahsilat yöntemi * |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |
| `LAST_UPDATE_DATE` | DATE |  | Son değişiklik tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | ORGANIZATION_ID ile eşleşir |
| `WAREHOUSE_ID` | [`MTL_PARAMETERS`](13-stok-tanim.md#mtl_parameters) | ORGANIZATION_ID ile eşleşir |
| `RECEIPT_METHOD_ID` | [`AR_RECEIPT_METHODS`](#ar_receipt_methods) | RECEIPT_METHOD_ID ile eşleşir |

## RA_INTERFACE_DISTRIBUTIONS_ALL

Fatura aktarım dağıtımları

> Bütün faaliyet birimlerini birlikte tutar: `ORG_ID` süzgeci yazın.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `INTERFACE_LINE_ID` | NUMBER |  | Aktarım satırı * |
| `INTERFACE_LINE_CONTEXT` | VARCHAR2 |  | Aktarım satırı bağlamı * |
| `ACCOUNT_CLASS` | VARCHAR2 |  | Hesap sınıfı * |
| `AMOUNT` | NUMBER |  | Tutar * |
| `PERCENT` | NUMBER |  | Yüzde * |
| `CODE_COMBINATION_ID` | NUMBER |  | Hesap birleşimi kimliği * |
| `ORG_ID` | NUMBER |  | Faaliyet birimi (org_id) * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CODE_COMBINATION_ID` | [`GL_CODE_COMBINATIONS`](01-genel-muhasebe.md#gl_code_combinations) | CODE_COMBINATION_ID ile eşleşir |
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | ORGANIZATION_ID ile eşleşir |

## RA_INTERFACE_ERRORS_ALL

Fatura aktarım hataları

> Bütün faaliyet birimlerini birlikte tutar: `ORG_ID` süzgeci yazın.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `INTERFACE_LINE_ID` | NUMBER |  | Aktarım satırı |
| `MESSAGE_TEXT` | VARCHAR2 |  | Mesaj metni |
| `INTERFACE_SALESCREDIT_ID` | NUMBER |  | Aktarılan temsilci kaydı * |
| `INTERFACE_DISTRIBUTION_ID` | NUMBER |  | Aktarılan dağıtım * |
| `INVALID_VALUE` | VARCHAR2 |  | Geçersiz değer * |
| `ORG_ID` | NUMBER |  | Faaliyet birimi (org_id) * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | ORGANIZATION_ID ile eşleşir |

## AR_PAYMENT_SCHEDULES_ALL

Alacak taksitleri, vadeler ve kalan tutar

> Bütün faaliyet birimlerini birlikte tutar: `ORG_ID` süzgeci yazın.

> Sorgularda görülen, açıklaması yazılmayan alanlar: `IN_COLLECTION`

**Birincil anahtar:** `PAYMENT_SCHEDULE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PAYMENT_SCHEDULE_ID` | NUMBER |  | Taksit kaydı |
| `CUSTOMER_TRX_ID` | NUMBER |  | Fatura (işlem) kimliği |
| `AMOUNT_DUE_ORIGINAL` | NUMBER |  | İlk tutar |
| `GL_DATE` | DATE |  | Muhasebe (GL) tarihi |
| `DUE_DATE` | DATE |  | Vade tarihi |
| `AMOUNT_DUE_REMAINING` | NUMBER |  | Kalan tutar |
| `INVOICE_CURRENCY_CODE` | VARCHAR2 |  | Fatura para birimi |
| `CASH_RECEIPT_ID` | NUMBER |  | Tahsilat (sınıf PMT ise) |
| `TRX_NUMBER` | VARCHAR2 |  | Belge numarası |
| `CLASS` | VARCHAR2 |  | Belge sınıfı (INV fatura, CM alacak dekontu, DM borç dekontu, PMT tahsilat, CB ters ibraz) |
| `CUSTOMER_ID` | NUMBER |  | Müşteri kimliği |
| `ORG_ID` | NUMBER |  | Faaliyet birimi (org_id) |
| `STATUS` | VARCHAR2 |  | Durum (OP açık, CL kapalı) |
| `CUSTOMER_SITE_USE_ID` | NUMBER |  | Müşteri adresi kullanımı |
| `TERMS_SEQUENCE_NUMBER` | NUMBER |  | Taksit sırası |
| `AMOUNT_APPLIED` | NUMBER |  | Uygulanan tutar |
| `AMOUNT_CREDITED` | NUMBER |  | Alacak dekontuyla düşülen tutar |
| `AMOUNT_IN_DISPUTE` | NUMBER |  | İtiraz edilen tutar |
| `GL_DATE_CLOSED` | DATE |  | Muhasebede kapanış tarihi |
| `TRX_DATE` | DATE |  | Fatura (işlem) tarihi |
| `ACCTD_AMOUNT_DUE_REMAINING` | NUMBER |  | Kalan tutar (defter para birimi) |
| `ACTUAL_DATE_CLOSED` | DATE |  | Fiilî kapanış tarihi |
| `EXCHANGE_RATE` | NUMBER |  | Kur değeri |
| `TERM_ID` | NUMBER |  | Ödeme koşulu kimliği |
| `AMOUNT_ADJUSTED` | NUMBER |  | Düzeltilen tutar |
| `CONS_INV_ID` | NUMBER |  | Birleştirilmiş fatura |
| `TAX_ORIGINAL` | NUMBER |  | İlk vergi tutarı |
| `CUST_TRX_TYPE_ID` | NUMBER |  | Fatura (işlem) türü |
| `PROGRAM_APPLICATION_ID` | NUMBER |  | Programın uygulaması * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CUSTOMER_TRX_ID` | [`RA_CUSTOMER_TRX_ALL`](#ra_customer_trx_all) | CUSTOMER_TRX_ID ile eşleşir |
| `INVOICE_CURRENCY_CODE` | [`FND_CURRENCIES`](21-kurulus.md#fnd_currencies) | CURRENCY_CODE ile eşleşir |
| `CASH_RECEIPT_ID` | [`AR_CASH_RECEIPTS_ALL`](#ar_cash_receipts_all) | CASH_RECEIPT_ID ile eşleşir |
| `CUSTOMER_ID` | [`HZ_CUST_ACCOUNTS`](06-musteri.md#hz_cust_accounts) | CUST_ACCOUNT_ID ile eşleşir |
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | ORGANIZATION_ID ile eşleşir |
| `CUSTOMER_SITE_USE_ID` | [`HZ_CUST_SITE_USES_ALL`](06-musteri.md#hz_cust_site_uses_all) | SITE_USE_ID ile eşleşir |
| `TERM_ID` | [`RA_TERMS_B`](#ra_terms_b) | TERM_ID ile eşleşir |
| `CUST_TRX_TYPE_ID` | [`RA_CUST_TRX_TYPES_ALL`](#ra_cust_trx_types_all) | CUST_TRX_TYPE_ID ile eşleşir |
| `PROGRAM_APPLICATION_ID` | [`FND_APPLICATION`](22-sistem.md#fnd_application) | APPLICATION_ID ile eşleşir |

## AR_CASH_RECEIPTS_ALL

Tahsilatlar

> Bütün faaliyet birimlerini birlikte tutar: `ORG_ID` süzgeci yazın.

> Sorgularda görülen, açıklaması yazılmayan alanlar: `ANTICIPATED_CLEARING_DATE`, `ISSUE_DATE`, `REVERSAL_DATE`

**Birincil anahtar:** `CASH_RECEIPT_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CASH_RECEIPT_ID` | NUMBER |  | Tahsilat |
| `RECEIPT_NUMBER` | VARCHAR2 |  | Tahsilat numarası |
| `PAY_FROM_CUSTOMER` | NUMBER |  | Tahsilatı yapan müşteri |
| `DOC_SEQUENCE_VALUE` | NUMBER |  | Belge sıra numarası |
| `RECEIPT_DATE` | DATE |  | Tahsilat tarihi |
| `AMOUNT` | NUMBER |  | Tutar |
| `CUSTOMER_SITE_USE_ID` | NUMBER |  | Müşteri adresi kullanımı |
| `STATUS` | VARCHAR2 |  | Durum (APP uygulandı, UNAPP uygulanmadı, UNID belirsiz, NSF karşılıksız, REV ters kayıt) |
| `CURRENCY_CODE` | VARCHAR2 |  | Para birimi |
| `REMIT_BANK_ACCT_USE_ID` | NUMBER |  | Tahsilatın yattığı banka hesabı |
| `RECEIPT_METHOD_ID` | NUMBER |  | Tahsilat yöntemi |
| `TYPE` | VARCHAR2 |  | Tahsilat türü (CASH müşteri, MISC çeşitli) |
| `ORG_ID` | NUMBER |  | Faaliyet birimi (org_id) |
| `MISC_PAYMENT_SOURCE` | VARCHAR2 |  | Çeşitli tahsilatın kaynağı |
| `COMMENTS` | VARCHAR2 |  | Açıklamalar |
| `DEPOSIT_DATE` | DATE |  | Yatırılma tarihi |
| `ATTRIBUTE_CATEGORY` | VARCHAR2 |  | Açıklayıcı alan bağlamı |
| `CUSTOMER_RECEIPT_REFERENCE` | VARCHAR2 |  | Müşterinin tahsilat referansı |
| `EXCHANGE_RATE` | NUMBER |  | Kur değeri |
| `PAYMENT_TRXN_EXTENSION_ID` | NUMBER |  | Ödeme işlemi uzantısı |
| `RECEIVABLES_TRX_ID` | NUMBER |  | Alacak aktivitesi |
| `CONFIRMED_FLAG` | VARCHAR2 |  | Onaylandı işareti |
| `EXCHANGE_DATE` | DATE |  | Kur günü |
| `EXCHANGE_RATE_TYPE` | VARCHAR2 |  | Kur türü (belge) |
| `LEGAL_ENTITY_ID` | NUMBER |  | Tüzel kişi |
| `REFERENCE_TYPE` | VARCHAR2 |  | Referans türü |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |
| `LAST_UPDATED_BY` | NUMBER |  | Son değiştiren kullanıcı |
| `LAST_UPDATE_DATE` | DATE |  | Son değişiklik tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PAY_FROM_CUSTOMER` | [`HZ_CUST_ACCOUNTS`](06-musteri.md#hz_cust_accounts) | CUST_ACCOUNT_ID ile eşleşir |
| `CUSTOMER_SITE_USE_ID` | [`HZ_CUST_SITE_USES_ALL`](06-musteri.md#hz_cust_site_uses_all) | SITE_USE_ID ile eşleşir |
| `CURRENCY_CODE` | [`FND_CURRENCIES`](21-kurulus.md#fnd_currencies) | CURRENCY_CODE ile eşleşir |
| `REMIT_BANK_ACCT_USE_ID` | [`CE_BANK_ACCT_USES_ALL`](07-banka.md#ce_bank_acct_uses_all) | BANK_ACCT_USE_ID ile eşleşir |
| `RECEIPT_METHOD_ID` | [`AR_RECEIPT_METHODS`](#ar_receipt_methods) | RECEIPT_METHOD_ID ile eşleşir |
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | ORGANIZATION_ID ile eşleşir |
| `LEGAL_ENTITY_ID` | [`XLE_ENTITY_PROFILES`](21-kurulus.md#xle_entity_profiles) | LEGAL_ENTITY_ID ile eşleşir |

## AR_CASH_RECEIPT_HISTORY_ALL

Tahsilat durum geçmişi

> Bütün faaliyet birimlerini birlikte tutar: `ORG_ID` süzgeci yazın.

**Birincil anahtar:** `CASH_RECEIPT_HISTORY_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CASH_RECEIPT_HISTORY_ID` | NUMBER |  | Tahsilat geçmişi kaydı |
| `CASH_RECEIPT_ID` | NUMBER |  | Tahsilat |
| `GL_DATE` | DATE |  | Muhasebe (GL) tarihi |
| `STATUS` | VARCHAR2 |  | Durum (CONFIRMED onaylı, REMITTED bankaya verildi, CLEARED tahsil edildi, REVERSED ters kayıt) |
| `ACCTD_AMOUNT` | NUMBER |  | Tutar (defter para birimi) |
| `CURRENT_RECORD_FLAG` | VARCHAR2 |  | Son durum kaydı mı? |
| `BATCH_ID` | NUMBER |  | Tahsilat toplu işi |
| `AMOUNT` | NUMBER |  | Tutar |
| `ACCOUNT_CODE_COMBINATION_ID` | NUMBER |  | Hesap (birleşim kimliği) |
| `FIRST_POSTED_RECORD_FLAG` | VARCHAR2 |  | İlk kayıt mı? |
| `TRX_DATE` | DATE |  | Fatura (işlem) tarihi |
| `ACCTD_FACTOR_DISCOUNT_AMOUNT` | NUMBER |  | Banka kesintisi (defter para birimi) |
| `FACTOR_DISCOUNT_AMOUNT` | NUMBER |  | Banka kesintisi |
| `ORG_ID` | NUMBER |  | Faaliyet birimi (org_id) |
| `REVERSAL_GL_DATE` | DATE |  | Ters kaydın muhasebe tarihi |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CASH_RECEIPT_ID` | [`AR_CASH_RECEIPTS_ALL`](#ar_cash_receipts_all) | CASH_RECEIPT_ID ile eşleşir |
| `BATCH_ID` | [`AR_BATCHES_ALL`](#ar_batches_all) | BATCH_ID ile eşleşir |
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | ORGANIZATION_ID ile eşleşir |

## AR_RECEIVABLE_APPLICATIONS_ALL

Tahsilat ve dekontların faturalara uygulanması

> Bütün faaliyet birimlerini birlikte tutar: `ORG_ID` süzgeci yazın.

> Sorgularda görülen, açıklaması yazılmayan alanlar: `ACCTD_EARNED_DISCOUNT_TAKEN`, `ACCTD_UNEARNED_DISCOUNT_TAKEN`, `APPLICATION_RULE`, `EARNED_DISCOUNT_CCID`, `EARNED_DISCOUNT_TAKEN`, `ON_ACCT_CUST_ID`, `TRANS_TO_RECEIPT_RATE`, `UNEARNED_DISCOUNT_CCID`

**Birincil anahtar:** `RECEIVABLE_APPLICATION_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `RECEIVABLE_APPLICATION_ID` | NUMBER |  | Tahsilat uygulama kaydı |
| `CASH_RECEIPT_ID` | NUMBER |  | Tahsilat |
| `AMOUNT_APPLIED` | NUMBER |  | Uygulanan tutar |
| `DISPLAY` | VARCHAR2 |  | Görünür mü? |
| `APPLIED_CUSTOMER_TRX_ID` | NUMBER |  | Uygulanan fatura |
| `APPLY_DATE` | DATE |  | Uygulama tarihi |
| `STATUS` | VARCHAR2 |  | Durum (APP uygulandı, UNAPP uygulanmadı, ACC avans, UNID kimden geldiği belirsiz) |
| `GL_DATE` | DATE |  | Muhasebe (GL) tarihi |
| `APPLIED_PAYMENT_SCHEDULE_ID` | NUMBER |  | Uygulanan taksit |
| `ACCTD_AMOUNT_APPLIED_FROM` | NUMBER |  | Uygulayan belgenin tutarı (defter para birimi) |
| `CUSTOMER_TRX_ID` | NUMBER |  | Fatura (işlem) kimliği |
| `ORG_ID` | NUMBER |  | Faaliyet birimi (org_id) |
| `APPLICATION_TYPE` | VARCHAR2 |  | Uygulama şekli (nakit, dekont) |
| `PAYMENT_SCHEDULE_ID` | NUMBER |  | Taksit kaydı |
| `CODE_COMBINATION_ID` | NUMBER |  | Hesap birleşimi kimliği |
| `CONFIRMED_FLAG` | VARCHAR2 |  | Onaylandı işareti |
| `ACCTD_AMOUNT_APPLIED_TO` | NUMBER |  | Uygulanan tutar (defter para birimi) |
| `AMOUNT_APPLIED_FROM` | NUMBER |  | Tahsilat para birimiyle uygulanan tutar |
| `APPLICATION_REF_NUM` | VARCHAR2 |  | Uygulama referans numarası |
| `RECEIVABLES_TRX_ID` | NUMBER |  | Alacak aktivitesi |
| `REVERSAL_GL_DATE` | DATE |  | Ters kaydın muhasebe tarihi |
| `SET_OF_BOOKS_ID` | NUMBER |  | Defter kimliği (11i, SOB) |
| `GL_POSTED_DATE` | DATE |  | Muhasebeye aktarma tarihi * |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |
| `LAST_UPDATED_BY` | NUMBER |  | Son değiştiren kullanıcı |
| `LAST_UPDATE_DATE` | DATE |  | Son değişiklik tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CASH_RECEIPT_ID` | [`AR_CASH_RECEIPTS_ALL`](#ar_cash_receipts_all) | CASH_RECEIPT_ID ile eşleşir |
| `APPLIED_CUSTOMER_TRX_ID` | [`RA_CUSTOMER_TRX_ALL`](#ra_customer_trx_all) | CUSTOMER_TRX_ID ile eşleşir |
| `APPLIED_PAYMENT_SCHEDULE_ID` | [`AR_PAYMENT_SCHEDULES_ALL`](#ar_payment_schedules_all) | PAYMENT_SCHEDULE_ID ile eşleşir |
| `CUSTOMER_TRX_ID` | [`RA_CUSTOMER_TRX_ALL`](#ra_customer_trx_all) | CUSTOMER_TRX_ID ile eşleşir |
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | ORGANIZATION_ID ile eşleşir |
| `PAYMENT_SCHEDULE_ID` | [`AR_PAYMENT_SCHEDULES_ALL`](#ar_payment_schedules_all) | PAYMENT_SCHEDULE_ID ile eşleşir |
| `CODE_COMBINATION_ID` | [`GL_CODE_COMBINATIONS`](01-genel-muhasebe.md#gl_code_combinations) | CODE_COMBINATION_ID ile eşleşir |
| `SET_OF_BOOKS_ID` | [`GL_LEDGERS`](01-genel-muhasebe.md#gl_ledgers) | LEDGER_ID ile eşleşir |

## AR_MISC_CASH_DISTRIBUTIONS_ALL

Çeşitli tahsilat dağıtımları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AMOUNT` | NUMBER |  | Tutar |
| `CASH_RECEIPT_ID` | NUMBER |  | Tahsilat |
| `MISC_CASH_DISTRIBUTION_ID` | NUMBER |  | Çeşitli tahsilat dağıtımı |
| `CODE_COMBINATION_ID` | NUMBER |  | Hesap birleşimi kimliği * |
| `GL_DATE` | DATE |  | Muhasebe (GL) tarihi * |
| `PERCENT` | NUMBER |  | Yüzde * |
| `COMMENTS` | VARCHAR2 |  | Açıklamalar * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CASH_RECEIPT_ID` | [`AR_CASH_RECEIPTS_ALL`](#ar_cash_receipts_all) | CASH_RECEIPT_ID ile eşleşir |
| `CODE_COMBINATION_ID` | [`GL_CODE_COMBINATIONS`](01-genel-muhasebe.md#gl_code_combinations) | CODE_COMBINATION_ID ile eşleşir |

## AR_ADJUSTMENTS_ALL

Alacak düzeltmeleri

> Bütün faaliyet birimlerini birlikte tutar: `ORG_ID` süzgeci yazın.

> Sorgularda görülen, açıklaması yazılmayan alanlar: `ADJUSTMENT_NUMBER`

**Birincil anahtar:** `ADJUSTMENT_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ADJUSTMENT_ID` | NUMBER |  | Düzeltme kimliği |
| `CUSTOMER_TRX_ID` | NUMBER |  | Fatura (işlem) kimliği |
| `ORG_ID` | NUMBER |  | Faaliyet birimi (org_id) |
| `DOC_SEQUENCE_VALUE` | NUMBER |  | Belge sıra numarası |
| `AMOUNT` | NUMBER |  | Tutar |
| `APPLY_DATE` | DATE |  | Uygulama tarihi |
| `GL_DATE` | DATE |  | Muhasebe (GL) tarihi |
| `PAYMENT_SCHEDULE_ID` | NUMBER |  | Taksit kaydı |
| `STATUS` | VARCHAR2 |  | Durum |
| `TYPE` | VARCHAR2 |  | Tür |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CUSTOMER_TRX_ID` | [`RA_CUSTOMER_TRX_ALL`](#ra_customer_trx_all) | CUSTOMER_TRX_ID ile eşleşir |
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | ORGANIZATION_ID ile eşleşir |
| `PAYMENT_SCHEDULE_ID` | [`AR_PAYMENT_SCHEDULES_ALL`](#ar_payment_schedules_all) | PAYMENT_SCHEDULE_ID ile eşleşir |

## AR_DISTRIBUTIONS_ALL

Tahsilat ve düzeltme muhasebe satırları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CODE_COMBINATION_ID` | NUMBER |  | Hesap birleşimi kimliği |
| `SOURCE_TYPE` | VARCHAR2 |  | Kaynak türü (belge) |
| `SOURCE_ID` | NUMBER |  | Kaynak kayıt |
| `SOURCE_TABLE` | VARCHAR2 |  | Kaynak tablo |
| `ACCTD_AMOUNT_CR` | NUMBER |  | Alacak tutarı (defter para birimi) * |
| `ACCTD_AMOUNT_DR` | NUMBER |  | Borç tutarı (defter para birimi) * |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |
| `LAST_UPDATE_DATE` | DATE |  | Son değişiklik tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CODE_COMBINATION_ID` | [`GL_CODE_COMBINATIONS`](01-genel-muhasebe.md#gl_code_combinations) | CODE_COMBINATION_ID ile eşleşir |

## AR_BATCHES_ALL

Tahsilat toplu işleri

> Bütün faaliyet birimlerini birlikte tutar: `ORG_ID` süzgeci yazın.

> Sorgularda görülen, açıklaması yazılmayan alanlar: `BATCH_APPLIED_STATUS`

**Birincil anahtar:** `BATCH_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BATCH_ID` | NUMBER |  | Toplu iş |
| `NAME` | VARCHAR2 |  | Ad |
| `BATCH_DATE` | DATE |  | Toplu iş tarihi |
| `BATCH_SOURCE_ID` | NUMBER |  | Fatura kaynağı |
| `CURRENCY_CODE` | VARCHAR2 |  | Para birimi |
| `ORG_ID` | NUMBER |  | Faaliyet birimi (org_id) |
| `COMMENTS` | VARCHAR2 |  | Açıklamalar * |
| `CONTROL_AMOUNT` | NUMBER |  | Denetim toplamı * |
| `CONTROL_COUNT` | NUMBER |  | Denetim adedi * |
| `GL_DATE` | DATE |  | Muhasebe (GL) tarihi * |
| `RECEIPT_CLASS_ID` | NUMBER |  | Tahsilat sınıfı * |
| `RECEIPT_METHOD_ID` | NUMBER |  | Tahsilat yöntemi * |
| `REMIT_METHOD_CODE` | VARCHAR2 |  | Bankaya verme yöntemi * |
| `REQUEST_ID` | NUMBER |  | Eşzamanlı istek * |
| `STATUS` | VARCHAR2 |  | Durum * |
| `TYPE` | VARCHAR2 |  | Tür * |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BATCH_SOURCE_ID` | [`RA_BATCH_SOURCES_ALL`](#ra_batch_sources_all) | BATCH_SOURCE_ID ile eşleşir |
| `CURRENCY_CODE` | [`FND_CURRENCIES`](21-kurulus.md#fnd_currencies) | CURRENCY_CODE ile eşleşir |
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | ORGANIZATION_ID ile eşleşir |
| `RECEIPT_CLASS_ID` | [`AR_RECEIPT_CLASSES`](#ar_receipt_classes) | RECEIPT_CLASS_ID ile eşleşir |
| `RECEIPT_METHOD_ID` | [`AR_RECEIPT_METHODS`](#ar_receipt_methods) | RECEIPT_METHOD_ID ile eşleşir |

## AR_RECEIPT_METHODS

Tahsilat yöntemleri

**Birincil anahtar:** `RECEIPT_METHOD_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `RECEIPT_METHOD_ID` | NUMBER |  | Tahsilat yöntemi |
| `NAME` | VARCHAR2 |  | Ad |
| `RECEIPT_CLASS_ID` | NUMBER |  | Tahsilat sınıfı |
| `PAYMENT_CHANNEL_CODE` | VARCHAR2 |  | Ödeme kanalı |
| `PRINTED_NAME` | VARCHAR2 |  | Basılan ad * |
| `START_DATE` | DATE |  | Başlangıç tarihi * |
| `END_DATE` | DATE |  | Bitiş tarihi * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `RECEIPT_CLASS_ID` | [`AR_RECEIPT_CLASSES`](#ar_receipt_classes) | RECEIPT_CLASS_ID ile eşleşir |

## AR_RECEIPT_METHOD_ACCOUNTS_ALL

Tahsilat yönteminin banka hesapları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CASH_CCID` | NUMBER |  | Kasa veya banka hesabı |
| `ON_ACCOUNT_CCID` | NUMBER |  | Avans (mahsup edilmemiş) hesabı |
| `RECEIPT_METHOD_ID` | NUMBER |  | Tahsilat yöntemi |
| `REMIT_BANK_ACCT_USE_ID` | NUMBER |  | Tahsilatın yattığı banka hesabı |
| `UNAPPLIED_CCID` | NUMBER |  | Uygulanmamış tahsilat hesabı |
| `UNIDENTIFIED_CCID` | NUMBER |  | Kime ait olduğu bilinmeyen tahsilat hesabı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CASH_CCID` | [`GL_CODE_COMBINATIONS`](01-genel-muhasebe.md#gl_code_combinations) | CODE_COMBINATION_ID ile eşleşir |
| `RECEIPT_METHOD_ID` | [`AR_RECEIPT_METHODS`](#ar_receipt_methods) | RECEIPT_METHOD_ID ile eşleşir |

## AR_RECEIPT_CLASSES

Tahsilat sınıfları

**Birincil anahtar:** `RECEIPT_CLASS_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `RECEIPT_CLASS_ID` | NUMBER |  | Tahsilat sınıfı |
| `NAME` | VARCHAR2 |  | Ad |
| `CREATION_METHOD_CODE` | VARCHAR2 |  | Tahsilatı oluşturma yöntemi * |
| `REMIT_METHOD_CODE` | VARCHAR2 |  | Bankaya verme yöntemi * |
| `CLEAR_FLAG` | VARCHAR2 |  | Banka onayı beklensin mi? * |

## AR_RECEIVABLES_TRX_ALL

Alacak aktiviteleri (düzeltme, silme gibi)

> Bütün faaliyet birimlerini birlikte tutar: `ORG_ID` süzgeci yazın.

> Sorgularda görülen, açıklaması yazılmayan alanlar: `GL_ACCOUNT_SOURCE`, `TAX_CODE_SOURCE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `NAME` | VARCHAR2 |  | Ad |
| `RECEIVABLES_TRX_ID` | NUMBER |  | Alacak aktivitesi |
| `ORG_ID` | NUMBER |  | Faaliyet birimi (org_id) |
| `TYPE` | VARCHAR2 |  | Tür |
| `STATUS` | VARCHAR2 |  | Durum (A etkin, I pasif) |
| `CODE_COMBINATION_ID` | NUMBER |  | Hesap birleşimi kimliği * |
| `DESCRIPTION` | VARCHAR2 |  | Açıklama * |
| `END_DATE_ACTIVE` | DATE |  | Etkinliğin bitiş tarihi * |
| `INACTIVE_DATE` | DATE |  | Pasif olma tarihi * |
| `START_DATE_ACTIVE` | DATE |  | Etkinliğin başlangıç tarihi * |
| `TAX_RECOVERABLE_FLAG` | VARCHAR2 |  | Vergi indirilebilir mi? * |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |
| `LAST_UPDATED_BY` | NUMBER |  | Son değiştiren kullanıcı |
| `LAST_UPDATE_DATE` | DATE |  | Son değişiklik tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | ORGANIZATION_ID ile eşleşir |
| `CODE_COMBINATION_ID` | [`GL_CODE_COMBINATIONS`](01-genel-muhasebe.md#gl_code_combinations) | CODE_COMBINATION_ID ile eşleşir |

## AR_MEMO_LINES_ALL_B

Standart fatura kalemleri

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `TAX_PRODUCT_CATEGORY` | VARCHAR2 |  | Vergi ürün kategorisi |
| `GL_ID_REV` | NUMBER |  | Gelir hesabı * |
| `MEMO_LINE_ID` | NUMBER |  | Standart fatura kalemi * |
| `ORG_ID` | NUMBER |  | Faaliyet birimi (org_id) * |
| `LINE_TYPE` | VARCHAR2 |  | Satır türü * |
| `UNIT_STD_PRICE` | NUMBER |  | Standart birim fiyatı * |
| `UOM_CODE` | VARCHAR2 |  | Birim kodu * |
| `START_DATE` | DATE |  | Başlangıç tarihi * |
| `END_DATE` | DATE |  | Bitiş tarihi * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `GL_ID_REV` | [`GL_CODE_COMBINATIONS`](01-genel-muhasebe.md#gl_code_combinations) | CODE_COMBINATION_ID ile eşleşir |
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | ORGANIZATION_ID ile eşleşir |

## AR_COLLECTORS

Tahsilat sorumluları

> Sorgularda görülen, açıklaması yazılmayan alanlar: `ALIAS`

**Birincil anahtar:** `COLLECTOR_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `COLLECTOR_ID` | NUMBER |  | Tahsilat sorumlusu |
| `NAME` | VARCHAR2 |  | Ad |
| `RESOURCE_ID` | NUMBER |  | Kaynak kişi (CRM) |
| `EMPLOYEE_ID` | NUMBER |  | Çalışan |
| `DESCRIPTION` | VARCHAR2 |  | Açıklama * |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |
| `LAST_UPDATED_BY` | NUMBER |  | Son değiştiren kullanıcı |
| `LAST_UPDATE_DATE` | DATE |  | Son değişiklik tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `EMPLOYEE_ID` | [`PER_ALL_PEOPLE_F`](20-insan-kaynaklari.md#per_all_people_f) | PERSON_ID ile eşleşir |

## AR_STATEMENT_CYCLES

Hesap özeti dönemleri

**Birincil anahtar:** `STATEMENT_CYCLE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `STATEMENT_CYCLE_ID` | NUMBER |  | Hesap özeti dönemi |
| `NAME` | VARCHAR2 |  | Ad |
| `DESCRIPTION` | VARCHAR2 |  | Açıklama * |
| `INTERVAL` | VARCHAR2 |  | Dönem aralığı * |

## AR_AGING_BUCKETS

Yaşlandırma tanımları

**Birincil anahtar:** `AGING_BUCKET_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AGING_BUCKET_ID` | NUMBER |  | Yaşlandırma tanımı |
| `AGING_TYPE` | VARCHAR2 |  | Yaşlandırma türü |
| `BUCKET_NAME` | VARCHAR2 |  | Yaşlandırma tanımının adı |
| `STATUS` | VARCHAR2 |  | Durum (A etkin, I pasif) |

## AR_AGING_BUCKET_LINES_B

Yaşlandırma dilimleri

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AGING_BUCKET_ID` | NUMBER |  | Yaşlandırma tanımı |
| `AGING_BUCKET_LINE_ID` | NUMBER |  | Yaşlandırma dilimi |
| `BUCKET_SEQUENCE_NUM` | NUMBER |  | Dilim sırası |
| `DAYS_START` | NUMBER |  | Dilimin ilk günü |
| `DAYS_TO` | NUMBER |  | Dilimin son günü |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AGING_BUCKET_ID` | [`AR_AGING_BUCKETS`](#ar_aging_buckets) | AGING_BUCKET_ID ile eşleşir |

## AR_SYSTEM_PARAMETERS_ALL

Alacaklar sistem ayarları

> Bütün faaliyet birimlerini birlikte tutar: `ORG_ID` süzgeci yazın.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ORG_ID` | NUMBER |  | Faaliyet birimi (org_id) |
| `SET_OF_BOOKS_ID` | NUMBER |  | Defter kimliği (11i, SOB) |
| `CODE_COMBINATION_ID_GAIN` | NUMBER |  | Kur farkı geliri hesabı * |
| `LAST_UPDATE_DATE` | DATE |  | Son değişiklik tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | ORGANIZATION_ID ile eşleşir |
| `SET_OF_BOOKS_ID` | [`GL_LEDGERS`](01-genel-muhasebe.md#gl_ledgers) | LEDGER_ID ile eşleşir |

## AR_CONS_INV_ALL

Birleştirilmiş faturalar

> Bütün faaliyet birimlerini birlikte tutar: `ORG_ID` süzgeci yazın.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CONS_BILLING_NUMBER` | VARCHAR2 |  | Birleştirilmiş fatura numarası |
| `CONS_INV_ID` | NUMBER |  | Birleştirilmiş fatura * |
| `CUSTOMER_ID` | NUMBER |  | Müşteri kimliği * |
| `SITE_USE_ID` | NUMBER |  | Adres kullanımı * |
| `CUT_OFF_DATE` | DATE |  | Kesim tarihi * |
| `DUE_DATE` | DATE |  | Vade tarihi * |
| `BILLING_DATE` | DATE |  | Faturalama tarihi * |
| `CURRENCY_CODE` | VARCHAR2 |  | Para birimi * |
| `BEGINNING_BALANCE` | NUMBER |  | Açılış bakiyesi * |
| `ENDING_BALANCE` | NUMBER |  | Kapanış bakiyesi * |
| `STATUS` | VARCHAR2 |  | Durum * |
| `ORG_ID` | NUMBER |  | Faaliyet birimi (org_id) * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CUSTOMER_ID` | [`HZ_CUST_ACCOUNTS`](06-musteri.md#hz_cust_accounts) | CUST_ACCOUNT_ID ile eşleşir |
| `SITE_USE_ID` | [`HZ_CUST_SITE_USES_ALL`](06-musteri.md#hz_cust_site_uses_all) | SITE_USE_ID ile eşleşir |
| `CURRENCY_CODE` | [`FND_CURRENCIES`](21-kurulus.md#fnd_currencies) | CURRENCY_CODE ile eşleşir |
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | ORGANIZATION_ID ile eşleşir |

## AR_LOOKUPS

Alacaklar kod listeleri

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOOKUP_CODE` | VARCHAR2 |  | Kod |
| `LOOKUP_TYPE` | VARCHAR2 |  | Kod listesi türü |
| `MEANING` | VARCHAR2 |  | Anlamı |
| `DESCRIPTION` | VARCHAR2 |  | Açıklama * |
| `ENABLED_FLAG` | VARCHAR2 |  | Etkin işareti * |

## RA_SALESREPS_ALL

Satış temsilcileri (eski görünüm)

> Sürüm 12'de asıl kayıtlar `JTF_RS_SALESREPS` tablosundadır; bu ad geriye dönük uyumluluk için durur.

> Bütün faaliyet birimlerini birlikte tutar: `ORG_ID` süzgeci yazın.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `NAME` | VARCHAR2 |  | Ad |
| `ORG_ID` | NUMBER |  | Faaliyet birimi (org_id) |
| `SALESREP_ID` | NUMBER |  | Satış temsilcisi |
| `RESOURCE_ID` | NUMBER |  | Kaynak kişi (CRM) |
| `SALESREP_NUMBER` | VARCHAR2 |  | Satış temsilcisi numarası * |
| `STATUS` | VARCHAR2 |  | Durum (A etkin, I pasif) * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | ORGANIZATION_ID ile eşleşir |
| `SALESREP_ID` | [`JTF_RS_SALESREPS`](11-siparis.md#jtf_rs_salesreps) | SALESREP_ID ile eşleşir |
