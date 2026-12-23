# Satınalma (PO) Modülü

[← Ana sayfa](../README.md) · 30 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`PO_REQUISITION_HEADERS_ALL`](#po_requisition_headers_all) | Satınalma talebi başlıkları | 20 |
| [`PO_REQUISITION_LINES_ALL`](#po_requisition_lines_all) | Satınalma talebi satırları | 52 |
| [`PO_REQ_DISTRIBUTIONS_ALL`](#po_req_distributions_all) | Satınalma talebi dağıtımları | 19 |
| [`PO_HEADERS_ALL`](#po_headers_all) | Satınalma siparişi ve sözleşme başlıkları | 39 |
| [`PO_LINES_ALL`](#po_lines_all) | Satınalma siparişi satırları | 30 |
| [`PO_LINE_LOCATIONS_ALL`](#po_line_locations_all) | Sipariş satırının teslimat planı | 30 |
| [`PO_DISTRIBUTIONS_ALL`](#po_distributions_all) | Sipariş muhasebe dağıtımları | 39 |
| [`PO_RELEASES_ALL`](#po_releases_all) | Çerçeve siparişten çekilen siparişler | 10 |
| [`PO_HEADERS_ARCHIVE_ALL`](#po_headers_archive_all) | Siparişin onaylı eski sürümleri | 12 |
| [`PO_ACTION_HISTORY`](#po_action_history) | Belge onay geçmişi | 10 |
| [`PO_AGENTS`](#po_agents) | Satınalma sorumluları | 7 |
| [`PO_LINE_TYPES_TL`](#po_line_types_tl) | Satır türleri | 4 |
| [`PO_DOCUMENT_TYPES_ALL_TL`](#po_document_types_all_tl) | Satınalma belge türleri | 5 |
| [`PO_APPROVED_SUPPLIER_LIST`](#po_approved_supplier_list) | Onaylı tedarikçi listesi | 12 |
| [`PO_ASL_ATTRIBUTES`](#po_asl_attributes) | Onaylı tedarikçi ayarları | 16 |
| [`PO_CONTROL_GROUPS_ALL`](#po_control_groups_all) | Onay yetki grupları | 6 |
| [`PO_CONTROL_RULES`](#po_control_rules) | Onay yetki kuralları | 6 |
| [`PO_POSITION_CONTROLS_ALL`](#po_position_controls_all) | Pozisyonların onay yetkileri | 9 |
| [`PO_HEADERS_INTERFACE`](#po_headers_interface) | Sipariş aktarım başlıkları | 15 |
| [`PO_LINES_INTERFACE`](#po_lines_interface) | Sipariş aktarım satırları | 15 |
| [`PO_REQUISITIONS_INTERFACE_ALL`](#po_requisitions_interface_all) | Talep aktarım satırları | 28 |
| [`PO_INTERFACE_ERRORS`](#po_interface_errors) | Satınalma aktarım hataları | 9 |
| [`PO_SYSTEM_PARAMETERS_ALL`](#po_system_parameters_all) | Satınalma ayarları | 7 |
| [`PO_LOOKUP_CODES`](#po_lookup_codes) | Satınalma kod listeleri | 6 |
| [`RCV_SHIPMENT_HEADERS`](#rcv_shipment_headers) | Mal kabul başlıkları | 10 |
| [`RCV_SHIPMENT_LINES`](#rcv_shipment_lines) | Mal kabul satırları | 20 |
| [`RCV_TRANSACTIONS`](#rcv_transactions) | Mal kabul hareketleri (kabul, iade, stoka giriş) | 35 |
| [`RCV_TRANSACTIONS_INTERFACE`](#rcv_transactions_interface) | Mal kabul aktarım satırları | 9 |
| [`RCV_RECEIVING_SUB_LEDGER`](#rcv_receiving_sub_ledger) | Mal kabul muhasebe kayıtları | 10 |
| [`MTL_SUPPLY`](#mtl_supply) | Beklenen girişler (talep, sipariş, yoldaki mal) | 16 |

## PO_REQUISITION_HEADERS_ALL

Satınalma talebi başlıkları

> Bütün faaliyet birimlerini birlikte tutar: `ORG_ID` süzgeci yazın.

> Sorgularda görülen, açıklaması yazılmayan alanlar: `CHANGE_PENDING_FLAG`, `CONTRACTOR_REQUISITION_FLAG`, `EMERGENCY_PO_NUM`

**Birincil anahtar:** `REQUISITION_HEADER_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `REQUISITION_HEADER_ID` | NUMBER |  | Satınalma talebi |
| `AUTHORIZATION_STATUS` | VARCHAR2 |  | Talebin onay durumu (INCOMPLETE, IN PROCESS, APPROVED, REJECTED, CANCELLED) |
| `ORG_ID` | NUMBER |  | Faaliyet birimi (org_id) |
| `PREPARER_ID` | NUMBER |  | Hazırlayan |
| `DESCRIPTION` | VARCHAR2 |  | Açıklama |
| `TYPE_LOOKUP_CODE` | VARCHAR2 |  | Talep türü (PURCHASE satınalma, INTERNAL iç talep) |
| `APPROVED_DATE` | DATE |  | Onay tarihi |
| `ATTRIBUTE_CATEGORY` | VARCHAR2 |  | Açıklayıcı alan bağlamı |
| `CLOSED_CODE` | VARCHAR2 |  | Kapanma durumu |
| `INTERFACE_SOURCE_CODE` | VARCHAR2 |  | Aktarım kaynağı |
| `NOTE_TO_AUTHORIZER` | VARCHAR2 |  | Onaylayana not |
| `WF_ITEM_KEY` | VARCHAR2 |  | İş akışı kaydının anahtarı |
| `WF_ITEM_TYPE` | VARCHAR2 |  | İş akışı kaydının türü |
| `CANCEL_FLAG` | VARCHAR2 |  | İptal mi? |
| `REQUEST_ID` | NUMBER |  | Eşzamanlı istek * |
| `SEGMENT1` | VARCHAR2 |  | Talep numarası |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |
| `LAST_UPDATED_BY` | NUMBER |  | Son değiştiren kullanıcı |
| `LAST_UPDATE_DATE` | DATE |  | Son değişiklik tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | ORGANIZATION_ID ile eşleşir |
| `PREPARER_ID` | [`PER_ALL_PEOPLE_F`](20-insan-kaynaklari.md#per_all_people_f) | PERSON_ID ile eşleşir |

## PO_REQUISITION_LINES_ALL

Satınalma talebi satırları

> Bütün faaliyet birimlerini birlikte tutar: `ORG_ID` süzgeci yazın.

> Sorgularda görülen, açıklaması yazılmayan alanlar: `BLANKET_PO_HEADER_ID`, `BLANKET_PO_LINE_NUM`, `CURRENCY_UNIT_PRICE`, `MODIFIED_BY_AGENT_FLAG`, `NONCAT_TEMPLATE_ID`, `PURCHASE_BASIS`

**Birincil anahtar:** `REQUISITION_LINE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `REQUISITION_LINE_ID` | NUMBER |  | Talep satırı |
| `REQUISITION_HEADER_ID` | NUMBER |  | Satınalma talebi |
| `LINE_NUM` | NUMBER |  | Satır numarası |
| `UNIT_PRICE` | NUMBER |  | Birim fiyat |
| `QUANTITY` | NUMBER |  | Miktar |
| `ITEM_DESCRIPTION` | VARCHAR2 |  | Stok açıklaması |
| `DELIVER_TO_LOCATION_ID` | NUMBER |  | Teslim yeri |
| `DESTINATION_ORGANIZATION_ID` | NUMBER |  | Hedef organizasyon |
| `ITEM_ID` | NUMBER |  | Stok (kimlik) |
| `LINE_LOCATION_ID` | NUMBER |  | Teslimat planı satırı |
| `NEED_BY_DATE` | DATE |  | İhtiyaç tarihi |
| `UNIT_MEAS_LOOKUP_CODE` | VARCHAR2 |  | Ölçü birimi (sipariş) |
| `CATEGORY_ID` | NUMBER |  | Kategori |
| `SOURCE_TYPE_CODE` | VARCHAR2 |  | Kaynak (VENDOR tedarikçi, INVENTORY kendi deposu) |
| `ORG_ID` | NUMBER |  | Faaliyet birimi (org_id) |
| `SUGGESTED_VENDOR_NAME` | VARCHAR2 |  | Önerilen tedarikçi adı |
| `TO_PERSON_ID` | NUMBER |  | Hedef kişi |
| `DESTINATION_TYPE_CODE` | VARCHAR2 |  | Hedef türü (stok, gider, üretim) |
| `SUGGESTED_VENDOR_LOCATION` | VARCHAR2 |  | Önerilen tedarikçi yeri |
| `SUGGESTED_VENDOR_PRODUCT_CODE` | VARCHAR2 |  | Tedarikçinin ürün kodu (öneri) |
| `VENDOR_ID` | NUMBER |  | Tedarikçi |
| `CATALOG_TYPE` | VARCHAR2 |  | Katalog türü |
| `CURRENCY_CODE` | VARCHAR2 |  | Para birimi |
| `SOURCE_ORGANIZATION_ID` | NUMBER |  | Kaynak organizasyon |
| `SUGGESTED_BUYER_ID` | NUMBER |  | Önerilen satınalma sorumlusu |
| `CATALOG_SOURCE` | VARCHAR2 |  | Katalog kaynağı |
| `NOTE_TO_AGENT` | VARCHAR2 |  | Satınalma sorumlusuna not |
| `QUANTITY_DELIVERED` | NUMBER |  | Teslim edilen miktar |
| `VENDOR_SITE_ID` | NUMBER |  | Tedarikçi adresi |
| `AMOUNT` | NUMBER |  | Tutar |
| `CANCEL_FLAG` | VARCHAR2 |  | İptal mi? |
| `ITEM_REVISION` | VARCHAR2 |  | Stok revizyonu |
| `LINE_TYPE_ID` | NUMBER |  | Satır türü kimliği |
| `RATE` | NUMBER |  | Oran veya kur |
| `ATTRIBUTE_CATEGORY` | VARCHAR2 |  | Açıklayıcı alan bağlamı |
| `ORDER_TYPE_LOOKUP_CODE` | VARCHAR2 |  | Belge türü (sipariş veya talep) |
| `QUANTITY_CANCELLED` | NUMBER |  | İptal edilen adet |
| `RATE_DATE` | DATE |  | Oran tarihi |
| `RATE_TYPE` | VARCHAR2 |  | Oran türü |
| `SOURCE_SUBINVENTORY` | VARCHAR2 |  | Kaynak alt depo |
| `SUGGESTED_VENDOR_CONTACT` | VARCHAR2 |  | Önerilen tedarikçi ilgilisi |
| `CANCEL_DATE` | DATE |  | İptal günü |
| `CANCEL_REASON` | VARCHAR2 |  | İptal nedeni |
| `CLOSED_CODE` | VARCHAR2 |  | Kapanma durumu |
| `DESTINATION_SUBINVENTORY` | VARCHAR2 |  | Hedef alt depo |
| `NOTE_TO_VENDOR` | VARCHAR2 |  | Tedarikçiye not |
| `REFERENCE_NUM` | VARCHAR2 |  | Referans numarası |
| `CLOSED_DATE` | DATE |  | Kapanma tarihi * |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |
| `LAST_UPDATED_BY` | NUMBER |  | Son değiştiren kullanıcı |
| `LAST_UPDATE_DATE` | DATE |  | Son değişiklik tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `REQUISITION_HEADER_ID` | [`PO_REQUISITION_HEADERS_ALL`](#po_requisition_headers_all) | REQUISITION_HEADER_ID ile eşleşir |
| `DELIVER_TO_LOCATION_ID` | [`HR_LOCATIONS_ALL`](21-kurulus.md#hr_locations_all) | LOCATION_ID ile eşleşir |
| `DESTINATION_ORGANIZATION_ID` | [`MTL_PARAMETERS`](13-stok-tanim.md#mtl_parameters) | ORGANIZATION_ID ile eşleşir |
| `ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | INVENTORY_ITEM_ID ile eşleşir |
| `LINE_LOCATION_ID` | [`PO_LINE_LOCATIONS_ALL`](#po_line_locations_all) | LINE_LOCATION_ID ile eşleşir |
| `CATEGORY_ID` | [`MTL_CATEGORIES_B`](13-stok-tanim.md#mtl_categories_b) | CATEGORY_ID ile eşleşir |
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | ORGANIZATION_ID ile eşleşir |
| `VENDOR_ID` | [`AP_SUPPLIERS`](04-tedarikci.md#ap_suppliers) | VENDOR_ID ile eşleşir |
| `CURRENCY_CODE` | [`FND_CURRENCIES`](21-kurulus.md#fnd_currencies) | CURRENCY_CODE ile eşleşir |
| `SOURCE_ORGANIZATION_ID` | [`MTL_PARAMETERS`](13-stok-tanim.md#mtl_parameters) | ORGANIZATION_ID ile eşleşir |
| `VENDOR_SITE_ID` | [`AP_SUPPLIER_SITES_ALL`](04-tedarikci.md#ap_supplier_sites_all) | VENDOR_SITE_ID ile eşleşir |
| `LINE_TYPE_ID` | [`PO_LINE_TYPES_TL`](#po_line_types_tl) | LINE_TYPE_ID ile eşleşir |

## PO_REQ_DISTRIBUTIONS_ALL

Satınalma talebi dağıtımları

> Bütün faaliyet birimlerini birlikte tutar: `ORG_ID` süzgeci yazın.

> Sorgularda görülen, açıklaması yazılmayan alanlar: `PROJECT_ACCOUNTING_CONTEXT`

**Birincil anahtar:** `DISTRIBUTION_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DISTRIBUTION_ID` | NUMBER |  | Dağıtım kimliği |
| `REQUISITION_LINE_ID` | NUMBER |  | Talep satırı |
| `PROJECT_ID` | NUMBER |  | Proje |
| `CODE_COMBINATION_ID` | NUMBER |  | Hesap birleşimi kimliği |
| `DISTRIBUTION_NUM` | NUMBER |  | Dağıtım numarası |
| `TASK_ID` | NUMBER |  | Görev |
| `REQ_LINE_QUANTITY` | NUMBER |  | Talep dağıtım miktarı |
| `EXPENDITURE_ORGANIZATION_ID` | NUMBER |  | Harcamayı yapan kuruluş |
| `EXPENDITURE_TYPE` | VARCHAR2 |  | Harcama türü |
| `GL_ENCUMBERED_DATE` | DATE |  | Taahhüt muhasebe tarihi |
| `ORG_ID` | NUMBER |  | Faaliyet birimi (org_id) |
| `ATTRIBUTE_CATEGORY` | VARCHAR2 |  | Açıklayıcı alan bağlamı |
| `ENCUMBERED_FLAG` | VARCHAR2 |  | Taahhüt edildi mi? |
| `EXPENDITURE_ITEM_DATE` | DATE |  | Harcama tarihi |
| `NONRECOVERABLE_TAX` | NUMBER |  | İndirilemeyen vergi |
| `PREVENT_ENCUMBRANCE_FLAG` | VARCHAR2 |  | Taahhüt kaydı engellensin mi? |
| `RECOVERABLE_TAX` | NUMBER |  | İndirilebilir vergi * |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |
| `LAST_UPDATE_DATE` | DATE |  | Son değişiklik tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `REQUISITION_LINE_ID` | [`PO_REQUISITION_LINES_ALL`](#po_requisition_lines_all) | REQUISITION_LINE_ID ile eşleşir |
| `PROJECT_ID` | [`PA_PROJECTS_ALL`](19-proje.md#pa_projects_all) | PROJECT_ID ile eşleşir |
| `CODE_COMBINATION_ID` | [`GL_CODE_COMBINATIONS`](01-genel-muhasebe.md#gl_code_combinations) | CODE_COMBINATION_ID ile eşleşir |
| `TASK_ID` | [`PA_TASKS`](19-proje.md#pa_tasks) | TASK_ID ile eşleşir |
| `EXPENDITURE_TYPE` | [`PA_EXPENDITURE_TYPES`](19-proje.md#pa_expenditure_types) | EXPENDITURE_TYPE ile eşleşir |
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | ORGANIZATION_ID ile eşleşir |

## PO_HEADERS_ALL

Satınalma siparişi ve sözleşme başlıkları

> Bütün faaliyet birimlerini birlikte tutar: `ORG_ID` süzgeci yazın.

> Sorgularda görülen, açıklaması yazılmayan alanlar: `CAT_ADMIN_AUTH_ENABLED_FLAG`, `GLOBAL_AGREEMENT_FLAG`, `PO_HEADERS_ALL`, `RCV_SHIPMENT_HEADERS`, `RCV_TRANSACTIONS`, `XML_FLAG`, `XML_SEND_DATE`

**Birincil anahtar:** `PO_HEADER_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PO_HEADER_ID` | NUMBER |  | Satınalma siparişi (kimlik) |
| `VENDOR_ID` | NUMBER |  | Tedarikçi |
| `CURRENCY_CODE` | VARCHAR2 |  | Para birimi |
| `ORG_ID` | NUMBER |  | Faaliyet birimi (org_id) |
| `AGENT_ID` | NUMBER |  | Satınalma sorumlusu |
| `TYPE_LOOKUP_CODE` | VARCHAR2 |  | Belge türü (STANDARD sipariş, BLANKET çerçeve, CONTRACT sözleşme, PLANNED planlı, QUOTATION, RFQ) |
| `AUTHORIZATION_STATUS` | VARCHAR2 |  | Onay durumu (INCOMPLETE, IN PROCESS, APPROVED, REQUIRES REAPPROVAL, REJECTED) |
| `VENDOR_SITE_ID` | NUMBER |  | Tedarikçi adresi |
| `CLOSED_CODE` | VARCHAR2 |  | Kapanma durumu |
| `COMMENTS` | VARCHAR2 |  | Açıklamalar |
| `RATE` | NUMBER |  | Oran veya kur |
| `APPROVED_DATE` | DATE |  | Onay tarihi |
| `CANCEL_FLAG` | VARCHAR2 |  | İptal mi? |
| `APPROVED_FLAG` | VARCHAR2 |  | Onaylandı mı? |
| `RATE_DATE` | DATE |  | Oran tarihi |
| `REVISION_NUM` | NUMBER |  | Revizyon numarası |
| `SHIP_TO_LOCATION_ID` | NUMBER |  | Teslim edilecek yer |
| `BILL_TO_LOCATION_ID` | NUMBER |  | Fatura yeri |
| `DOCUMENT_CREATION_METHOD` | VARCHAR2 |  | Belgenin oluşturulma yöntemi |
| `TERMS_ID` | NUMBER |  | Ödeme koşulu (borçlar) |
| `BLANKET_TOTAL_AMOUNT` | NUMBER |  | Çerçeve sipariş toplamı |
| `CLM_DOCUMENT_NUMBER` | VARCHAR2 |  | Belge numarası (CLM) |
| `END_DATE` | DATE |  | Bitiş tarihi |
| `START_DATE` | DATE |  | Başlangıç tarihi |
| `WF_ITEM_KEY` | VARCHAR2 |  | İş akışı kaydının anahtarı |
| `ATTRIBUTE_CATEGORY` | VARCHAR2 |  | Açıklayıcı alan bağlamı |
| `CLOSED_DATE` | DATE |  | Kapanma tarihi |
| `NOTE_TO_RECEIVER` | VARCHAR2 |  | Teslim alana not |
| `VENDOR_CONTACT_ID` | NUMBER |  | Tedarikçi ilgili kişisi |
| `AMOUNT_LIMIT` | NUMBER |  | Tutar sınırı |
| `NOTE_TO_VENDOR` | VARCHAR2 |  | Tedarikçiye not |
| `PAY_ON_CODE` | VARCHAR2 |  | Otomatik fatura koşulu |
| `RATE_TYPE` | VARCHAR2 |  | Oran türü |
| `WF_ITEM_TYPE` | VARCHAR2 |  | İş akışı kaydının türü * |
| `SEGMENT1` | VARCHAR2 |  | Sipariş veya sözleşme numarası |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |
| `LAST_UPDATED_BY` | NUMBER |  | Son değiştiren kullanıcı |
| `LAST_UPDATE_DATE` | DATE |  | Son değişiklik tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `VENDOR_ID` | [`AP_SUPPLIERS`](04-tedarikci.md#ap_suppliers) | VENDOR_ID ile eşleşir |
| `CURRENCY_CODE` | [`FND_CURRENCIES`](21-kurulus.md#fnd_currencies) | CURRENCY_CODE ile eşleşir |
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | ORGANIZATION_ID ile eşleşir |
| `AGENT_ID` | [`PO_AGENTS`](#po_agents) | AGENT_ID ile eşleşir |
| `VENDOR_SITE_ID` | [`AP_SUPPLIER_SITES_ALL`](04-tedarikci.md#ap_supplier_sites_all) | VENDOR_SITE_ID ile eşleşir |
| `SHIP_TO_LOCATION_ID` | [`HR_LOCATIONS_ALL`](21-kurulus.md#hr_locations_all) | LOCATION_ID ile eşleşir |
| `TERMS_ID` | [`AP_TERMS_TL`](03-borclar.md#ap_terms_tl) | TERM_ID ile eşleşir |
| `VENDOR_CONTACT_ID` | [`AP_SUPPLIER_CONTACTS`](04-tedarikci.md#ap_supplier_contacts) | VENDOR_CONTACT_ID ile eşleşir |

## PO_LINES_ALL

Satınalma siparişi satırları

> Bütün faaliyet birimlerini birlikte tutar: `ORG_ID` süzgeci yazın.

> Sorgularda görülen, açıklaması yazılmayan alanlar: `CLOSED_BY`, `CLOSED_FLAG`, `CLOSED_REASON`, `MATCHING_BASIS`, `PRICE_BREAK_LOOKUP_CODE`

**Birincil anahtar:** `PO_LINE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PO_LINE_ID` | NUMBER |  | Sipariş satırı |
| `LINE_NUM` | NUMBER |  | Satır numarası |
| `PO_HEADER_ID` | NUMBER |  | Satınalma siparişi (kimlik) |
| `ITEM_ID` | NUMBER |  | Stok (kimlik) |
| `UNIT_PRICE` | NUMBER |  | Birim fiyat |
| `ITEM_DESCRIPTION` | VARCHAR2 |  | Stok açıklaması |
| `UNIT_MEAS_LOOKUP_CODE` | VARCHAR2 |  | Ölçü birimi (sipariş) |
| `QUANTITY` | NUMBER |  | Miktar |
| `CATEGORY_ID` | NUMBER |  | Kategori |
| `CLOSED_CODE` | VARCHAR2 |  | Kapanma durumu |
| `ORG_ID` | NUMBER |  | Faaliyet birimi (org_id) |
| `CANCEL_FLAG` | VARCHAR2 |  | İptal mi? |
| `LINE_TYPE_ID` | NUMBER |  | Satır türü kimliği |
| `VENDOR_PRODUCT_NUM` | VARCHAR2 |  | Tedarikçinin ürün kodu |
| `LIST_PRICE_PER_UNIT` | NUMBER |  | Liste fiyatı |
| `CONTRACT_ID` | NUMBER |  | Sözleşme |
| `LINE_NUM_DISPLAY` | VARCHAR2 |  | Görünen satır no |
| `ITEM_REVISION` | VARCHAR2 |  | Stok revizyonu |
| `ATTRIBUTE_CATEGORY` | VARCHAR2 |  | Açıklayıcı alan bağlamı |
| `CANCEL_REASON` | VARCHAR2 |  | İptal nedeni |
| `CLOSED_DATE` | DATE |  | Kapanma tarihi |
| `NOTE_TO_VENDOR` | VARCHAR2 |  | Tedarikçiye not |
| `ORDER_TYPE_LOOKUP_CODE` | VARCHAR2 |  | Belge türü (sipariş veya talep) |
| `CANCELLED_BY` | NUMBER |  | İptal eden * |
| `CANCEL_DATE` | DATE |  | İptal günü * |
| `EXPIRATION_DATE` | DATE |  | Son geçerlilik tarihi * |
| `START_DATE` | DATE |  | Başlangıç tarihi * |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |
| `LAST_UPDATED_BY` | NUMBER |  | Son değiştiren kullanıcı |
| `LAST_UPDATE_DATE` | DATE |  | Son değişiklik tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PO_HEADER_ID` | [`PO_HEADERS_ALL`](#po_headers_all) | PO_HEADER_ID ile eşleşir |
| `ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | INVENTORY_ITEM_ID ile eşleşir |
| `CATEGORY_ID` | [`MTL_CATEGORIES_B`](13-stok-tanim.md#mtl_categories_b) | CATEGORY_ID ile eşleşir |
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | ORGANIZATION_ID ile eşleşir |
| `LINE_TYPE_ID` | [`PO_LINE_TYPES_TL`](#po_line_types_tl) | LINE_TYPE_ID ile eşleşir |

## PO_LINE_LOCATIONS_ALL

Sipariş satırının teslimat planı

> Bütün faaliyet birimlerini birlikte tutar: `ORG_ID` süzgeci yazın.

> Sorgularda görülen, açıklaması yazılmayan alanlar: `AMOUNT_CANCELLED`, `AMOUNT_RECEIVED`, `LCM_FLAG`, `PRICE_DISCOUNT`, `QUANTITY_ACCEPTED`

**Birincil anahtar:** `LINE_LOCATION_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LINE_LOCATION_ID` | NUMBER |  | Teslimat planı satırı |
| `PO_LINE_ID` | NUMBER |  | Sipariş satırı |
| `PO_HEADER_ID` | NUMBER |  | Satınalma siparişi (kimlik) |
| `QUANTITY` | NUMBER |  | Miktar |
| `SHIPMENT_NUM` | NUMBER |  | Teslimat planı numarası |
| `PO_RELEASE_ID` | NUMBER |  | Çerçeve sipariş çekişi |
| `PRICE_OVERRIDE` | NUMBER |  | Teslimat planındaki fiyat |
| `SHIP_TO_ORGANIZATION_ID` | NUMBER |  | Teslim edilecek organizasyon |
| `NEED_BY_DATE` | DATE |  | İhtiyaç tarihi |
| `QUANTITY_RECEIVED` | NUMBER |  | Teslim alınan miktar |
| `PROMISED_DATE` | DATE |  | Söz verilen teslim tarihi |
| `CLOSED_CODE` | VARCHAR2 |  | Kapanma durumu |
| `QUANTITY_CANCELLED` | NUMBER |  | İptal edilen adet |
| `SHIPMENT_TYPE` | VARCHAR2 |  | Teslimat planı türü |
| `SHIP_TO_LOCATION_ID` | NUMBER |  | Teslim edilecek yer |
| `CANCEL_FLAG` | VARCHAR2 |  | İptal mi? |
| `QUANTITY_BILLED` | NUMBER |  | Faturalanan miktar |
| `UNIT_MEAS_LOOKUP_CODE` | VARCHAR2 |  | Ölçü birimi (sipariş) |
| `COUNTRY_OF_ORIGIN_CODE` | VARCHAR2 |  | Menşe ülkesi |
| `AMOUNT` | NUMBER |  | Tutar |
| `MATCH_OPTION` | VARCHAR2 |  | Fatura eşleştirme seçeneği (sipariş, kabul) |
| `AMOUNT_BILLED` | NUMBER |  | Faturalanan tutar |
| `APPROVED_FLAG` | VARCHAR2 |  | Onaylandı mı? |
| `INSPECTION_REQUIRED_FLAG` | VARCHAR2 |  | Muayene gerekli mi? |
| `ORG_ID` | NUMBER |  | Faaliyet birimi (org_id) |
| `QUANTITY_REJECTED` | NUMBER |  | Reddedilen miktar |
| `ACCRUE_ON_RECEIPT_FLAG` | VARCHAR2 |  | Mal kabulde tahakkuk edilsin mi? |
| `RECEIPT_REQUIRED_FLAG` | VARCHAR2 |  | Teslim alma gerekli mi? |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |
| `LAST_UPDATE_DATE` | DATE |  | Son değişiklik tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PO_LINE_ID` | [`PO_LINES_ALL`](#po_lines_all) | PO_LINE_ID ile eşleşir |
| `PO_HEADER_ID` | [`PO_HEADERS_ALL`](#po_headers_all) | PO_HEADER_ID ile eşleşir |
| `PO_RELEASE_ID` | [`PO_RELEASES_ALL`](#po_releases_all) | PO_RELEASE_ID ile eşleşir |
| `SHIP_TO_ORGANIZATION_ID` | [`MTL_PARAMETERS`](13-stok-tanim.md#mtl_parameters) | ORGANIZATION_ID ile eşleşir |
| `SHIP_TO_LOCATION_ID` | [`HR_LOCATIONS_ALL`](21-kurulus.md#hr_locations_all) | LOCATION_ID ile eşleşir |
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | ORGANIZATION_ID ile eşleşir |

## PO_DISTRIBUTIONS_ALL

Sipariş muhasebe dağıtımları

> Bütün faaliyet birimlerini birlikte tutar: `ORG_ID` süzgeci yazın.

> Sorgularda görülen, açıklaması yazılmayan alanlar: `RECOVERY_RATE`, `USSGL_TRANSACTION_CODE`

**Birincil anahtar:** `PO_DISTRIBUTION_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PO_DISTRIBUTION_ID` | NUMBER |  | Sipariş dağıtımı |
| `PO_HEADER_ID` | NUMBER |  | Satınalma siparişi (kimlik) |
| `LINE_LOCATION_ID` | NUMBER |  | Teslimat planı satırı |
| `DESTINATION_TYPE_CODE` | VARCHAR2 |  | Hedef türü (stok, gider, üretim) |
| `PO_LINE_ID` | NUMBER |  | Sipariş satırı |
| `PROJECT_ID` | NUMBER |  | Proje |
| `QUANTITY_ORDERED` | NUMBER |  | Sipariş edilen miktar |
| `CODE_COMBINATION_ID` | NUMBER |  | Hesap birleşimi kimliği |
| `QUANTITY_DELIVERED` | NUMBER |  | Teslim edilen miktar |
| `REQ_DISTRIBUTION_ID` | NUMBER |  | Talep dağıtımı |
| `DESTINATION_ORGANIZATION_ID` | NUMBER |  | Hedef organizasyon |
| `DISTRIBUTION_NUM` | NUMBER |  | Dağıtım numarası |
| `QUANTITY_BILLED` | NUMBER |  | Faturalanan miktar |
| `WIP_ENTITY_ID` | NUMBER |  | İş emri |
| `PO_RELEASE_ID` | NUMBER |  | Çerçeve sipariş çekişi |
| `QUANTITY_CANCELLED` | NUMBER |  | İptal edilen adet |
| `RATE` | NUMBER |  | Oran veya kur |
| `BOM_RESOURCE_ID` | NUMBER |  | Ürün ağacı kaynağı |
| `ORG_ID` | NUMBER |  | Faaliyet birimi (org_id) |
| `DESTINATION_SUBINVENTORY` | VARCHAR2 |  | Hedef alt depo |
| `NONRECOVERABLE_TAX` | NUMBER |  | İndirilemeyen vergi |
| `WIP_OPERATION_SEQ_NUM` | NUMBER |  | İş emri operasyon numarası |
| `ACCRUAL_ACCOUNT_ID` | NUMBER |  | Tahakkuk hesabı |
| `ENCUMBERED_AMOUNT` | NUMBER |  | Taahhüt tutarı |
| `TASK_ID` | NUMBER |  | Görev |
| `WIP_RESOURCE_SEQ_NUM` | NUMBER |  | İş emri kaynak sıra numarası |
| `DELIVER_TO_LOCATION_ID` | NUMBER |  | Teslim yeri |
| `DELIVER_TO_PERSON_ID` | NUMBER |  | Teslim alacak kişi |
| `ACCRUE_ON_RECEIPT_FLAG` | VARCHAR2 |  | Mal kabulde tahakkuk edilsin mi? |
| `BUDGET_ACCOUNT_ID` | NUMBER |  | Bütçe hesabı |
| `ENCUMBERED_FLAG` | VARCHAR2 |  | Taahhüt edildi mi? |
| `EXPENDITURE_ORGANIZATION_ID` | NUMBER |  | Harcamayı yapan kuruluş |
| `GL_ENCUMBERED_DATE` | DATE |  | Taahhüt muhasebe tarihi |
| `PREVENT_ENCUMBRANCE_FLAG` | VARCHAR2 |  | Taahhüt kaydı engellensin mi? |
| `RATE_DATE` | DATE |  | Oran tarihi |
| `VARIANCE_ACCOUNT_ID` | NUMBER |  | Fark hesabı |
| `RECOVERABLE_TAX` | NUMBER |  | İndirilebilir vergi * |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |
| `LAST_UPDATE_DATE` | DATE |  | Son değişiklik tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PO_HEADER_ID` | [`PO_HEADERS_ALL`](#po_headers_all) | PO_HEADER_ID ile eşleşir |
| `LINE_LOCATION_ID` | [`PO_LINE_LOCATIONS_ALL`](#po_line_locations_all) | LINE_LOCATION_ID ile eşleşir |
| `PO_LINE_ID` | [`PO_LINES_ALL`](#po_lines_all) | PO_LINE_ID ile eşleşir |
| `PROJECT_ID` | [`PA_PROJECTS_ALL`](19-proje.md#pa_projects_all) | PROJECT_ID ile eşleşir |
| `CODE_COMBINATION_ID` | [`GL_CODE_COMBINATIONS`](01-genel-muhasebe.md#gl_code_combinations) | CODE_COMBINATION_ID ile eşleşir |
| `REQ_DISTRIBUTION_ID` | [`PO_REQ_DISTRIBUTIONS_ALL`](#po_req_distributions_all) | DISTRIBUTION_ID ile eşleşir |
| `DESTINATION_ORGANIZATION_ID` | [`MTL_PARAMETERS`](13-stok-tanim.md#mtl_parameters) | ORGANIZATION_ID ile eşleşir |
| `WIP_ENTITY_ID` | [`WIP_ENTITIES`](16-uretim.md#wip_entities) | WIP_ENTITY_ID ile eşleşir |
| `PO_RELEASE_ID` | [`PO_RELEASES_ALL`](#po_releases_all) | PO_RELEASE_ID ile eşleşir |
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | ORGANIZATION_ID ile eşleşir |
| `ACCRUAL_ACCOUNT_ID` | [`GL_CODE_COMBINATIONS`](01-genel-muhasebe.md#gl_code_combinations) | CODE_COMBINATION_ID ile eşleşir |
| `TASK_ID` | [`PA_TASKS`](19-proje.md#pa_tasks) | TASK_ID ile eşleşir |
| `DELIVER_TO_LOCATION_ID` | [`HR_LOCATIONS_ALL`](21-kurulus.md#hr_locations_all) | LOCATION_ID ile eşleşir |
| `VARIANCE_ACCOUNT_ID` | [`GL_CODE_COMBINATIONS`](01-genel-muhasebe.md#gl_code_combinations) | CODE_COMBINATION_ID ile eşleşir |

## PO_RELEASES_ALL

Çerçeve siparişten çekilen siparişler

> Bütün faaliyet birimlerini birlikte tutar: `ORG_ID` süzgeci yazın.

> Sorgularda görülen, açıklaması yazılmayan alanlar: `RELEASE_DATE`

**Birincil anahtar:** `PO_RELEASE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PO_RELEASE_ID` | NUMBER |  | Çerçeve sipariş çekişi |
| `RELEASE_NUM` | NUMBER |  | Çekiş numarası |
| `PO_HEADER_ID` | NUMBER |  | Satınalma siparişi (kimlik) |
| `ORG_ID` | NUMBER |  | Faaliyet birimi (org_id) |
| `AGENT_ID` | NUMBER |  | Satınalma sorumlusu |
| `AUTHORIZATION_STATUS` | VARCHAR2 |  | Onay durumu (belge) |
| `APPROVED_DATE` | DATE |  | Onay tarihi |
| `CLOSED_CODE` | VARCHAR2 |  | Kapanma durumu |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PO_HEADER_ID` | [`PO_HEADERS_ALL`](#po_headers_all) | PO_HEADER_ID ile eşleşir |
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | ORGANIZATION_ID ile eşleşir |
| `AGENT_ID` | [`PO_AGENTS`](#po_agents) | AGENT_ID ile eşleşir |

## PO_HEADERS_ARCHIVE_ALL

Siparişin onaylı eski sürümleri

> Bütün faaliyet birimlerini birlikte tutar: `ORG_ID` süzgeci yazın.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PO_HEADER_ID` | NUMBER |  | Satınalma siparişi (kimlik) * |
| `REVISION_NUM` | NUMBER |  | Revizyon numarası * |
| `LATEST_EXTERNAL_FLAG` | VARCHAR2 |  | Tedarikçiye giden son sürüm mü? * |
| `SEGMENT1` | VARCHAR2 |  | Sipariş veya sözleşme numarası * |
| `TYPE_LOOKUP_CODE` | VARCHAR2 |  | Sipariş veya talep türü (STANDARD, BLANKET, PURCHASE) * |
| `VENDOR_ID` | NUMBER |  | Tedarikçi * |
| `VENDOR_SITE_ID` | NUMBER |  | Tedarikçi adresi * |
| `AGENT_ID` | NUMBER |  | Satınalma sorumlusu * |
| `CURRENCY_CODE` | VARCHAR2 |  | Para birimi * |
| `REVISED_DATE` | DATE |  | Revizyon tarihi * |
| `APPROVED_DATE` | DATE |  | Onay tarihi * |
| `ORG_ID` | NUMBER |  | Faaliyet birimi (org_id) * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PO_HEADER_ID` | [`PO_HEADERS_ALL`](#po_headers_all) | PO_HEADER_ID ile eşleşir |
| `VENDOR_ID` | [`AP_SUPPLIERS`](04-tedarikci.md#ap_suppliers) | VENDOR_ID ile eşleşir |
| `VENDOR_SITE_ID` | [`AP_SUPPLIER_SITES_ALL`](04-tedarikci.md#ap_supplier_sites_all) | VENDOR_SITE_ID ile eşleşir |
| `AGENT_ID` | [`PO_AGENTS`](#po_agents) | AGENT_ID ile eşleşir |
| `CURRENCY_CODE` | [`FND_CURRENCIES`](21-kurulus.md#fnd_currencies) | CURRENCY_CODE ile eşleşir |
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | ORGANIZATION_ID ile eşleşir |

## PO_ACTION_HISTORY

Belge onay geçmişi

> Sorgularda görülen, açıklaması yazılmayan alanlar: `OBJECT_SUB_TYPE_CODE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ACTION_CODE` | VARCHAR2 |  | İşlem kodu |
| `OBJECT_TYPE_CODE` | VARCHAR2 |  | Nesne türü kodu |
| `OBJECT_ID` | NUMBER |  | Nesne kimliği |
| `ACTION_DATE` | DATE |  | İşlem tarihi |
| `EMPLOYEE_ID` | NUMBER |  | Çalışan |
| `NOTE` | VARCHAR2 |  | Not |
| `SEQUENCE_NUM` | NUMBER |  | Sıra numarası |
| `OBJECT_REVISION_NUM` | NUMBER |  | Belge revizyon numarası |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `EMPLOYEE_ID` | [`PER_ALL_PEOPLE_F`](20-insan-kaynaklari.md#per_all_people_f) | PERSON_ID ile eşleşir |

## PO_AGENTS

Satınalma sorumluları

**Birincil anahtar:** `AGENT_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AGENT_ID` | NUMBER |  | Satınalma sorumlusu |
| `END_DATE_ACTIVE` | DATE |  | Etkinliğin bitiş tarihi |
| `START_DATE_ACTIVE` | DATE |  | Etkinliğin başlangıç tarihi |
| `CATEGORY_ID` | NUMBER |  | Kategori * |
| `LOCATION_ID` | NUMBER |  | Yer kimliği * |
| `AUTHORIZATION_LIMIT` | NUMBER |  | Yetki sınırı * |
| `LAST_UPDATE_DATE` | DATE |  | Son değişiklik tarihi |

## PO_LINE_TYPES_TL

Satır türleri

> Her dil için ayrı satır vardır: `LANGUAGE = USERENV('LANG')` süzgeci yazın.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LANGUAGE` | VARCHAR2 |  | Dil |
| `LINE_TYPE` | VARCHAR2 |  | Satır türü |
| `LINE_TYPE_ID` | NUMBER |  | Satır türü kimliği |
| `DESCRIPTION` | VARCHAR2 |  | Açıklama * |

## PO_DOCUMENT_TYPES_ALL_TL

Satınalma belge türleri

> Her dil için ayrı satır vardır: `LANGUAGE = USERENV('LANG')` süzgeci yazın.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DOCUMENT_SUBTYPE` | VARCHAR2 |  | Belge alt türü |
| `DOCUMENT_TYPE_CODE` | VARCHAR2 |  | Belge türü (PO, PA, REQUISITION) |
| `LANGUAGE` | VARCHAR2 |  | Dil |
| `ORG_ID` | NUMBER |  | Faaliyet birimi (org_id) |
| `TYPE_NAME` | VARCHAR2 |  | Tür adı * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | ORGANIZATION_ID ile eşleşir |

## PO_APPROVED_SUPPLIER_LIST

Onaylı tedarikçi listesi

> Sorgularda görülen, açıklaması yazılmayan alanlar: `MANUFACTURER_ASL_ID`, `PRIMARY_VENDOR_ITEM`, `REVIEW_BY_DATE`, `VENDOR_BUSINESS_TYPE`

**Birincil anahtar:** `ASL_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ASL_ID` | NUMBER |  | Onaylı tedarikçi kaydı |
| `VENDOR_ID` | NUMBER |  | Tedarikçi |
| `ASL_STATUS_ID` | NUMBER |  | Onaylı tedarikçi durumu |
| `VENDOR_SITE_ID` | NUMBER |  | Tedarikçi adresi |
| `DISABLE_FLAG` | VARCHAR2 |  | Kapalı işareti |
| `ITEM_ID` | NUMBER |  | Stok (kimlik) |
| `OWNING_ORGANIZATION_ID` | NUMBER |  | Sahip organizasyon |
| `USING_ORGANIZATION_ID` | NUMBER |  | Kullanan organizasyon |
| `CATEGORY_ID` | NUMBER |  | Kategori |
| `COMMENTS` | VARCHAR2 |  | Açıklamalar |
| `MANUFACTURER_ID` | NUMBER |  | Üretici |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `VENDOR_ID` | [`AP_SUPPLIERS`](04-tedarikci.md#ap_suppliers) | VENDOR_ID ile eşleşir |
| `VENDOR_SITE_ID` | [`AP_SUPPLIER_SITES_ALL`](04-tedarikci.md#ap_supplier_sites_all) | VENDOR_SITE_ID ile eşleşir |
| `ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | INVENTORY_ITEM_ID ile eşleşir |
| `MANUFACTURER_ID` | [`MTL_MANUFACTURERS`](13-stok-tanim.md#mtl_manufacturers) | MANUFACTURER_ID ile eşleşir |

## PO_ASL_ATTRIBUTES

Onaylı tedarikçi ayarları

> Sorgularda görülen, açıklaması yazılmayan alanlar: `AGING_PERIOD`, `CONSIGNED_BILLING_CYCLE`, `CONSUME_ON_AGING_FLAG`, `DELIVERY_CALENDAR`, `ENABLE_AUTHORIZATIONS_FLAG`, `ENABLE_PLAN_SCHEDULE_FLAG`, `ENABLE_SHIP_SCHEDULE_FLAG`, `ENABLE_VMI_AUTO_REPLENISH_FLAG`, `FORECAST_HORIZON`, `LAST_BILLING_DATE`, `PLAN_BUCKET_PATTERN_ID`, `PLAN_SCHEDULE_TYPE`, `SHIP_BUCKET_PATTERN_ID`, `SHIP_SCHEDULE_TYPE`, `VMI_MAX_DAYS`, `VMI_MAX_QTY`, `VMI_MIN_DAYS`, `VMI_MIN_QTY`, `VMI_REPLENISHMENT_APPROVAL`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ASL_ID` | NUMBER |  | Onaylı tedarikçi kaydı |
| `PURCHASING_UNIT_OF_MEASURE` | VARCHAR2 |  | Satınalma birimi |
| `RELEASE_GENERATION_METHOD` | VARCHAR2 |  | Sipariş oluşturma yöntemi |
| `SCHEDULER_ID` | NUMBER |  | Zamanlayıcı |
| `USING_ORGANIZATION_ID` | NUMBER |  | Kullanan organizasyon |
| `CONSIGNED_FROM_SUPPLIER_FLAG` | VARCHAR2 |  | Tedarikçiden konsinye mi? |
| `COUNTRY_OF_ORIGIN_CODE` | VARCHAR2 |  | Menşe ülkesi |
| `ENABLE_AUTOSCHEDULE_FLAG` | VARCHAR2 |  | Otomatik çizelgeleme açık mı? |
| `ENABLE_VMI_FLAG` | VARCHAR2 |  | Tedarikçi stok yönetimi (VMI) açık mı? |
| `FIXED_LOT_MULTIPLE` | NUMBER |  | Sabit parti katı |
| `FIXED_ORDER_QUANTITY` | NUMBER |  | Sabit sipariş miktarı |
| `ITEM_ID` | NUMBER |  | Stok (kimlik) |
| `MIN_ORDER_QTY` | NUMBER |  | En az sipariş miktarı (tedarikçi) |
| `PRICE_UPDATE_TOLERANCE` | NUMBER |  | Fiyat güncelleme toleransı |
| `PROCESSING_LEAD_TIME` | NUMBER |  | İşleme süresi (gün) |
| `REPLENISHMENT_METHOD` | VARCHAR2 |  | İkmal yöntemi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ASL_ID` | [`PO_APPROVED_SUPPLIER_LIST`](#po_approved_supplier_list) | ASL_ID ile eşleşir |
| `ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | INVENTORY_ITEM_ID ile eşleşir |

## PO_CONTROL_GROUPS_ALL

Onay yetki grupları

> Bütün faaliyet birimlerini birlikte tutar: `ORG_ID` süzgeci yazın.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CONTROL_GROUP_ID` | NUMBER |  | Denetim grubu |
| `CONTROL_GROUP_NAME` | VARCHAR2 |  | Denetim grubu adı |
| `DESCRIPTION` | VARCHAR2 |  | Açıklama |
| `ORG_ID` | NUMBER |  | Faaliyet birimi (org_id) |
| `ENABLED_FLAG` | VARCHAR2 |  | Etkin işareti |
| `LAST_UPDATE_DATE` | DATE |  | Son değişiklik tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | ORGANIZATION_ID ile eşleşir |

## PO_CONTROL_RULES

Onay yetki kuralları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CONTROL_GROUP_ID` | NUMBER |  | Denetim grubu |
| `OBJECT_CODE` | VARCHAR2 |  | Nesne kodu |
| `AMOUNT_LIMIT` | NUMBER |  | Tutar sınırı |
| `RULE_TYPE_CODE` | VARCHAR2 |  | Kural türü |
| `CONTROL_RULE_ID` | NUMBER |  | Denetim kuralı |
| `INACTIVE_DATE` | DATE |  | Pasif olma tarihi |

## PO_POSITION_CONTROLS_ALL

Pozisyonların onay yetkileri

> Bütün faaliyet birimlerini birlikte tutar: `ORG_ID` süzgeci yazın.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CONTROL_GROUP_ID` | NUMBER |  | Denetim grubu |
| `JOB_ID` | NUMBER |  | İş |
| `CONTROL_FUNCTION_ID` | NUMBER |  | Denetim işlevi |
| `END_DATE` | DATE |  | Bitiş tarihi |
| `POSITION_ID` | NUMBER |  | Pozisyon |
| `START_DATE` | DATE |  | Başlangıç tarihi |
| `ORG_ID` | NUMBER |  | Faaliyet birimi (org_id) |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |
| `LAST_UPDATE_DATE` | DATE |  | Son değişiklik tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `JOB_ID` | [`PER_JOBS`](20-insan-kaynaklari.md#per_jobs) | JOB_ID ile eşleşir |
| `POSITION_ID` | [`HR_ALL_POSITIONS_F`](20-insan-kaynaklari.md#hr_all_positions_f) | POSITION_ID ile eşleşir |
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | ORGANIZATION_ID ile eşleşir |

## PO_HEADERS_INTERFACE

Sipariş aktarım başlıkları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ACTION` | VARCHAR2 |  | Yapılacak işlem |
| `BATCH_ID` | NUMBER |  | Toplu iş |
| `INTERFACE_HEADER_ID` | NUMBER |  | Aktarım başlığı |
| `PROCESS_CODE` | VARCHAR2 |  | İşleme kodu |
| `AGENT_ID` | NUMBER |  | Satınalma sorumlusu |
| `DOCUMENT_TYPE_CODE` | VARCHAR2 |  | Belge türü (PO, PA, REQUISITION) |
| `ORG_ID` | NUMBER |  | Faaliyet birimi (org_id) |
| `VENDOR_ID` | NUMBER |  | Tedarikçi |
| `VENDOR_SITE_ID` | NUMBER |  | Tedarikçi adresi |
| `BILL_TO_LOCATION_ID` | NUMBER |  | Fatura yeri |
| `CURRENCY_CODE` | VARCHAR2 |  | Para birimi |
| `PO_HEADER_ID` | NUMBER |  | Satınalma siparişi (kimlik) |
| `SHIP_TO_LOCATION_ID` | NUMBER |  | Teslim edilecek yer |
| `DOCUMENT_SUBTYPE` | VARCHAR2 |  | Belge alt türü |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AGENT_ID` | [`PO_AGENTS`](#po_agents) | AGENT_ID ile eşleşir |
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | ORGANIZATION_ID ile eşleşir |
| `VENDOR_ID` | [`AP_SUPPLIERS`](04-tedarikci.md#ap_suppliers) | VENDOR_ID ile eşleşir |
| `VENDOR_SITE_ID` | [`AP_SUPPLIER_SITES_ALL`](04-tedarikci.md#ap_supplier_sites_all) | VENDOR_SITE_ID ile eşleşir |
| `CURRENCY_CODE` | [`FND_CURRENCIES`](21-kurulus.md#fnd_currencies) | CURRENCY_CODE ile eşleşir |
| `PO_HEADER_ID` | [`PO_HEADERS_ALL`](#po_headers_all) | PO_HEADER_ID ile eşleşir |
| `SHIP_TO_LOCATION_ID` | [`HR_LOCATIONS_ALL`](21-kurulus.md#hr_locations_all) | LOCATION_ID ile eşleşir |

## PO_LINES_INTERFACE

Sipariş aktarım satırları

> Sorgularda görülen, açıklaması yazılmayan alanlar: `LINE_LOC_POPULATED_FLAG`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ACTION` | VARCHAR2 |  | Yapılacak işlem |
| `INTERFACE_HEADER_ID` | NUMBER |  | Aktarım başlığı |
| `INTERFACE_LINE_ID` | NUMBER |  | Aktarım satırı |
| `LINE_NUM` | NUMBER |  | Satır numarası |
| `UNIT_PRICE` | NUMBER |  | Birim fiyat |
| `ITEM` | VARCHAR2 |  | Stok kodu (aktarım) |
| `LINE_TYPE` | VARCHAR2 |  | Satır türü |
| `NEED_BY_DATE` | DATE |  | İhtiyaç tarihi |
| `PROMISED_DATE` | DATE |  | Söz verilen teslim tarihi |
| `SHIP_TO_LOCATION_ID` | NUMBER |  | Teslim edilecek yer |
| `SHIP_TO_ORGANIZATION_ID` | NUMBER |  | Teslim edilecek organizasyon |
| `UOM_CODE` | VARCHAR2 |  | Birim kodu |
| `QUANTITY` | NUMBER |  | Miktar |
| `ITEM_DESCRIPTION` | VARCHAR2 |  | Stok açıklaması |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `SHIP_TO_LOCATION_ID` | [`HR_LOCATIONS_ALL`](21-kurulus.md#hr_locations_all) | LOCATION_ID ile eşleşir |
| `SHIP_TO_ORGANIZATION_ID` | [`MTL_PARAMETERS`](13-stok-tanim.md#mtl_parameters) | ORGANIZATION_ID ile eşleşir |

## PO_REQUISITIONS_INTERFACE_ALL

Talep aktarım satırları

> Bütün faaliyet birimlerini birlikte tutar: `ORG_ID` süzgeci yazın.

> Sorgularda görülen, açıklaması yazılmayan alanlar: `CHARGE_ACCOUNT_ID`, `DELIVER_TO_REQUESTOR_ID`, `REQUISITION_TYPE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DESTINATION_ORGANIZATION_ID` | NUMBER |  | Hedef organizasyon |
| `INTERFACE_SOURCE_CODE` | VARCHAR2 |  | Aktarım kaynağı |
| `NEED_BY_DATE` | DATE |  | İhtiyaç tarihi |
| `CATEGORY_ID` | NUMBER |  | Kategori |
| `DELIVER_TO_LOCATION_ID` | NUMBER |  | Teslim yeri |
| `DESTINATION_TYPE_CODE` | VARCHAR2 |  | Hedef türü (stok, gider, üretim) |
| `ITEM_DESCRIPTION` | VARCHAR2 |  | Stok açıklaması |
| `ITEM_ID` | NUMBER |  | Stok (kimlik) |
| `ORG_ID` | NUMBER |  | Faaliyet birimi (org_id) |
| `PROCESS_FLAG` | VARCHAR2 |  | İşlem durumu (aktarım) |
| `QUANTITY` | NUMBER |  | Miktar |
| `SOURCE_TYPE_CODE` | VARCHAR2 |  | Kaynak türü kodu |
| `TRANSACTION_ID` | NUMBER |  | Hareket kimliği |
| `UNIT_OF_MEASURE` | VARCHAR2 |  | Ölçü birimi |
| `ACCRUAL_ACCOUNT_ID` | NUMBER |  | Tahakkuk hesabı * |
| `AUTHORIZATION_STATUS` | VARCHAR2 |  | Onay durumu (belge) * |
| `BATCH_ID` | NUMBER |  | Toplu iş * |
| `BUDGET_ACCOUNT_ID` | NUMBER |  | Bütçe hesabı * |
| `GL_DATE` | DATE |  | Muhasebe (GL) tarihi * |
| `PREPARER_ID` | NUMBER |  | Hazırlayan * |
| `REQUEST_ID` | NUMBER |  | Eşzamanlı istek * |
| `UNIT_PRICE` | NUMBER |  | Birim fiyat * |
| `UOM_CODE` | VARCHAR2 |  | Birim kodu * |
| `VARIANCE_ACCOUNT_ID` | NUMBER |  | Fark hesabı * |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |
| `LAST_UPDATED_BY` | NUMBER |  | Son değiştiren kullanıcı |
| `LAST_UPDATE_DATE` | DATE |  | Son değişiklik tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `DESTINATION_ORGANIZATION_ID` | [`MTL_PARAMETERS`](13-stok-tanim.md#mtl_parameters) | ORGANIZATION_ID ile eşleşir |
| `DELIVER_TO_LOCATION_ID` | [`HR_LOCATIONS_ALL`](21-kurulus.md#hr_locations_all) | LOCATION_ID ile eşleşir |
| `ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | INVENTORY_ITEM_ID ile eşleşir |
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | ORGANIZATION_ID ile eşleşir |
| `ACCRUAL_ACCOUNT_ID` | [`GL_CODE_COMBINATIONS`](01-genel-muhasebe.md#gl_code_combinations) | CODE_COMBINATION_ID ile eşleşir |
| `PREPARER_ID` | [`PER_ALL_PEOPLE_F`](20-insan-kaynaklari.md#per_all_people_f) | PERSON_ID ile eşleşir |
| `VARIANCE_ACCOUNT_ID` | [`GL_CODE_COMBINATIONS`](01-genel-muhasebe.md#gl_code_combinations) | CODE_COMBINATION_ID ile eşleşir |

## PO_INTERFACE_ERRORS

Satınalma aktarım hataları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ERROR_MESSAGE` | VARCHAR2 |  | Hata mesajı |
| `INTERFACE_LINE_ID` | NUMBER |  | Aktarım satırı * |
| `INTERFACE_TRANSACTION_ID` | NUMBER |  | Aktarım hareketi * |
| `INTERFACE_TYPE` | VARCHAR2 |  | Aktarım türü * |
| `INTERFACE_HEADER_ID` | NUMBER |  | Aktarım başlığı * |
| `COLUMN_NAME` | VARCHAR2 |  | Sütun adı * |
| `ERROR_MESSAGE_NAME` | VARCHAR2 |  | Hata mesajının kodu * |
| `TABLE_NAME` | VARCHAR2 |  | Tablo adı * |
| `BATCH_ID` | NUMBER |  | Toplu iş * |

## PO_SYSTEM_PARAMETERS_ALL

Satınalma ayarları

> Bütün faaliyet birimlerini birlikte tutar: `ORG_ID` süzgeci yazın.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ORG_ID` | NUMBER |  | Faaliyet birimi (org_id) |
| `EXPENSE_ACCRUAL_CODE` | VARCHAR2 |  | Gider alımının tahakkuk zamanı |
| `INVENTORY_ACCRUAL_CODE` | VARCHAR2 |  | Stok alımının tahakkuk zamanı * |
| `ACCRUED_CODE_COMBINATION_ID` | NUMBER |  | Tahakkuk eden borçlar hesabı * |
| `MANUAL_PO_NUM_TYPE` | VARCHAR2 |  | Elle verilen sipariş numarası türü * |
| `MANUAL_REQ_NUM_TYPE` | VARCHAR2 |  | Elle verilen talep numarası türü * |
| `ORDER_SOURCE_ID` | NUMBER |  | Sipariş kaynağı * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | ORGANIZATION_ID ile eşleşir |
| `ORDER_SOURCE_ID` | [`OE_ORDER_SOURCES`](11-siparis.md#oe_order_sources) | ORDER_SOURCE_ID ile eşleşir |

## PO_LOOKUP_CODES

Satınalma kod listeleri

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DISPLAYED_FIELD` | VARCHAR2 |  | Görünen değer |
| `LOOKUP_CODE` | VARCHAR2 |  | Kod |
| `LOOKUP_TYPE` | VARCHAR2 |  | Kod listesi türü |
| `DESCRIPTION` | VARCHAR2 |  | Açıklama * |
| `ENABLED_FLAG` | VARCHAR2 |  | Etkin işareti * |
| `INACTIVE_DATE` | DATE |  | Pasif olma tarihi * |

## RCV_SHIPMENT_HEADERS

Mal kabul başlıkları

> Sorgularda görülen, açıklaması yazılmayan alanlar: `ASN_TYPE`, `EXPECTED_RECEIPT_DATE`, `NUM_OF_CONTAINERS`, `RECEIPT_SOURCE_CODE`

**Birincil anahtar:** `SHIPMENT_HEADER_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SHIPMENT_HEADER_ID` | NUMBER |  | Mal kabul başlığı |
| `RECEIPT_NUM` | VARCHAR2 |  | Mal kabul numarası |
| `SHIPMENT_NUM` | NUMBER |  | Teslimat planı numarası |
| `PACKING_SLIP` | VARCHAR2 |  | Tedarikçi irsaliyesi |
| `SHIPPED_DATE` | DATE |  | Sevk edildiği tarih |
| `BILL_OF_LADING` | VARCHAR2 |  | Konşimento |
| `FREIGHT_CARRIER_CODE` | VARCHAR2 |  | Nakliyeci |
| `WAYBILL_AIRBILL_NUM` | VARCHAR2 |  | Taşıma belgesi (hava konşimentosu) |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |

## RCV_SHIPMENT_LINES

Mal kabul satırları

> Sorgularda görülen, açıklaması yazılmayan alanlar: `MMT_TRANSACTION_ID`, `QUANTITY_SHIPPED`

**Birincil anahtar:** `SHIPMENT_LINE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SHIPMENT_LINE_ID` | NUMBER |  | Mal kabul satırı |
| `SHIPMENT_HEADER_ID` | NUMBER |  | Mal kabul başlığı |
| `ITEM_ID` | NUMBER |  | Stok (kimlik) |
| `TO_ORGANIZATION_ID` | NUMBER |  | Alan organizasyon |
| `COUNTRY_OF_ORIGIN_CODE` | VARCHAR2 |  | Menşe ülkesi |
| `LINE_NUM` | NUMBER |  | Satır numarası |
| `SHIPMENT_LINE_STATUS_CODE` | VARCHAR2 |  | Kabul satırı durumu |
| `ITEM_DESCRIPTION` | VARCHAR2 |  | Stok açıklaması |
| `OE_ORDER_HEADER_ID` | NUMBER |  | Satış siparişi (kimlik) |
| `OE_ORDER_LINE_ID` | NUMBER |  | Satış siparişi satırı |
| `PACKING_SLIP` | VARCHAR2 |  | Tedarikçi irsaliyesi |
| `PO_RELEASE_ID` | NUMBER |  | Çerçeve sipariş çekişi |
| `QUANTITY_RECEIVED` | NUMBER |  | Teslim alınan miktar |
| `REQUISITION_LINE_ID` | NUMBER |  | Talep satırı |
| `SOURCE_DOCUMENT_CODE` | VARCHAR2 |  | Kaynak belge kodu |
| `TO_SUBINVENTORY` | VARCHAR2 |  | Giriş alt deposu |
| `PO_DISTRIBUTION_ID` | NUMBER |  | Sipariş dağıtımı |
| `PO_HEADER_ID` | NUMBER |  | Satınalma siparişi (kimlik) |
| `PO_LINE_LOCATION_ID` | NUMBER |  | Sipariş teslimat planı |
| `UNIT_OF_MEASURE` | VARCHAR2 |  | Ölçü birimi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `SHIPMENT_HEADER_ID` | [`RCV_SHIPMENT_HEADERS`](#rcv_shipment_headers) | SHIPMENT_HEADER_ID ile eşleşir |
| `ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | INVENTORY_ITEM_ID ile eşleşir |
| `TO_ORGANIZATION_ID` | [`MTL_PARAMETERS`](13-stok-tanim.md#mtl_parameters) | ORGANIZATION_ID ile eşleşir |
| `PO_RELEASE_ID` | [`PO_RELEASES_ALL`](#po_releases_all) | PO_RELEASE_ID ile eşleşir |
| `REQUISITION_LINE_ID` | [`PO_REQUISITION_LINES_ALL`](#po_requisition_lines_all) | REQUISITION_LINE_ID ile eşleşir |
| `PO_DISTRIBUTION_ID` | [`PO_DISTRIBUTIONS_ALL`](#po_distributions_all) | PO_DISTRIBUTION_ID ile eşleşir |
| `PO_HEADER_ID` | [`PO_HEADERS_ALL`](#po_headers_all) | PO_HEADER_ID ile eşleşir |
| `PO_LINE_LOCATION_ID` | [`PO_LINE_LOCATIONS_ALL`](#po_line_locations_all) | LINE_LOCATION_ID ile eşleşir |

## RCV_TRANSACTIONS

Mal kabul hareketleri (kabul, iade, stoka giriş)

> Sorgularda görülen, açıklaması yazılmayan alanlar: `CHILD_TRANSACTION_ID`, `RMA_REFERENCE`

**Birincil anahtar:** `TRANSACTION_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `TRANSACTION_ID` | NUMBER |  | Hareket kimliği |
| `SHIPMENT_HEADER_ID` | NUMBER |  | Mal kabul başlığı |
| `PO_HEADER_ID` | NUMBER |  | Satınalma siparişi (kimlik) |
| `PO_LINE_ID` | NUMBER |  | Sipariş satırı |
| `TRANSACTION_TYPE` | VARCHAR2 |  | Hareket türü (RECEIVE, ACCEPT, REJECT, DELIVER, CORRECT, RETURN TO VENDOR, RETURN TO RECEIVING) |
| `TRANSACTION_DATE` | DATE |  | Hareket tarihi |
| `ORGANIZATION_ID` | NUMBER |  | Organizasyon |
| `SHIPMENT_LINE_ID` | NUMBER |  | Mal kabul satırı |
| `PO_LINE_LOCATION_ID` | NUMBER |  | Sipariş teslimat planı |
| `QUANTITY` | NUMBER |  | Miktar |
| `PRIMARY_QUANTITY` | NUMBER |  | Miktar (ana birim) |
| `PO_DISTRIBUTION_ID` | NUMBER |  | Sipariş dağıtımı |
| `VENDOR_ID` | NUMBER |  | Tedarikçi |
| `PO_RELEASE_ID` | NUMBER |  | Çerçeve sipariş çekişi |
| `PARENT_TRANSACTION_ID` | NUMBER |  | Üst hareket |
| `PO_UNIT_PRICE` | NUMBER |  | Sipariş birim fiyatı |
| `CURRENCY_CONVERSION_RATE` | NUMBER |  | Döviz kuru değeri |
| `PRIMARY_UNIT_OF_MEASURE` | VARCHAR2 |  | Ana birim adı |
| `REQUISITION_LINE_ID` | NUMBER |  | Talep satırı |
| `SOURCE_DOC_QUANTITY` | NUMBER |  | Kaynak belge miktarı |
| `SUBINVENTORY` | VARCHAR2 |  | Alt depo |
| `UNIT_OF_MEASURE` | VARCHAR2 |  | Ölçü birimi |
| `LCM_SHIPMENT_LINE_ID` | NUMBER |  | Ek alış maliyeti kabul satırı |
| `OE_ORDER_HEADER_ID` | NUMBER |  | Satış siparişi (kimlik) |
| `OE_ORDER_LINE_ID` | NUMBER |  | Satış siparişi satırı |
| `CONSIGNED_FLAG` | VARCHAR2 |  | Konsinye mi? |
| `DESTINATION_TYPE_CODE` | VARCHAR2 |  | Hedef türü (stok, gider, üretim) |
| `EMPLOYEE_ID` | NUMBER |  | Çalışan |
| `LOCATION_ID` | NUMBER |  | Yer kimliği |
| `COMMENTS` | VARCHAR2 |  | Açıklamalar |
| `CURRENCY_CODE` | VARCHAR2 |  | Para birimi |
| `SOURCE_DOCUMENT_CODE` | VARCHAR2 |  | Kaynak belge kodu |
| `VENDOR_SITE_ID` | NUMBER |  | Tedarikçi adresi |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `SHIPMENT_HEADER_ID` | [`RCV_SHIPMENT_HEADERS`](#rcv_shipment_headers) | SHIPMENT_HEADER_ID ile eşleşir |
| `PO_HEADER_ID` | [`PO_HEADERS_ALL`](#po_headers_all) | PO_HEADER_ID ile eşleşir |
| `PO_LINE_ID` | [`PO_LINES_ALL`](#po_lines_all) | PO_LINE_ID ile eşleşir |
| `SHIPMENT_LINE_ID` | [`RCV_SHIPMENT_LINES`](#rcv_shipment_lines) | SHIPMENT_LINE_ID ile eşleşir |
| `PO_LINE_LOCATION_ID` | [`PO_LINE_LOCATIONS_ALL`](#po_line_locations_all) | LINE_LOCATION_ID ile eşleşir |
| `PO_DISTRIBUTION_ID` | [`PO_DISTRIBUTIONS_ALL`](#po_distributions_all) | PO_DISTRIBUTION_ID ile eşleşir |
| `VENDOR_ID` | [`AP_SUPPLIERS`](04-tedarikci.md#ap_suppliers) | VENDOR_ID ile eşleşir |
| `PO_RELEASE_ID` | [`PO_RELEASES_ALL`](#po_releases_all) | PO_RELEASE_ID ile eşleşir |
| `REQUISITION_LINE_ID` | [`PO_REQUISITION_LINES_ALL`](#po_requisition_lines_all) | REQUISITION_LINE_ID ile eşleşir |
| `EMPLOYEE_ID` | [`PER_ALL_PEOPLE_F`](20-insan-kaynaklari.md#per_all_people_f) | PERSON_ID ile eşleşir |
| `CURRENCY_CODE` | [`FND_CURRENCIES`](21-kurulus.md#fnd_currencies) | CURRENCY_CODE ile eşleşir |
| `VENDOR_SITE_ID` | [`AP_SUPPLIER_SITES_ALL`](04-tedarikci.md#ap_supplier_sites_all) | VENDOR_SITE_ID ile eşleşir |

## RCV_TRANSACTIONS_INTERFACE

Mal kabul aktarım satırları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `TO_ORGANIZATION_ID` | NUMBER |  | Alan organizasyon |
| `DESTINATION_TYPE_CODE` | VARCHAR2 |  | Hedef türü (stok, gider, üretim) |
| `PROCESSING_STATUS_CODE` | VARCHAR2 |  | İşlenme durumu |
| `TRANSACTION_DATE` | DATE |  | Hareket tarihi |
| `TRANSACTION_STATUS_CODE` | VARCHAR2 |  | Hareket durumu |
| `TRANSACTION_TYPE` | VARCHAR2 |  | Hareket türü |
| `WIP_ENTITY_ID` | NUMBER |  | İş emri |
| `INTERFACE_TRANSACTION_ID` | NUMBER |  | Aktarım hareketi * |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `TO_ORGANIZATION_ID` | [`MTL_PARAMETERS`](13-stok-tanim.md#mtl_parameters) | ORGANIZATION_ID ile eşleşir |
| `WIP_ENTITY_ID` | [`WIP_ENTITIES`](16-uretim.md#wip_entities) | WIP_ENTITY_ID ile eşleşir |

## RCV_RECEIVING_SUB_LEDGER

Mal kabul muhasebe kayıtları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `RCV_TRANSACTION_ID` | NUMBER |  | Mal kabul hareketi |
| `REFERENCE3` | VARCHAR2 |  | Referans 3 |
| `ACCOUNTING_LINE_TYPE` | VARCHAR2 |  | Muhasebe satır türü |
| `ACCOUNTED_CR` | NUMBER |  | Alacak (defter para birimi) |
| `ACCOUNTED_DR` | NUMBER |  | Borç (defter para birimi) |
| `ACCOUNTING_EVENT_ID` | NUMBER |  | Muhasebe olayı |
| `CODE_COMBINATION_ID` | NUMBER |  | Hesap birleşimi kimliği |
| `RCV_SUB_LEDGER_ID` | NUMBER |  | Kabul muhasebe satırı |
| `PERIOD_NAME` | VARCHAR2 |  | Dönem adı |
| `TRANSACTION_DATE` | DATE |  | Hareket tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `RCV_TRANSACTION_ID` | [`RCV_TRANSACTIONS`](#rcv_transactions) | TRANSACTION_ID ile eşleşir |
| `CODE_COMBINATION_ID` | [`GL_CODE_COMBINATIONS`](01-genel-muhasebe.md#gl_code_combinations) | CODE_COMBINATION_ID ile eşleşir |

## MTL_SUPPLY

Beklenen girişler (talep, sipariş, yoldaki mal)

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SUPPLY_TYPE_CODE` | VARCHAR2 |  | Karşılama türü |
| `ITEM_ID` | NUMBER |  | Stok (kimlik) |
| `TO_ORGANIZATION_ID` | NUMBER |  | Alan organizasyon |
| `TO_ORG_PRIMARY_QUANTITY` | NUMBER |  | Hedef organizasyondaki miktar |
| `DESTINATION_TYPE_CODE` | VARCHAR2 |  | Hedef türü (stok, gider, üretim) |
| `FROM_ORGANIZATION_ID` | NUMBER |  | Gönderen organizasyon |
| `PO_DISTRIBUTION_ID` | NUMBER |  | Sipariş dağıtımı |
| `INTRANSIT_OWNING_ORG_ID` | NUMBER |  | Yoldaki malın sahibi organizasyon |
| `SHIPMENT_HEADER_ID` | NUMBER |  | Mal kabul başlığı |
| `EXPECTED_DELIVERY_DATE` | DATE |  | Beklenen teslim tarihi |
| `PO_HEADER_ID` | NUMBER |  | Satınalma siparişi (kimlik) |
| `PO_LINE_ID` | NUMBER |  | Sipariş satırı |
| `PO_LINE_LOCATION_ID` | NUMBER |  | Sipariş teslimat planı |
| `PO_RELEASE_ID` | NUMBER |  | Çerçeve sipariş çekişi |
| `RCV_TRANSACTION_ID` | NUMBER |  | Mal kabul hareketi |
| `SHIPMENT_LINE_ID` | NUMBER |  | Mal kabul satırı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | INVENTORY_ITEM_ID ile eşleşir |
| `TO_ORGANIZATION_ID` | [`MTL_PARAMETERS`](13-stok-tanim.md#mtl_parameters) | ORGANIZATION_ID ile eşleşir |
| `FROM_ORGANIZATION_ID` | [`MTL_PARAMETERS`](13-stok-tanim.md#mtl_parameters) | ORGANIZATION_ID ile eşleşir |
| `PO_DISTRIBUTION_ID` | [`PO_DISTRIBUTIONS_ALL`](#po_distributions_all) | PO_DISTRIBUTION_ID ile eşleşir |
| `SHIPMENT_HEADER_ID` | [`RCV_SHIPMENT_HEADERS`](#rcv_shipment_headers) | SHIPMENT_HEADER_ID ile eşleşir |
| `PO_HEADER_ID` | [`PO_HEADERS_ALL`](#po_headers_all) | PO_HEADER_ID ile eşleşir |
| `PO_LINE_ID` | [`PO_LINES_ALL`](#po_lines_all) | PO_LINE_ID ile eşleşir |
| `PO_LINE_LOCATION_ID` | [`PO_LINE_LOCATIONS_ALL`](#po_line_locations_all) | LINE_LOCATION_ID ile eşleşir |
| `PO_RELEASE_ID` | [`PO_RELEASES_ALL`](#po_releases_all) | PO_RELEASE_ID ile eşleşir |
| `SHIPMENT_LINE_ID` | [`RCV_SHIPMENT_LINES`](#rcv_shipment_lines) | SHIPMENT_LINE_ID ile eşleşir |
