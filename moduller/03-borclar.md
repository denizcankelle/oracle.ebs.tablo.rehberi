# Borçlar (AP) Modülü

[← Ana sayfa](../README.md) · 30 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`AP_INVOICES_ALL`](#ap_invoices_all) | Tedarikçi faturası başlıkları | 50 |
| [`AP_INVOICE_LINES_ALL`](#ap_invoice_lines_all) | Tedarikçi faturası satırları (12 ve sonrası) | 38 |
| [`AP_INVOICE_DISTRIBUTIONS_ALL`](#ap_invoice_distributions_all) | Fatura muhasebe dağıtımları | 36 |
| [`AP_PAYMENT_SCHEDULES_ALL`](#ap_payment_schedules_all) | Fatura taksitleri ve vadeleri | 24 |
| [`AP_INVOICE_PAYMENTS_ALL`](#ap_invoice_payments_all) | Fatura ile ödeme eşleşmesi | 21 |
| [`AP_CHECKS_ALL`](#ap_checks_all) | Ödemeler (çek, havale, EFT) | 35 |
| [`AP_HOLDS_ALL`](#ap_holds_all) | Fatura engelleri (hold) | 11 |
| [`AP_HOLD_CODES`](#ap_hold_codes) | Fatura engeli kodları | 9 |
| [`AP_BATCHES_ALL`](#ap_batches_all) | Fatura toplu işleri | 6 |
| [`AP_TERMS_TL`](#ap_terms_tl) | Ödeme koşulları | 14 |
| [`AP_TERMS_LINES`](#ap_terms_lines) | Ödeme koşulunun satırları | 6 |
| [`AP_DISTRIBUTION_SETS_ALL`](#ap_distribution_sets_all) | Hazır dağıtım kümeleri | 5 |
| [`AP_DISTRIBUTION_SET_LINES_ALL`](#ap_distribution_set_lines_all) | Dağıtım kümesinin satırları | 9 |
| [`AP_INVOICES_INTERFACE`](#ap_invoices_interface) | Fatura aktarım başlıkları | 10 |
| [`AP_INVOICE_LINES_INTERFACE`](#ap_invoice_lines_interface) | Fatura aktarım satırları | 9 |
| [`AP_INTERFACE_REJECTIONS`](#ap_interface_rejections) | Aktarımda reddedilen kayıtlar | 5 |
| [`AP_PREPAY_HISTORY_ALL`](#ap_prepay_history_all) | Avans uygulama geçmişi | 10 |
| [`AP_PREPAY_APP_DISTS`](#ap_prepay_app_dists) | Avans uygulama dağıtımları | 7 |
| [`AP_PAYMENT_HISTORY_ALL`](#ap_payment_history_all) | Ödeme durum geçmişi | 9 |
| [`AP_INV_APRVL_HIST_ALL`](#ap_inv_aprvl_hist_all) | Fatura onay geçmişi | 11 |
| [`AP_INV_SELECTION_CRITERIA_ALL`](#ap_inv_selection_criteria_all) | Toplu ödeme seçim ölçütleri | 10 |
| [`AP_SELECTED_INVOICES_ALL`](#ap_selected_invoices_all) | Toplu ödemeye seçilen faturalar | 11 |
| [`AP_EXPENSE_REPORT_HEADERS_ALL`](#ap_expense_report_headers_all) | Masraf raporu başlıkları | 17 |
| [`AP_EXPENSE_REPORT_LINES_ALL`](#ap_expense_report_lines_all) | Masraf raporu satırları | 11 |
| [`AP_SYSTEM_PARAMETERS_ALL`](#ap_system_parameters_all) | Borçlar sistem ayarları | 5 |
| [`FINANCIALS_SYSTEM_PARAMS_ALL`](#financials_system_params_all) | Finans sistem ayarları | 9 |
| [`AP_TAX_CODES_ALL`](#ap_tax_codes_all) | 11i vergi kodları | 10 |
| [`AP_AWT_GROUPS`](#ap_awt_groups) | Stopaj grupları | 4 |
| [`AP_AWT_TAX_RATES_ALL`](#ap_awt_tax_rates_all) | Stopaj oranları | 14 |
| [`AP_LOOKUP_CODES`](#ap_lookup_codes) | Borçlar kod listeleri | 6 |

## AP_INVOICES_ALL

Tedarikçi faturası başlıkları

> Bütün faaliyet birimlerini birlikte tutar: `ORG_ID` süzgeci yazın.

> Sorgularda görülen, açıklaması yazılmayan alanlar: `DISCOUNT_AMOUNT_TAKEN`, `DISPUTE_REASON`, `INVOICE_RECEIVED_DATE`, `ORIGINAL_INVOICE_AMOUNT`, `PAYMENT_CROSS_RATE_TYPE`, `PAY_CURR_INVOICE_AMOUNT`, `RECURRING_PAYMENT_ID`, `TEMP_CANCELLED_AMOUNT`, `VALIDATED_TAX_AMOUNT`

**Birincil anahtar:** `INVOICE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `INVOICE_ID` | NUMBER |  | Fatura |
| `INVOICE_NUM` | VARCHAR2 |  | Fatura numarası |
| `VENDOR_ID` | NUMBER |  | Tedarikçi |
| `INVOICE_AMOUNT` | NUMBER |  | Fatura tutarı |
| `INVOICE_DATE` | DATE |  | Fatura tarihi |
| `DOC_SEQUENCE_VALUE` | NUMBER |  | Belge sıra numarası |
| `GL_DATE` | DATE |  | Muhasebe (GL) tarihi |
| `INVOICE_CURRENCY_CODE` | VARCHAR2 |  | Fatura para birimi |
| `INVOICE_TYPE_LOOKUP_CODE` | VARCHAR2 |  | Fatura türü (STANDARD, CREDIT, DEBIT, PREPAYMENT, EXPENSE REPORT, MIXED) |
| `PAYMENT_STATUS_FLAG` | VARCHAR2 |  | Ödeme durumu (Y ödendi, P kısmen, N ödenmedi) |
| `CANCELLED_DATE` | DATE |  | İptal tarihi |
| `ORG_ID` | NUMBER |  | Faaliyet birimi (org_id) |
| `EXCHANGE_RATE` | NUMBER |  | Kur değeri |
| `VENDOR_SITE_ID` | NUMBER |  | Tedarikçi adresi |
| `DESCRIPTION` | VARCHAR2 |  | Açıklama |
| `AMOUNT_PAID` | NUMBER |  | Ödenen tutar |
| `PAYMENT_CURRENCY_CODE` | VARCHAR2 |  | Ödeme para birimi |
| `ACCTS_PAY_CODE_COMBINATION_ID` | NUMBER |  | Satıcılar (borç) hesabı |
| `TERMS_ID` | NUMBER |  | Ödeme koşulu (borçlar) |
| `WFAPPROVAL_STATUS` | VARCHAR2 |  | İş akışı onay durumu |
| `SOURCE` | VARCHAR2 |  | Kaynak |
| `TERMS_DATE` | DATE |  | Vade başlangıç tarihi |
| `VALIDATION_REQUEST_ID` | NUMBER |  | Doğrulama isteği |
| `CANCELLED_AMOUNT` | NUMBER |  | İptal edilen tutar |
| `SET_OF_BOOKS_ID` | NUMBER |  | Defter kimliği (11i, SOB) |
| `TOTAL_TAX_AMOUNT` | NUMBER |  | Toplam vergi tutarı |
| `EXCHANGE_DATE` | DATE |  | Kur günü |
| `EXCHANGE_RATE_TYPE` | VARCHAR2 |  | Kur türü (belge) |
| `BASE_AMOUNT` | NUMBER |  | Tutar (şirket para birimi) |
| `PARTY_ID` | NUMBER |  | Taraf |
| `PAY_GROUP_LOOKUP_CODE` | VARCHAR2 |  | Ödeme grubu |
| `QUICK_PO_HEADER_ID` | NUMBER |  | Hızlı eşleşen sipariş |
| `BATCH_ID` | NUMBER |  | Toplu iş |
| `GOODS_RECEIVED_DATE` | DATE |  | Malın teslim alındığı tarih |
| `PAYMENT_CROSS_RATE` | NUMBER |  | Ödeme çapraz kuru |
| `PAYMENT_METHOD_CODE` | VARCHAR2 |  | Ödeme yöntemi |
| `AMOUNT_APPLICABLE_TO_DISCOUNT` | NUMBER |  | İndirime esas tutar |
| `EXCLUSIVE_PAYMENT_FLAG` | VARCHAR2 |  | Ayrı ödensin mi? |
| `VOUCHER_NUM` | VARCHAR2 |  | Fiş numarası |
| `APPROVED_AMOUNT` | NUMBER |  | Onaylanan tutar |
| `CANCELLED_BY` | NUMBER |  | İptal eden |
| `DOC_CATEGORY_CODE` | VARCHAR2 |  | Belge kategorisi |
| `PAYMENT_CROSS_RATE_DATE` | DATE |  | Ödeme çapraz kur tarihi |
| `EXPENDITURE_ORGANIZATION_ID` | NUMBER |  | Harcamayı yapan kuruluş |
| `PARTY_SITE_ID` | NUMBER |  | Tarafın adresi |
| `TAX_AMOUNT` | NUMBER |  | Vergi tutarı |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |
| `LAST_UPDATED_BY` | NUMBER |  | Son değiştiren kullanıcı |
| `LAST_UPDATE_DATE` | DATE |  | Son değişiklik tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `VENDOR_ID` | [`AP_SUPPLIERS`](04-tedarikci.md#ap_suppliers) | VENDOR_ID ile eşleşir |
| `INVOICE_CURRENCY_CODE` | [`FND_CURRENCIES`](21-kurulus.md#fnd_currencies) | CURRENCY_CODE ile eşleşir |
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | ORGANIZATION_ID ile eşleşir |
| `VENDOR_SITE_ID` | [`AP_SUPPLIER_SITES_ALL`](04-tedarikci.md#ap_supplier_sites_all) | VENDOR_SITE_ID ile eşleşir |
| `PAYMENT_CURRENCY_CODE` | [`FND_CURRENCIES`](21-kurulus.md#fnd_currencies) | CURRENCY_CODE ile eşleşir |
| `ACCTS_PAY_CODE_COMBINATION_ID` | [`GL_CODE_COMBINATIONS`](01-genel-muhasebe.md#gl_code_combinations) | CODE_COMBINATION_ID ile eşleşir |
| `TERMS_ID` | [`AP_TERMS_TL`](#ap_terms_tl) | TERM_ID ile eşleşir |
| `SET_OF_BOOKS_ID` | [`GL_LEDGERS`](01-genel-muhasebe.md#gl_ledgers) | LEDGER_ID ile eşleşir |
| `PARTY_ID` | [`HZ_PARTIES`](06-musteri.md#hz_parties) | PARTY_ID ile eşleşir |
| `BATCH_ID` | [`AP_BATCHES_ALL`](#ap_batches_all) | BATCH_ID ile eşleşir |
| `PARTY_SITE_ID` | [`HZ_PARTY_SITES`](06-musteri.md#hz_party_sites) | PARTY_SITE_ID ile eşleşir |

## AP_INVOICE_LINES_ALL

Tedarikçi faturası satırları (12 ve sonrası)

> Bütün faaliyet birimlerini birlikte tutar: `ORG_ID` süzgeci yazın.

> Sorgularda görülen, açıklaması yazılmayan alanlar: `ASSET_BOOK_TYPE_CODE`, `CORRECTED_INV_ID`

**Birincil anahtar:** `INVOICE_ID`, `LINE_NUMBER`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `INVOICE_ID` | NUMBER |  | Fatura |
| `LINE_NUMBER` | NUMBER |  | Satır no |
| `AMOUNT` | NUMBER |  | Tutar |
| `TAX_CLASSIFICATION_CODE` | VARCHAR2 |  | Vergi sınıfı kodu |
| `LINE_TYPE_LOOKUP_CODE` | VARCHAR2 |  | Satır türü (ITEM, TAX, FREIGHT) |
| `AWT_GROUP_ID` | NUMBER |  | Stopaj grubu |
| `PO_HEADER_ID` | NUMBER |  | Satınalma siparişi (kimlik) |
| `PO_LINE_ID` | NUMBER |  | Sipariş satırı |
| `DESCRIPTION` | VARCHAR2 |  | Açıklama |
| `QUANTITY_INVOICED` | NUMBER |  | Faturaya yazılan miktar |
| `DEFAULT_DIST_CCID` | NUMBER |  | Varsayılan dağıtım hesabı |
| `DISCARDED_FLAG` | VARCHAR2 |  | Atılan satır mı? |
| `RCV_TRANSACTION_ID` | NUMBER |  | Mal kabul hareketi |
| `TAX_RATE` | NUMBER |  | Vergi oranı |
| `UNIT_MEAS_LOOKUP_CODE` | VARCHAR2 |  | Ölçü birimi (sipariş) |
| `UNIT_PRICE` | NUMBER |  | Birim fiyat |
| `ACCOUNTING_DATE` | DATE |  | Muhasebe tarihi |
| `INVENTORY_ITEM_ID` | NUMBER |  | Stok kimliği |
| `LINE_SOURCE` | VARCHAR2 |  | Satırın kaynağı |
| `PO_DISTRIBUTION_ID` | NUMBER |  | Sipariş dağıtımı |
| `PO_LINE_LOCATION_ID` | NUMBER |  | Sipariş teslimat planı |
| `ORG_ID` | NUMBER |  | Faaliyet birimi (org_id) |
| `PO_RELEASE_ID` | NUMBER |  | Çerçeve sipariş çekişi |
| `TAX` | VARCHAR2 |  | Vergi |
| `TAX_RATE_CODE` | VARCHAR2 |  | Vergi oranı kodu |
| `TAX_REGIME_CODE` | VARCHAR2 |  | Vergi rejimi |
| `ASSET_CATEGORY_ID` | NUMBER |  | Varlık kategorisi |
| `BASE_AMOUNT` | NUMBER |  | Tutar (şirket para birimi) |
| `EXPENDITURE_ORGANIZATION_ID` | NUMBER |  | Harcamayı yapan kuruluş |
| `ITEM_DESCRIPTION` | VARCHAR2 |  | Stok açıklaması |
| `ORIGINAL_AMOUNT` | NUMBER |  | İlk tutar (işlem) |
| `PERIOD_NAME` | VARCHAR2 |  | Dönem adı |
| `PROJECT_ID` | NUMBER |  | Proje |
| `SHIP_TO_LOCATION_ID` | NUMBER |  | Teslim edilecek yer |
| `TAX_JURISDICTION_CODE` | VARCHAR2 |  | Vergi yetki alanı |
| `TAX_STATUS_CODE` | VARCHAR2 |  | Vergi durumu |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |
| `LAST_UPDATE_DATE` | DATE |  | Son değişiklik tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `INVOICE_ID` | [`AP_INVOICES_ALL`](#ap_invoices_all) | INVOICE_ID ile eşleşir |
| `PO_HEADER_ID` | [`PO_HEADERS_ALL`](10-satinalma.md#po_headers_all) | PO_HEADER_ID ile eşleşir |
| `PO_LINE_ID` | [`PO_LINES_ALL`](10-satinalma.md#po_lines_all) | PO_LINE_ID ile eşleşir |
| `INVENTORY_ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | INVENTORY_ITEM_ID ile eşleşir |
| `PO_DISTRIBUTION_ID` | [`PO_DISTRIBUTIONS_ALL`](10-satinalma.md#po_distributions_all) | PO_DISTRIBUTION_ID ile eşleşir |
| `PO_LINE_LOCATION_ID` | [`PO_LINE_LOCATIONS_ALL`](10-satinalma.md#po_line_locations_all) | LINE_LOCATION_ID ile eşleşir |
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | ORGANIZATION_ID ile eşleşir |
| `PO_RELEASE_ID` | [`PO_RELEASES_ALL`](10-satinalma.md#po_releases_all) | PO_RELEASE_ID ile eşleşir |
| `ASSET_CATEGORY_ID` | [`FA_CATEGORIES_B`](09-duran-varlik.md#fa_categories_b) | CATEGORY_ID ile eşleşir |
| `PROJECT_ID` | [`PA_PROJECTS_ALL`](19-proje.md#pa_projects_all) | PROJECT_ID ile eşleşir |
| `SHIP_TO_LOCATION_ID` | [`HR_LOCATIONS_ALL`](21-kurulus.md#hr_locations_all) | LOCATION_ID ile eşleşir |

## AP_INVOICE_DISTRIBUTIONS_ALL

Fatura muhasebe dağıtımları

> Bütün faaliyet birimlerini birlikte tutar: `ORG_ID` süzgeci yazın.

> Sorgularda görülen, açıklaması yazılmayan alanlar: `ACCRUAL_POSTED_FLAG`, `CANCELLATION_FLAG`, `DIST_MATCH_TYPE`, `PARENT_REVERSAL_ID`, `PA_QUANTITY`, `SUMMARY_TAX_LINE_ID`, `TAX_RECOVERY_OVERRIDE_FLAG`, `TAX_RECOVERY_RATE`, `TOTAL_DIST_AMOUNT`, `WITHHOLDING_TAX_CODE_ID`

**Birincil anahtar:** `INVOICE_DISTRIBUTION_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `INVOICE_DISTRIBUTION_ID` | NUMBER |  | Fatura dağıtımı |
| `INVOICE_ID` | NUMBER |  | Fatura |
| `INVOICE_LINE_NUMBER` | NUMBER |  | Fatura satır numarası |
| `AMOUNT` | NUMBER |  | Tutar |
| `PO_DISTRIBUTION_ID` | NUMBER |  | Sipariş dağıtımı |
| `DIST_CODE_COMBINATION_ID` | NUMBER |  | Dağıtım hesabı (birleşim kimliği) |
| `DISTRIBUTION_LINE_NUMBER` | NUMBER |  | Dağıtım satır numarası |
| `ACCOUNTING_DATE` | DATE |  | Muhasebe tarihi |
| `LINE_TYPE_LOOKUP_CODE` | VARCHAR2 |  | Satır türü (ITEM, TAX, FREIGHT) |
| `DESCRIPTION` | VARCHAR2 |  | Açıklama |
| `PERIOD_NAME` | VARCHAR2 |  | Dönem adı |
| `PROJECT_ID` | NUMBER |  | Proje |
| `QUANTITY_INVOICED` | NUMBER |  | Faturaya yazılan miktar |
| `BASE_AMOUNT` | NUMBER |  | Tutar (şirket para birimi) |
| `TASK_ID` | NUMBER |  | Görev |
| `RCV_TRANSACTION_ID` | NUMBER |  | Mal kabul hareketi |
| `RECOVERY_RATE_NAME` | VARCHAR2 |  | Vergi indirim oranı adı |
| `ACCOUNTING_EVENT_ID` | NUMBER |  | Muhasebe olayı |
| `MATCH_STATUS_FLAG` | VARCHAR2 |  | Doğrulama durumu (A onaylı, T test, N ve boş doğrulanmadı) |
| `RECOVERY_RATE_ID` | NUMBER |  | Vergi indirim oranı |
| `EXPENDITURE_ITEM_DATE` | DATE |  | Harcama tarihi |
| `PA_ADDITION_FLAG` | VARCHAR2 |  | Projelere aktarıldı mı? |
| `POSTED_FLAG` | VARCHAR2 |  | Kaydedildi mi? |
| `TAX_CODE_ID` | NUMBER |  | Vergi kodu kimliği |
| `UNIT_PRICE` | NUMBER |  | Birim fiyat |
| `EXPENDITURE_TYPE` | VARCHAR2 |  | Harcama türü |
| `ORG_ID` | NUMBER |  | Faaliyet birimi (org_id) |
| `REFERENCE_2` | VARCHAR2 |  | Referans 2 (alt defter) |
| `REVERSAL_FLAG` | VARCHAR2 |  | Ters kayıt mı? |
| `VAT_CODE` | VARCHAR2 |  | Vergi kodu (11i) |
| `ENCUMBERED_FLAG` | VARCHAR2 |  | Taahhüt edildi mi? * |
| `TAX_RECOVERABLE_FLAG` | VARCHAR2 |  | Vergi indirilebilir mi? * |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |
| `LAST_UPDATED_BY` | NUMBER |  | Son değiştiren kullanıcı |
| `LAST_UPDATE_DATE` | DATE |  | Son değişiklik tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `INVOICE_ID` | [`AP_INVOICES_ALL`](#ap_invoices_all) | INVOICE_ID ile eşleşir |
| `PO_DISTRIBUTION_ID` | [`PO_DISTRIBUTIONS_ALL`](10-satinalma.md#po_distributions_all) | PO_DISTRIBUTION_ID ile eşleşir |
| `DIST_CODE_COMBINATION_ID` | [`GL_CODE_COMBINATIONS`](01-genel-muhasebe.md#gl_code_combinations) | CODE_COMBINATION_ID ile eşleşir |
| `PROJECT_ID` | [`PA_PROJECTS_ALL`](19-proje.md#pa_projects_all) | PROJECT_ID ile eşleşir |
| `TASK_ID` | [`PA_TASKS`](19-proje.md#pa_tasks) | TASK_ID ile eşleşir |
| `RCV_TRANSACTION_ID` | [`RCV_TRANSACTIONS`](10-satinalma.md#rcv_transactions) | TRANSACTION_ID ile eşleşir |
| `EXPENDITURE_TYPE` | [`PA_EXPENDITURE_TYPES`](19-proje.md#pa_expenditure_types) | EXPENDITURE_TYPE ile eşleşir |
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | ORGANIZATION_ID ile eşleşir |

## AP_PAYMENT_SCHEDULES_ALL

Fatura taksitleri ve vadeleri

> Sorgularda görülen, açıklaması yazılmayan alanlar: `PAYMENT_METHOD_LOOKUP_CODE`

**Birincil anahtar:** `INVOICE_ID`, `PAYMENT_NUM`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `INVOICE_ID` | NUMBER |  | Fatura |
| `PAYMENT_NUM` | NUMBER |  | Taksit numarası |
| `DUE_DATE` | DATE |  | Vade tarihi |
| `AMOUNT_REMAINING` | NUMBER |  | Ödenmemiş tutar |
| `HOLD_FLAG` | VARCHAR2 |  | Engelli mi? |
| `PAYMENT_STATUS_FLAG` | VARCHAR2 |  | Ödeme durumu (Y ödendi, P kısmen, N ödenmedi) |
| `GROSS_AMOUNT` | NUMBER |  | Brüt tutar |
| `PAYMENT_PRIORITY` | NUMBER |  | Ödeme önceliği |
| `CHECKRUN_ID` | NUMBER |  | Ödeme toplu işi |
| `EXTERNAL_BANK_ACCOUNT_ID` | NUMBER |  | Dış banka hesabı |
| `PAYMENT_METHOD_CODE` | VARCHAR2 |  | Ödeme yöntemi |
| `DISCOUNT_AMOUNT_AVAILABLE` | NUMBER |  | Kullanılabilir indirim |
| `DISCOUNT_AMOUNT_REMAINING` | NUMBER |  | Kalan indirim |
| `DISCOUNT_DATE` | DATE |  | İndirim son tarihi |
| `FUTURE_PAY_DUE_DATE` | DATE |  | Vadeli ödemenin vadesi |
| `IBY_HOLD_REASON` | VARCHAR2 |  | Ödeme engeli nedeni |
| `INV_CURR_GROSS_AMOUNT` | NUMBER |  | Brüt tutar (fatura para birimi) |
| `SECOND_DISCOUNT_DATE` | DATE |  | İkinci indirim tarihi |
| `SECOND_DISC_AMT_AVAILABLE` | NUMBER |  | İkinci indirim tutarı |
| `THIRD_DISCOUNT_DATE` | DATE |  | Üçüncü indirim tarihi |
| `THIRD_DISC_AMT_AVAILABLE` | NUMBER |  | Üçüncü indirim tutarı |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |
| `LAST_UPDATED_BY` | NUMBER |  | Son değiştiren kullanıcı |
| `LAST_UPDATE_DATE` | DATE |  | Son değişiklik tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `INVOICE_ID` | [`AP_INVOICES_ALL`](#ap_invoices_all) | INVOICE_ID ile eşleşir |
| `CHECKRUN_ID` | [`AP_INV_SELECTION_CRITERIA_ALL`](#ap_inv_selection_criteria_all) | CHECKRUN_ID ile eşleşir |

## AP_INVOICE_PAYMENTS_ALL

Fatura ile ödeme eşleşmesi

> Bütün faaliyet birimlerini birlikte tutar: `ORG_ID` süzgeci yazın.

> Sorgularda görülen, açıklaması yazılmayan alanlar: `ASSETS_ADDITION_FLAG`, `DISCOUNT_LOST`, `INVOICE_PAYMENT_TYPE`

**Birincil anahtar:** `INVOICE_PAYMENT_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `INVOICE_PAYMENT_ID` | NUMBER |  | Fatura ödeme kaydı |
| `CHECK_ID` | NUMBER |  | Ödeme (çek) |
| `INVOICE_ID` | NUMBER |  | Fatura |
| `AMOUNT` | NUMBER |  | Tutar |
| `ACCOUNTING_DATE` | DATE |  | Muhasebe tarihi |
| `PAYMENT_NUM` | NUMBER |  | Taksit numarası |
| `ORG_ID` | NUMBER |  | Faaliyet birimi (org_id) |
| `DISCOUNT_TAKEN` | NUMBER |  | Kullanılan indirim |
| `SET_OF_BOOKS_ID` | NUMBER |  | Defter kimliği (11i, SOB) |
| `PAYMENT_BASE_AMOUNT` | NUMBER |  | Ödeme tutarı (şirket para birimi) |
| `ASSET_CODE_COMBINATION_ID` | NUMBER |  | Varlık hesabı |
| `EXCHANGE_DATE` | DATE |  | Kur günü |
| `EXCHANGE_RATE_TYPE` | VARCHAR2 |  | Kur türü (belge) |
| `JE_BATCH_ID` | NUMBER |  | Yevmiye toplu işi |
| `PERIOD_NAME` | VARCHAR2 |  | Dönem adı |
| `REVERSAL_FLAG` | VARCHAR2 |  | Ters kayıt mı? |
| `POSTED_FLAG` | VARCHAR2 |  | Kaydedildi mi? * |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |
| `LAST_UPDATED_BY` | NUMBER |  | Son değiştiren kullanıcı |
| `LAST_UPDATE_DATE` | DATE |  | Son değişiklik tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CHECK_ID` | [`AP_CHECKS_ALL`](#ap_checks_all) | CHECK_ID ile eşleşir |
| `INVOICE_ID` | [`AP_INVOICES_ALL`](#ap_invoices_all) | INVOICE_ID ile eşleşir |
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | ORGANIZATION_ID ile eşleşir |
| `SET_OF_BOOKS_ID` | [`GL_LEDGERS`](01-genel-muhasebe.md#gl_ledgers) | LEDGER_ID ile eşleşir |
| `ASSET_CODE_COMBINATION_ID` | [`GL_CODE_COMBINATIONS`](01-genel-muhasebe.md#gl_code_combinations) | CODE_COMBINATION_ID ile eşleşir |
| `JE_BATCH_ID` | [`GL_JE_BATCHES`](01-genel-muhasebe.md#gl_je_batches) | JE_BATCH_ID ile eşleşir |

## AP_CHECKS_ALL

Ödemeler (çek, havale, EFT)

> Bütün faaliyet birimlerini birlikte tutar: `ORG_ID` süzgeci yazın.

> Sorgularda görülen, açıklaması yazılmayan alanlar: `CLEARED_BASE_AMOUNT`, `CLEARED_DATE`, `MAX_AIPA_INVOICE_ID`, `REMIT_TO_SUPPLIER_NAME`, `REMIT_TO_SUPPLIER_SITE`

**Birincil anahtar:** `CHECK_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CHECK_ID` | NUMBER |  | Ödeme (çek) |
| `CHECK_NUMBER` | NUMBER |  | Ödeme (çek) numarası |
| `CHECK_DATE` | DATE |  | Ödeme tarihi |
| `STATUS_LOOKUP_CODE` | VARCHAR2 |  | Durum (ödeme): NEGOTIABLE, CLEARED, VOIDED |
| `AMOUNT` | NUMBER |  | Tutar |
| `DOC_SEQUENCE_VALUE` | NUMBER |  | Belge sıra numarası |
| `CE_BANK_ACCT_USE_ID` | NUMBER |  | Banka hesabı kullanım kaydı |
| `VENDOR_ID` | NUMBER |  | Tedarikçi |
| `VENDOR_NAME` | VARCHAR2 |  | Tedarikçi adı |
| `CURRENCY_CODE` | VARCHAR2 |  | Para birimi |
| `PAYMENT_METHOD_CODE` | VARCHAR2 |  | Ödeme yöntemi |
| `VOID_DATE` | DATE |  | Geçersiz kılınma tarihi |
| `ORG_ID` | NUMBER |  | Faaliyet birimi (org_id) |
| `BANK_ACCOUNT_NAME` | VARCHAR2 |  | Banka hesabı adı |
| `BASE_AMOUNT` | NUMBER |  | Tutar (şirket para birimi) |
| `CLEARED_AMOUNT` | NUMBER |  | Bankada gerçekleşen tutar |
| `STOPPED_DATE` | DATE |  | Durdurulma tarihi |
| `TREASURY_PAY_DATE` | DATE |  | Hazine ödeme tarihi |
| `EXCHANGE_RATE` | NUMBER |  | Kur değeri |
| `PAYMENT_DOCUMENT_ID` | NUMBER |  | Ödeme belgesi (çek stoku) |
| `PAYMENT_PROFILE_ID` | NUMBER |  | Ödeme profili |
| `CHECKRUN_ID` | NUMBER |  | Ödeme toplu işi |
| `FUTURE_PAY_DUE_DATE` | DATE |  | Vadeli ödemenin vadesi |
| `PARTY_ID` | NUMBER |  | Taraf |
| `VENDOR_SITE_CODE` | VARCHAR2 |  | Tedarikçi adres kodu |
| `BANK_ACCOUNT_NUM` | VARCHAR2 |  | Banka hesap numarası |
| `CHECKRUN_NAME` | VARCHAR2 |  | Ödeme toplu işi adı |
| `EXCHANGE_DATE` | DATE |  | Kur günü |
| `EXCHANGE_RATE_TYPE` | VARCHAR2 |  | Kur türü (belge) |
| `PARTY_SITE_ID` | NUMBER |  | Tarafın adresi |
| `VENDOR_SITE_ID` | NUMBER |  | Tedarikçi adresi |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |
| `LAST_UPDATED_BY` | NUMBER |  | Son değiştiren kullanıcı |
| `LAST_UPDATE_DATE` | DATE |  | Son değişiklik tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CE_BANK_ACCT_USE_ID` | [`CE_BANK_ACCT_USES_ALL`](07-banka.md#ce_bank_acct_uses_all) | BANK_ACCT_USE_ID ile eşleşir |
| `VENDOR_ID` | [`AP_SUPPLIERS`](04-tedarikci.md#ap_suppliers) | VENDOR_ID ile eşleşir |
| `CURRENCY_CODE` | [`FND_CURRENCIES`](21-kurulus.md#fnd_currencies) | CURRENCY_CODE ile eşleşir |
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | ORGANIZATION_ID ile eşleşir |
| `CHECKRUN_ID` | [`AP_INV_SELECTION_CRITERIA_ALL`](#ap_inv_selection_criteria_all) | CHECKRUN_ID ile eşleşir |
| `PARTY_ID` | [`HZ_PARTIES`](06-musteri.md#hz_parties) | PARTY_ID ile eşleşir |
| `PARTY_SITE_ID` | [`HZ_PARTY_SITES`](06-musteri.md#hz_party_sites) | PARTY_SITE_ID ile eşleşir |
| `VENDOR_SITE_ID` | [`AP_SUPPLIER_SITES_ALL`](04-tedarikci.md#ap_supplier_sites_all) | VENDOR_SITE_ID ile eşleşir |

## AP_HOLDS_ALL

Fatura engelleri (hold)

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `INVOICE_ID` | NUMBER |  | Fatura |
| `RELEASE_LOOKUP_CODE` | VARCHAR2 |  | Engeli kaldırma nedeni |
| `HOLD_DATE` | DATE |  | Engel tarihi |
| `HOLD_LOOKUP_CODE` | VARCHAR2 |  | Engel kodu |
| `HELD_BY` | NUMBER |  | Engeli koyan |
| `HOLD_REASON` | VARCHAR2 |  | Engel nedeni |
| `LINE_LOCATION_ID` | NUMBER |  | Teslimat planı satırı |
| `RELEASE_REASON` | VARCHAR2 |  | Engelin kaldırılma nedeni * |
| `STATUS_FLAG` | VARCHAR2 |  | Durum işareti * |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |
| `LAST_UPDATE_DATE` | DATE |  | Son değişiklik tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `INVOICE_ID` | [`AP_INVOICES_ALL`](#ap_invoices_all) | INVOICE_ID ile eşleşir |
| `HOLD_LOOKUP_CODE` | [`AP_HOLD_CODES`](#ap_hold_codes) | HOLD_LOOKUP_CODE ile eşleşir |
| `LINE_LOCATION_ID` | [`PO_LINE_LOCATIONS_ALL`](10-satinalma.md#po_line_locations_all) | LINE_LOCATION_ID ile eşleşir |

## AP_HOLD_CODES

Fatura engeli kodları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `HOLD_LOOKUP_CODE` | VARCHAR2 |  | Engel kodu |
| `POSTABLE_FLAG` | VARCHAR2 |  | Muhasebeleşebilir mi? |
| `DESCRIPTION` | VARCHAR2 |  | Açıklama * |
| `HOLD_TYPE` | VARCHAR2 |  | Engel türü * |
| `INACTIVE_DATE` | DATE |  | Pasif olma tarihi * |
| `USER_RELEASEABLE_FLAG` | VARCHAR2 |  | Kullanıcı kaldırabilir mi? * |
| `USER_UPDATEABLE_FLAG` | VARCHAR2 |  | Kullanıcı koyabilir mi? * |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |

## AP_BATCHES_ALL

Fatura toplu işleri

> Bütün faaliyet birimlerini birlikte tutar: `ORG_ID` süzgeci yazın.

**Birincil anahtar:** `BATCH_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BATCH_ID` | NUMBER |  | Toplu iş |
| `BATCH_NAME` | VARCHAR2 |  | Toplu iş adı |
| `BATCH_DATE` | DATE |  | Toplu iş tarihi * |
| `CONTROL_INVOICE_COUNT` | NUMBER |  | Beklenen fatura adedi * |
| `CONTROL_INVOICE_TOTAL` | NUMBER |  | Beklenen fatura toplamı * |
| `ORG_ID` | NUMBER |  | Faaliyet birimi (org_id) * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | ORGANIZATION_ID ile eşleşir |

## AP_TERMS_TL

Ödeme koşulları

> Her dil için ayrı satır vardır: `LANGUAGE = USERENV('LANG')` süzgeci yazın.

**Birincil anahtar:** `TERM_ID`, `LANGUAGE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `TERM_ID` | NUMBER |  | Ödeme koşulu kimliği |
| `LANGUAGE` | VARCHAR2 |  | Dil * |
| `NAME` | VARCHAR2 |  | Ad |
| `DESCRIPTION` | VARCHAR2 |  | Açıklama |
| `SOURCE_LANG` | VARCHAR2 |  | Kaynak dil |
| `DUE_CUTOFF_DAY` | NUMBER |  | Ay kesim günü * |
| `ENABLED_FLAG` | VARCHAR2 |  | Etkin işareti * |
| `END_DATE_ACTIVE` | DATE |  | Etkinliğin bitiş tarihi * |
| `START_DATE_ACTIVE` | DATE |  | Etkinliğin başlangıç tarihi * |
| `TYPE` | VARCHAR2 |  | Tür * |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |
| `LAST_UPDATED_BY` | NUMBER |  | Son değiştiren kullanıcı |
| `LAST_UPDATE_DATE` | DATE |  | Son değişiklik tarihi |

## AP_TERMS_LINES

Ödeme koşulunun satırları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `TERM_ID` | NUMBER |  | Ödeme koşulu kimliği |
| `DUE_DAYS` | NUMBER |  | Vade günü |
| `DUE_PERCENT` | NUMBER |  | Vade yüzdesi |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |
| `LAST_UPDATED_BY` | NUMBER |  | Son değiştiren kullanıcı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `TERM_ID` | [`AP_TERMS_TL`](#ap_terms_tl) | TERM_ID ile eşleşir |

## AP_DISTRIBUTION_SETS_ALL

Hazır dağıtım kümeleri

> Bütün faaliyet birimlerini birlikte tutar: `ORG_ID` süzgeci yazın.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DISTRIBUTION_SET_NAME` | VARCHAR2 |  | Dağıtım kümesi adı |
| `DISTRIBUTION_SET_ID` | NUMBER |  | Dağıtım kümesi |
| `ORG_ID` | NUMBER |  | Faaliyet birimi (org_id) |
| `DESCRIPTION` | VARCHAR2 |  | Açıklama |
| `INACTIVE_DATE` | DATE |  | Pasif olma tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | ORGANIZATION_ID ile eşleşir |

## AP_DISTRIBUTION_SET_LINES_ALL

Dağıtım kümesinin satırları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DESCRIPTION` | VARCHAR2 |  | Açıklama |
| `DISTRIBUTION_SET_LINE_NUMBER` | NUMBER |  | Dağıtım kümesi satırı |
| `DIST_CODE_COMBINATION_ID` | NUMBER |  | Dağıtım hesabı (birleşim kimliği) |
| `EXPENDITURE_ORGANIZATION_ID` | NUMBER |  | Harcamayı yapan kuruluş |
| `EXPENDITURE_TYPE` | VARCHAR2 |  | Harcama türü |
| `PERCENT_DISTRIBUTION` | NUMBER |  | Dağıtım yüzdesi |
| `PROJECT_ID` | NUMBER |  | Proje |
| `TASK_ID` | NUMBER |  | Görev |
| `TYPE_1099` | VARCHAR2 |  | Vergi bildirim türü (1099) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `DIST_CODE_COMBINATION_ID` | [`GL_CODE_COMBINATIONS`](01-genel-muhasebe.md#gl_code_combinations) | CODE_COMBINATION_ID ile eşleşir |
| `EXPENDITURE_TYPE` | [`PA_EXPENDITURE_TYPES`](19-proje.md#pa_expenditure_types) | EXPENDITURE_TYPE ile eşleşir |
| `PROJECT_ID` | [`PA_PROJECTS_ALL`](19-proje.md#pa_projects_all) | PROJECT_ID ile eşleşir |
| `TASK_ID` | [`PA_TASKS`](19-proje.md#pa_tasks) | TASK_ID ile eşleşir |

## AP_INVOICES_INTERFACE

Fatura aktarım başlıkları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `INVOICE_ID` | NUMBER |  | Fatura |
| `STATUS` | VARCHAR2 |  | Durum |
| `INVOICE_DATE` | DATE |  | Fatura tarihi |
| `REQUEST_ID` | NUMBER |  | Eşzamanlı istek |
| `VENDOR_ID` | NUMBER |  | Tedarikçi |
| `DESCRIPTION` | VARCHAR2 |  | Açıklama * |
| `INVOICE_AMOUNT` | NUMBER |  | Fatura tutarı * |
| `INVOICE_CURRENCY_CODE` | VARCHAR2 |  | Fatura para birimi * |
| `INVOICE_NUM` | VARCHAR2 |  | Fatura numarası * |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `VENDOR_ID` | [`AP_SUPPLIERS`](04-tedarikci.md#ap_suppliers) | VENDOR_ID ile eşleşir |
| `INVOICE_CURRENCY_CODE` | [`FND_CURRENCIES`](21-kurulus.md#fnd_currencies) | CURRENCY_CODE ile eşleşir |

## AP_INVOICE_LINES_INTERFACE

Fatura aktarım satırları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `INVOICE_ID` | NUMBER |  | Fatura |
| `INVOICE_LINE_ID` | NUMBER |  | Aktarım satırı kaydı (fatura) |
| `AMOUNT` | NUMBER |  | Tutar * |
| `DIST_CODE_CONCATENATED` | VARCHAR2 |  | Yazılı dağıtım hesabı * |
| `LINE_NUMBER` | NUMBER |  | Satır no * |
| `LINE_TYPE_LOOKUP_CODE` | VARCHAR2 |  | Satır türü (ITEM, TAX, FREIGHT) * |
| `ORG_ID` | NUMBER |  | Faaliyet birimi (org_id) * |
| `TAX_CODE` | VARCHAR2 |  | Vergi kodu * |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `INVOICE_ID` | [`AP_INVOICES_INTERFACE`](#ap_invoices_interface) | INVOICE_ID ile eşleşir |
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | ORGANIZATION_ID ile eşleşir |

## AP_INTERFACE_REJECTIONS

Aktarımda reddedilen kayıtlar

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PARENT_ID` | NUMBER |  | Üst kayıt |
| `PARENT_TABLE` | VARCHAR2 |  | Üst tablo |
| `REJECT_LOOKUP_CODE` | VARCHAR2 |  | Ret nedeni |
| `LAST_UPDATED_BY` | NUMBER |  | Son değiştiren kullanıcı |
| `LAST_UPDATE_DATE` | DATE |  | Son değişiklik tarihi |

## AP_PREPAY_HISTORY_ALL

Avans uygulama geçmişi

> Bütün faaliyet birimlerini birlikte tutar: `ORG_ID` süzgeci yazın.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PREPAY_HISTORY_ID` | NUMBER |  | Avans geçmişi kaydı * |
| `PREPAY_INVOICE_ID` | NUMBER |  | Avans faturası * |
| `PREPAY_LINE_NUM` | NUMBER |  | Avans faturası satırı * |
| `INVOICE_ID` | NUMBER |  | Fatura * |
| `INVOICE_LINE_NUMBER` | NUMBER |  | Fatura satır numarası * |
| `ACCOUNTING_EVENT_ID` | NUMBER |  | Muhasebe olayı * |
| `POSTED_FLAG` | VARCHAR2 |  | Kaydedildi mi? * |
| `TRANSACTION_TYPE` | VARCHAR2 |  | Hareket türü * |
| `ACCOUNTING_DATE` | DATE |  | Muhasebe tarihi * |
| `ORG_ID` | NUMBER |  | Faaliyet birimi (org_id) * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `INVOICE_ID` | [`AP_INVOICES_ALL`](#ap_invoices_all) | INVOICE_ID ile eşleşir |
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | ORGANIZATION_ID ile eşleşir |

## AP_PREPAY_APP_DISTS

Avans uygulama dağıtımları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PREPAY_APP_DISTRIBUTION_ID` | NUMBER |  | Avans uygulama dağıtımı |
| `PREPAY_APP_DIST_ID` | NUMBER |  | Avans uygulama kaydı |
| `PREPAY_HISTORY_ID` | NUMBER |  | Avans geçmişi kaydı * |
| `INVOICE_DISTRIBUTION_ID` | NUMBER |  | Fatura dağıtımı * |
| `ACCOUNTING_EVENT_ID` | NUMBER |  | Muhasebe olayı * |
| `AMOUNT` | NUMBER |  | Tutar * |
| `BASE_AMOUNT` | NUMBER |  | Tutar (şirket para birimi) * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `INVOICE_DISTRIBUTION_ID` | [`AP_INVOICE_DISTRIBUTIONS_ALL`](#ap_invoice_distributions_all) | INVOICE_DISTRIBUTION_ID ile eşleşir |

## AP_PAYMENT_HISTORY_ALL

Ödeme durum geçmişi

> Bütün faaliyet birimlerini birlikte tutar: `ORG_ID` süzgeci yazın.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CHECK_ID` | NUMBER |  | Ödeme (çek) |
| `TRANSACTION_TYPE` | VARCHAR2 |  | Hareket türü |
| `ACCOUNTING_DATE` | DATE |  | Muhasebe tarihi |
| `POSTED_FLAG` | VARCHAR2 |  | Kaydedildi mi? |
| `PAYMENT_HISTORY_ID` | NUMBER |  | Ödeme geçmişi kaydı * |
| `ACCOUNTING_EVENT_ID` | NUMBER |  | Muhasebe olayı * |
| `TRX_PMT_AMOUNT` | NUMBER |  | Hareketin ödeme tutarı * |
| `TRX_BASE_AMOUNT` | NUMBER |  | Hareketin tutarı (defter para birimi) * |
| `ORG_ID` | NUMBER |  | Faaliyet birimi (org_id) * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CHECK_ID` | [`AP_CHECKS_ALL`](#ap_checks_all) | CHECK_ID ile eşleşir |
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | ORGANIZATION_ID ile eşleşir |

## AP_INV_APRVL_HIST_ALL

Fatura onay geçmişi

> Bütün faaliyet birimlerini birlikte tutar: `ORG_ID` süzgeci yazın.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `APPROVAL_HISTORY_ID` | NUMBER |  | Onay geçmişi kaydı * |
| `INVOICE_ID` | NUMBER |  | Fatura * |
| `ITERATION` | NUMBER |  | Kaçıncı onay turu * |
| `RESPONSE` | VARCHAR2 |  | Verilen yanıt * |
| `APPROVER_ID` | NUMBER |  | Onaylayan * |
| `APPROVER_NAME` | VARCHAR2 |  | Onaylayanın adı * |
| `AMOUNT_APPROVED` | NUMBER |  | Onaylanan fatura tutarı * |
| `LINE_NUMBER` | NUMBER |  | Satır no * |
| `HISTORY_TYPE` | VARCHAR2 |  | Geçmiş kaydı türü * |
| `APPROVER_COMMENTS` | VARCHAR2 |  | Onaylayanın açıklaması * |
| `ORG_ID` | NUMBER |  | Faaliyet birimi (org_id) * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `INVOICE_ID` | [`AP_INVOICES_ALL`](#ap_invoices_all) | INVOICE_ID ile eşleşir |
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | ORGANIZATION_ID ile eşleşir |

## AP_INV_SELECTION_CRITERIA_ALL

Toplu ödeme seçim ölçütleri

> Bütün faaliyet birimlerini birlikte tutar: `ORG_ID` süzgeci yazın.

> Sorgularda görülen, açıklaması yazılmayan alanlar: `PAY_GROUP_OPTION`, `PAY_THRU_DATE`, `ZERO_AMOUNTS_ALLOWED`, `ZERO_INVOICES_ALLOWED`

**Birincil anahtar:** `CHECKRUN_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CHECKRUN_ID` | NUMBER |  | Ödeme toplu işi |
| `CHECKRUN_NAME` | VARCHAR2 |  | Ödeme toplu işi adı |
| `STATUS` | VARCHAR2 |  | Durum |
| `CHECK_DATE` | DATE |  | Ödeme tarihi |
| `TEMPLATE_ID` | NUMBER |  | Şablon |
| `ORG_ID` | NUMBER |  | Faaliyet birimi (org_id) * |
| `PAYMENT_PROFILE_ID` | NUMBER |  | Ödeme profili * |
| `VENDOR_ID` | NUMBER |  | Tedarikçi * |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | ORGANIZATION_ID ile eşleşir |
| `VENDOR_ID` | [`AP_SUPPLIERS`](04-tedarikci.md#ap_suppliers) | VENDOR_ID ile eşleşir |

## AP_SELECTED_INVOICES_ALL

Toplu ödemeye seçilen faturalar

> Bütün faaliyet birimlerini birlikte tutar: `ORG_ID` süzgeci yazın.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CHECKRUN_ID` | NUMBER |  | Ödeme toplu işi * |
| `CHECKRUN_NAME` | VARCHAR2 |  | Ödeme toplu işi adı * |
| `INVOICE_ID` | NUMBER |  | Fatura * |
| `INVOICE_NUM` | VARCHAR2 |  | Fatura numarası * |
| `PAYMENT_NUM` | NUMBER |  | Taksit numarası * |
| `VENDOR_ID` | NUMBER |  | Tedarikçi * |
| `VENDOR_SITE_ID` | NUMBER |  | Tedarikçi adresi * |
| `PAYMENT_AMOUNT` | NUMBER |  | Ödeme tutarı * |
| `DISCOUNT_AMOUNT` | NUMBER |  | İndirim tutarı * |
| `OK_TO_PAY_FLAG` | VARCHAR2 |  | Ödenebilir mi? * |
| `ORG_ID` | NUMBER |  | Faaliyet birimi (org_id) * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CHECKRUN_ID` | [`AP_INV_SELECTION_CRITERIA_ALL`](#ap_inv_selection_criteria_all) | CHECKRUN_ID ile eşleşir |
| `INVOICE_ID` | [`AP_INVOICES_ALL`](#ap_invoices_all) | INVOICE_ID ile eşleşir |
| `VENDOR_ID` | [`AP_SUPPLIERS`](04-tedarikci.md#ap_suppliers) | VENDOR_ID ile eşleşir |
| `VENDOR_SITE_ID` | [`AP_SUPPLIER_SITES_ALL`](04-tedarikci.md#ap_supplier_sites_all) | VENDOR_SITE_ID ile eşleşir |
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | ORGANIZATION_ID ile eşleşir |

## AP_EXPENSE_REPORT_HEADERS_ALL

Masraf raporu başlıkları

> Bütün faaliyet birimlerini birlikte tutar: `ORG_ID` süzgeci yazın.

> Sorgularda görülen, açıklaması yazılmayan alanlar: `EMPLOYEE_CCID`, `EXPENSE_REPORT_ID`, `FLEX_CONCATENATED`, `OVERRIDE_APPROVER_ID`, `OVERRIDE_APPROVER_NAME`, `REPORT_SUBMITTED_DATE`, `WORKFLOW_APPROVED_FLAG`

**Birincil anahtar:** `REPORT_HEADER_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `REPORT_HEADER_ID` | NUMBER |  | Masraf raporu |
| `INVOICE_NUM` | VARCHAR2 |  | Fatura numarası |
| `DESCRIPTION` | VARCHAR2 |  | Açıklama |
| `EMPLOYEE_ID` | NUMBER |  | Çalışan |
| `ORG_ID` | NUMBER |  | Faaliyet birimi (org_id) |
| `TOTAL` | NUMBER |  | Toplam |
| `AUDIT_CODE` | VARCHAR2 |  | Belge bölümü (vergi, malzeme) |
| `DEFAULT_CURRENCY_CODE` | VARCHAR2 |  | Varsayılan para birimi |
| `EXPENSE_CURRENT_APPROVER_ID` | NUMBER |  | Masrafı bekleten onaycı |
| `EXPENSE_STATUS_CODE` | VARCHAR2 |  | Masraf raporu durumu |
| `SOURCE` | VARCHAR2 |  | Kaynak |
| `VOUCHNO` | VARCHAR2 |  | Tedarikçi fatura fişi numarası |
| `WEEK_END_DATE` | DATE |  | Hafta sonu tarihi |
| `SET_OF_BOOKS_ID` | NUMBER |  | Defter kimliği (11i, SOB) |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |
| `LAST_UPDATE_DATE` | DATE |  | Son değişiklik tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `EMPLOYEE_ID` | [`PER_ALL_PEOPLE_F`](20-insan-kaynaklari.md#per_all_people_f) | PERSON_ID ile eşleşir |
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | ORGANIZATION_ID ile eşleşir |
| `SET_OF_BOOKS_ID` | [`GL_LEDGERS`](01-genel-muhasebe.md#gl_ledgers) | LEDGER_ID ile eşleşir |

## AP_EXPENSE_REPORT_LINES_ALL

Masraf raporu satırları

> Sorgularda görülen, açıklaması yazılmayan alanlar: `AVG_MILEAGE_RATE`, `DAILY_AMOUNT`, `DAILY_DISTANCE`, `DESTINATION_FROM`, `DESTINATION_TO`, `DISTANCE_UNIT_CODE`, `END_EXPENSE_DATE`, `MERCHANT_NAME`, `RECEIPT_CURRENCY_AMOUNT`, `RECEIPT_CURRENCY_CODE`, `SUBMITTED_AMOUNT`, `TRIP_DISTANCE`, `WEB_PARAMETER_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AMOUNT` | NUMBER |  | Tutar |
| `DISTRIBUTION_LINE_NUMBER` | NUMBER |  | Dağıtım satır numarası |
| `ITEM_DESCRIPTION` | VARCHAR2 |  | Stok açıklaması |
| `JUSTIFICATION` | VARCHAR2 |  | Gerekçe |
| `REPORT_LINE_ID` | NUMBER |  | Masraf raporu satırı |
| `START_EXPENSE_DATE` | DATE |  | Masraf başlangıç tarihi |
| `ATTRIBUTE_CATEGORY` | VARCHAR2 |  | Açıklayıcı alan bağlamı |
| `CODE_COMBINATION_ID` | NUMBER |  | Hesap birleşimi kimliği |
| `REPORT_HEADER_ID` | NUMBER |  | Masraf raporu |
| `CURRENCY_CODE` | VARCHAR2 |  | Para birimi * |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CODE_COMBINATION_ID` | [`GL_CODE_COMBINATIONS`](01-genel-muhasebe.md#gl_code_combinations) | CODE_COMBINATION_ID ile eşleşir |
| `REPORT_HEADER_ID` | [`AP_EXPENSE_REPORT_HEADERS_ALL`](#ap_expense_report_headers_all) | REPORT_HEADER_ID ile eşleşir |
| `CURRENCY_CODE` | [`FND_CURRENCIES`](21-kurulus.md#fnd_currencies) | CURRENCY_CODE ile eşleşir |

## AP_SYSTEM_PARAMETERS_ALL

Borçlar sistem ayarları

> Bütün faaliyet birimlerini birlikte tutar: `ORG_ID` süzgeci yazın.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SET_OF_BOOKS_ID` | NUMBER |  | Defter kimliği (11i, SOB) |
| `ORG_ID` | NUMBER |  | Faaliyet birimi (org_id) |
| `BASE_CURRENCY_CODE` | VARCHAR2 |  | Defter para birimi * |
| `WHEN_TO_ACCOUNT_PMT` | VARCHAR2 |  | Ödemenin muhasebeleşme anı * |
| `DEFAULT_EXCHANGE_RATE_TYPE` | VARCHAR2 |  | Varsayılan kur türü * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `SET_OF_BOOKS_ID` | [`GL_LEDGERS`](01-genel-muhasebe.md#gl_ledgers) | LEDGER_ID ile eşleşir |
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | ORGANIZATION_ID ile eşleşir |
| `BASE_CURRENCY_CODE` | [`FND_CURRENCIES`](21-kurulus.md#fnd_currencies) | CURRENCY_CODE ile eşleşir |

## FINANCIALS_SYSTEM_PARAMS_ALL

Finans sistem ayarları

> Bütün faaliyet birimlerini birlikte tutar: `ORG_ID` süzgeci yazın.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ORG_ID` | NUMBER |  | Faaliyet birimi (org_id) |
| `INVENTORY_ORGANIZATION_ID` | NUMBER |  | Depo organizasyonu |
| `SET_OF_BOOKS_ID` | NUMBER |  | Defter kimliği (11i, SOB) |
| `USE_POSITIONS_FLAG` | VARCHAR2 |  | Onayda pozisyon hiyerarşisi mi kullanılır? |
| `BUSINESS_GROUP_ID` | NUMBER |  | İş grubu * |
| `VAT_REGISTRATION_NUM` | VARCHAR2 |  | Vergi kimlik numarası * |
| `VAT_COUNTRY_CODE` | VARCHAR2 |  | KDV ülkesi * |
| `PURCH_ENCUMBRANCE_FLAG` | VARCHAR2 |  | Siparişte taahhüt kaydı yapılsın mı? * |
| `REQ_ENCUMBRANCE_FLAG` | VARCHAR2 |  | Talepte taahhüt kaydı yapılsın mı? * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | ORGANIZATION_ID ile eşleşir |
| `INVENTORY_ORGANIZATION_ID` | [`MTL_PARAMETERS`](13-stok-tanim.md#mtl_parameters) | ORGANIZATION_ID ile eşleşir |
| `SET_OF_BOOKS_ID` | [`GL_LEDGERS`](01-genel-muhasebe.md#gl_ledgers) | LEDGER_ID ile eşleşir |

## AP_TAX_CODES_ALL

11i vergi kodları

> Bütün faaliyet birimlerini birlikte tutar: `ORG_ID` süzgeci yazın.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `NAME` | VARCHAR2 |  | Vergi kodu adı |
| `TAX_ID` | NUMBER |  | Vergi kimliği |
| `AWT_VENDOR_ID` | NUMBER |  | Stopajın ödendiği tedarikçi (vergi dairesi) |
| `AWT_VENDOR_SITE_ID` | NUMBER |  | Vergi dairesi tedarikçi adresi |
| `TAX_TYPE` | VARCHAR2 |  | Vergi çeşidi * |
| `TAX_RATE` | NUMBER |  | Vergi oranı * |
| `TAX_CODE_COMBINATION_ID` | NUMBER |  | Vergi muhasebe hesabı * |
| `DESCRIPTION` | VARCHAR2 |  | Açıklama * |
| `INACTIVE_DATE` | DATE |  | Pasif olma tarihi * |
| `ORG_ID` | NUMBER |  | Faaliyet birimi (org_id) * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | ORGANIZATION_ID ile eşleşir |

## AP_AWT_GROUPS

Stopaj grupları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `NAME` | VARCHAR2 |  | Ad |
| `GROUP_ID` | NUMBER |  | Grup |
| `DESCRIPTION` | VARCHAR2 |  | Açıklama * |
| `INACTIVE_DATE` | DATE |  | Pasif olma tarihi * |

## AP_AWT_TAX_RATES_ALL

Stopaj oranları

> Bütün faaliyet birimlerini birlikte tutar: `ORG_ID` süzgeci yazın.

> Sorgularda görülen, açıklaması yazılmayan alanlar: `CERTIFICATE_NUMBER`, `CERTIFICATE_TYPE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `TAX_RATE` | NUMBER |  | Vergi oranı |
| `TAX_NAME` | VARCHAR2 |  | Vergi adı |
| `TAX_RATE_ID` | NUMBER |  | Vergi oranı kimliği |
| `ORG_ID` | NUMBER |  | Faaliyet birimi (org_id) |
| `COMMENTS` | VARCHAR2 |  | Açıklamalar * |
| `END_DATE` | DATE |  | Bitiş tarihi * |
| `RATE_TYPE` | VARCHAR2 |  | Oran türü * |
| `START_DATE` | DATE |  | Başlangıç tarihi * |
| `VENDOR_ID` | NUMBER |  | Tedarikçi * |
| `VENDOR_SITE_ID` | NUMBER |  | Tedarikçi adresi * |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |
| `LAST_UPDATED_BY` | NUMBER |  | Son değiştiren kullanıcı |
| `LAST_UPDATE_DATE` | DATE |  | Son değişiklik tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `TAX_RATE_ID` | [`ZX_RATES_B`](08-vergi.md#zx_rates_b) | TAX_RATE_ID ile eşleşir |
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | ORGANIZATION_ID ile eşleşir |
| `VENDOR_ID` | [`AP_SUPPLIERS`](04-tedarikci.md#ap_suppliers) | VENDOR_ID ile eşleşir |
| `VENDOR_SITE_ID` | [`AP_SUPPLIER_SITES_ALL`](04-tedarikci.md#ap_supplier_sites_all) | VENDOR_SITE_ID ile eşleşir |

## AP_LOOKUP_CODES

Borçlar kod listeleri

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DISPLAYED_FIELD` | VARCHAR2 |  | Görünen değer |
| `LOOKUP_CODE` | VARCHAR2 |  | Kod |
| `LOOKUP_TYPE` | VARCHAR2 |  | Kod listesi türü |
| `DESCRIPTION` | VARCHAR2 |  | Açıklama * |
| `ENABLED_FLAG` | VARCHAR2 |  | Etkin işareti * |
| `INACTIVE_DATE` | DATE |  | Pasif olma tarihi * |
