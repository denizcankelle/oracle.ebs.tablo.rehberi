# Sipariş Yönetimi (OM) Modülü

[← Ana sayfa](../README.md) · 21 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`OE_ORDER_HEADERS_ALL`](#oe_order_headers_all) | Satış siparişi başlıkları | 38 |
| [`OE_ORDER_LINES_ALL`](#oe_order_lines_all) | Satış siparişi satırları | 52 |
| [`OE_TRANSACTION_TYPES_ALL`](#oe_transaction_types_all) | Sipariş ve satır türleri | 19 |
| [`OE_TRANSACTION_TYPES_TL`](#oe_transaction_types_tl) | Sipariş ve satır türü adları | 4 |
| [`OE_ORDER_HOLDS_ALL`](#oe_order_holds_all) | Siparişe konan engeller | 7 |
| [`OE_HOLD_SOURCES_ALL`](#oe_hold_sources_all) | Sipariş engelinin kaynağı | 9 |
| [`OE_HOLD_DEFINITIONS`](#oe_hold_definitions) | Sipariş engeli tanımları | 5 |
| [`OE_HOLD_RELEASES`](#oe_hold_releases) | Engelin kaldırılma bilgisi | 6 |
| [`OE_PRICE_ADJUSTMENTS`](#oe_price_adjustments) | Siparişe uygulanan fiyat düzeltmeleri | 10 |
| [`OE_ORDER_SOURCES`](#oe_order_sources) | Sipariş kaynakları | 4 |
| [`OE_HEADERS_IFACE_ALL`](#oe_headers_iface_all) | Sipariş aktarım başlıkları (OM) | 15 |
| [`OE_LINES_IFACE_ALL`](#oe_lines_iface_all) | Sipariş aktarım satırları (OM) | 15 |
| [`OE_SETS`](#oe_sets) | Sevkiyat ve varış kümeleri | 7 |
| [`OE_LOOKUPS`](#oe_lookups) | Sipariş kod listeleri | 5 |
| [`JTF_RS_SALESREPS`](#jtf_rs_salesreps) | Satış temsilcileri | 13 |
| [`JTF_RS_RESOURCE_EXTNS`](#jtf_rs_resource_extns) | Kaynak kişiler (CRM) | 10 |
| [`QP_LIST_HEADERS_B`](#qp_list_headers_b) | Fiyat listeleri ve kampanyalar | 9 |
| [`QP_LIST_HEADERS_TL`](#qp_list_headers_tl) | Fiyat listesi adları | 4 |
| [`QP_LIST_LINES`](#qp_list_lines) | Fiyat listesi satırları | 11 |
| [`QP_PRICING_ATTRIBUTES`](#qp_pricing_attributes) | Fiyat satırının ürün ve koşulları | 9 |
| [`QP_QUALIFIERS`](#qp_qualifiers) | Fiyat listesinin geçerlilik koşulları | 11 |

## OE_ORDER_HEADERS_ALL

Satış siparişi başlıkları

> Bütün faaliyet birimlerini birlikte tutar: `ORG_ID` süzgeci yazın.

> Sorgularda görülen, açıklaması yazılmayan alanlar: `BOOKED_DATE`, `CUSTOMER_PREFERENCE_SET_CODE`, `DELIVER_TO_ORG_ID`, `QUOTE_DATE`

**Birincil anahtar:** `HEADER_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `HEADER_ID` | NUMBER |  | Sipariş kimliği |
| `ORDER_NUMBER` | NUMBER |  | Sipariş numarası |
| `ORDER_TYPE_ID` | NUMBER |  | Sipariş türü kimliği |
| `SOLD_TO_ORG_ID` | NUMBER |  | Satılan müşteri hesabı |
| `CUST_PO_NUMBER` | VARCHAR2 |  | Müşteri sipariş numarası |
| `ORG_ID` | NUMBER |  | Faaliyet birimi (org_id) |
| `ORDERED_DATE` | DATE |  | Sipariş tarihi |
| `TRANSACTIONAL_CURR_CODE` | VARCHAR2 |  | İşlem para birimi |
| `FOB_POINT_CODE` | VARCHAR2 |  | FOB kodu |
| `FREIGHT_TERMS_CODE` | VARCHAR2 |  | Navlun koşulu |
| `INVOICE_TO_ORG_ID` | NUMBER |  | Fatura adresi (müşteri) |
| `SHIP_FROM_ORG_ID` | NUMBER |  | Çıkış organizasyonu |
| `SHIP_TO_ORG_ID` | NUMBER |  | Teslimat adresi (müşteri) |
| `FLOW_STATUS_CODE` | VARCHAR2 |  | Sipariş durumu (ENTERED girildi, BOOKED kesinleşti, CLOSED kapandı, CANCELLED iptal) |
| `SALESREP_ID` | NUMBER |  | Satış temsilcisi |
| `ORIG_SYS_DOCUMENT_REF` | VARCHAR2 |  | Kaynak sistemdeki belge |
| `PRICE_LIST_ID` | NUMBER |  | Fiyat listesi (sipariş) |
| `SOURCE_DOCUMENT_ID` | NUMBER |  | Kaynak belge |
| `TRANSACTION_PHASE_CODE` | VARCHAR2 |  | Belgenin aşaması |
| `ORDER_SOURCE_ID` | NUMBER |  | Sipariş kaynağı |
| `QUOTE_NUMBER` | NUMBER |  | Teklif numarası |
| `SOURCE_DOCUMENT_TYPE_ID` | NUMBER |  | Kaynak belge türü |
| `ORDER_CATEGORY_CODE` | VARCHAR2 |  | Sipariş kategorisi |
| `PACKING_INSTRUCTIONS` | VARCHAR2 |  | Paketleme yönergesi |
| `PAYMENT_TERM_ID` | NUMBER |  | Ödeme koşulu |
| `SHIPMENT_PRIORITY_CODE` | VARCHAR2 |  | Sevkiyat önceliği |
| `SHIPPING_INSTRUCTIONS` | VARCHAR2 |  | Sevkiyat yönergesi |
| `SHIPPING_METHOD_CODE` | VARCHAR2 |  | Sevkiyat yöntemi kodu |
| `CANCELLED_FLAG` | VARCHAR2 |  | İptal edildi mi? |
| `CONVERSION_RATE` | NUMBER |  | Döviz kuru |
| `DEMAND_CLASS_CODE` | VARCHAR2 |  | Talep sınıfı |
| `EXPIRATION_DATE` | DATE |  | Son geçerlilik tarihi |
| `OPEN_FLAG` | VARCHAR2 |  | Açık mı? |
| `REQUEST_DATE` | DATE |  | İstek tarihi |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |
| `LAST_UPDATED_BY` | NUMBER |  | Son değiştiren kullanıcı |
| `LAST_UPDATE_DATE` | DATE |  | Son değişiklik tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ORDER_TYPE_ID` | [`OE_TRANSACTION_TYPES_ALL`](#oe_transaction_types_all) | TRANSACTION_TYPE_ID ile eşleşir |
| `SOLD_TO_ORG_ID` | [`HZ_CUST_ACCOUNTS`](06-musteri.md#hz_cust_accounts) | CUST_ACCOUNT_ID ile eşleşir |
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | ORGANIZATION_ID ile eşleşir |
| `TRANSACTIONAL_CURR_CODE` | [`FND_CURRENCIES`](21-kurulus.md#fnd_currencies) | CURRENCY_CODE ile eşleşir |
| `INVOICE_TO_ORG_ID` | [`HZ_CUST_SITE_USES_ALL`](06-musteri.md#hz_cust_site_uses_all) | SITE_USE_ID ile eşleşir |
| `SHIP_FROM_ORG_ID` | [`MTL_PARAMETERS`](13-stok-tanim.md#mtl_parameters) | ORGANIZATION_ID ile eşleşir |
| `SHIP_TO_ORG_ID` | [`HZ_CUST_SITE_USES_ALL`](06-musteri.md#hz_cust_site_uses_all) | SITE_USE_ID ile eşleşir |
| `SALESREP_ID` | [`JTF_RS_SALESREPS`](#jtf_rs_salesreps) | SALESREP_ID ile eşleşir |
| `PRICE_LIST_ID` | [`QP_LIST_HEADERS_B`](#qp_list_headers_b) | LIST_HEADER_ID ile eşleşir |
| `ORDER_SOURCE_ID` | [`OE_ORDER_SOURCES`](#oe_order_sources) | ORDER_SOURCE_ID ile eşleşir |

## OE_ORDER_LINES_ALL

Satış siparişi satırları

> Bütün faaliyet birimlerini birlikte tutar: `ORG_ID` süzgeci yazın.

> Sorgularda görülen, açıklaması yazılmayan alanlar: `BLANKET_LINE_NUMBER`, `BLANKET_NUMBER`, `CALCULATE_PRICE_FLAG`, `EXTENDED_PRICE`, `INTMED_SHIP_TO_ORG_ID`, `ITEM_IDENTIFIER_TYPE`, `LINE_CHARGES`, `ORDERED_ITEM_ID`, `OVERRIDE_ATP_DATE_CODE`, `RETURN_REASON_CODE`, `SHIPPABLE_FLAG`

**Birincil anahtar:** `LINE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LINE_ID` | NUMBER |  | Sipariş satırı kimliği |
| `HEADER_ID` | NUMBER |  | Sipariş kimliği |
| `LINE_NUMBER` | NUMBER |  | Satır no |
| `SHIPMENT_NUMBER` | NUMBER |  | Sevkiyat numarası |
| `OPTION_NUMBER` | NUMBER |  | Seçenek numarası |
| `UNIT_SELLING_PRICE` | NUMBER |  | Birim satış fiyatı |
| `COMPONENT_NUMBER` | NUMBER |  | Bileşen numarası |
| `SERVICE_NUMBER` | NUMBER |  | Hizmet numarası |
| `ORDERED_QUANTITY` | NUMBER |  | Sipariş miktarı |
| `SHIP_FROM_ORG_ID` | NUMBER |  | Çıkış organizasyonu |
| `INVENTORY_ITEM_ID` | NUMBER |  | Stok kimliği |
| `FLOW_STATUS_CODE` | VARCHAR2 |  | Satır durumu (ENTERED, BOOKED, AWAITING_SHIPPING, SHIPPED, CLOSED, CANCELLED) |
| `ORDER_QUANTITY_UOM` | VARCHAR2 |  | Sipariş birimi |
| `ORG_ID` | NUMBER |  | Faaliyet birimi (org_id) |
| `SCHEDULE_SHIP_DATE` | DATE |  | Planlanan sevk tarihi |
| `LINE_CATEGORY_CODE` | VARCHAR2 |  | Satır kategorisi (ORDER, RETURN) |
| `PROMISE_DATE` | DATE |  | Söz verilen tarih |
| `SHIPPED_QUANTITY` | NUMBER |  | Sevk edilen miktar |
| `ORDERED_ITEM` | VARCHAR2 |  | Sipariş edilen stok |
| `SOLD_TO_ORG_ID` | NUMBER |  | Satılan müşteri hesabı |
| `SOURCE_DOCUMENT_LINE_ID` | NUMBER |  | Kaynak belge satırı |
| `ORDER_SOURCE_ID` | NUMBER |  | Sipariş kaynağı |
| `REQUEST_DATE` | DATE |  | İstek tarihi |
| `SHIP_TO_ORG_ID` | NUMBER |  | Teslimat adresi (müşteri) |
| `ACTUAL_SHIPMENT_DATE` | DATE |  | Gerçek sevk tarihi |
| `CANCELLED_FLAG` | VARCHAR2 |  | İptal edildi mi? |
| `LINE_TYPE_ID` | NUMBER |  | Satır türü kimliği |
| `UNIT_LIST_PRICE` | NUMBER |  | Birim liste fiyatı |
| `CUST_PO_NUMBER` | VARCHAR2 |  | Müşteri sipariş numarası |
| `ITEM_TYPE_CODE` | VARCHAR2 |  | Satır türü (standart, set) |
| `OPEN_FLAG` | VARCHAR2 |  | Açık mı? |
| `SALESREP_ID` | NUMBER |  | Satış temsilcisi |
| `SCHEDULE_ARRIVAL_DATE` | DATE |  | Planlanan varış tarihi |
| `SHIP_SET_ID` | NUMBER |  | Sevkiyat kümesi |
| `TAX_VALUE` | NUMBER |  | Vergi matrah değeri |
| `CANCELLED_QUANTITY` | NUMBER |  | İptal edilen miktar |
| `FREIGHT_TERMS_CODE` | VARCHAR2 |  | Navlun koşulu |
| `ORIG_SYS_LINE_REF` | VARCHAR2 |  | Kaynak sistemdeki satır |
| `PROJECT_ID` | NUMBER |  | Proje |
| `SHIPPING_METHOD_CODE` | VARCHAR2 |  | Sevkiyat yöntemi kodu |
| `SPLIT_FROM_LINE_ID` | NUMBER |  | Bölündüğü satır |
| `TASK_ID` | NUMBER |  | Görev |
| `TAX_CODE` | VARCHAR2 |  | Vergi kodu |
| `FOB_POINT_CODE` | VARCHAR2 |  | FOB kodu |
| `INVOICE_TO_ORG_ID` | NUMBER |  | Fatura adresi (müşteri) |
| `ORIG_SYS_DOCUMENT_REF` | VARCHAR2 |  | Kaynak sistemdeki belge |
| `PAYMENT_TERM_ID` | NUMBER |  | Ödeme koşulu |
| `SOURCE_DOCUMENT_ID` | NUMBER |  | Kaynak belge |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |
| `LAST_UPDATED_BY` | NUMBER |  | Son değiştiren kullanıcı |
| `LAST_UPDATE_DATE` | DATE |  | Son değişiklik tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `HEADER_ID` | [`OE_ORDER_HEADERS_ALL`](#oe_order_headers_all) | HEADER_ID ile eşleşir |
| `SHIP_FROM_ORG_ID` | [`MTL_PARAMETERS`](13-stok-tanim.md#mtl_parameters) | ORGANIZATION_ID ile eşleşir |
| `INVENTORY_ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | INVENTORY_ITEM_ID ile eşleşir |
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | ORGANIZATION_ID ile eşleşir |
| `SOLD_TO_ORG_ID` | [`HZ_CUST_ACCOUNTS`](06-musteri.md#hz_cust_accounts) | CUST_ACCOUNT_ID ile eşleşir |
| `ORDER_SOURCE_ID` | [`OE_ORDER_SOURCES`](#oe_order_sources) | ORDER_SOURCE_ID ile eşleşir |
| `SHIP_TO_ORG_ID` | [`HZ_CUST_SITE_USES_ALL`](06-musteri.md#hz_cust_site_uses_all) | SITE_USE_ID ile eşleşir |
| `LINE_TYPE_ID` | [`OE_TRANSACTION_TYPES_ALL`](#oe_transaction_types_all) | TRANSACTION_TYPE_ID ile eşleşir |
| `SALESREP_ID` | [`JTF_RS_SALESREPS`](#jtf_rs_salesreps) | SALESREP_ID ile eşleşir |
| `PROJECT_ID` | [`PA_PROJECTS_ALL`](19-proje.md#pa_projects_all) | PROJECT_ID ile eşleşir |
| `TASK_ID` | [`PA_TASKS`](19-proje.md#pa_tasks) | TASK_ID ile eşleşir |
| `INVOICE_TO_ORG_ID` | [`HZ_CUST_SITE_USES_ALL`](06-musteri.md#hz_cust_site_uses_all) | SITE_USE_ID ile eşleşir |

## OE_TRANSACTION_TYPES_ALL

Sipariş ve satır türleri

> Bütün faaliyet birimlerini birlikte tutar: `ORG_ID` süzgeci yazın.

> Sorgularda görülen, açıklaması yazılmayan alanlar: `DEFAULT_INBOUND_LINE_TYPE_ID`, `DEFAULT_OUTBOUND_LINE_TYPE_ID`, `ENTRY_CREDIT_CHECK_RULE_ID`, `SHIPPING_CREDIT_CHECK_RULE_ID`

**Birincil anahtar:** `TRANSACTION_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `TRANSACTION_TYPE_ID` | NUMBER |  | Hareket türü kimliği |
| `CUST_TRX_TYPE_ID` | NUMBER |  | Fatura (işlem) türü |
| `END_DATE_ACTIVE` | DATE |  | Etkinliğin bitiş tarihi |
| `START_DATE_ACTIVE` | DATE |  | Etkinliğin başlangıç tarihi |
| `ORG_ID` | NUMBER |  | Faaliyet birimi (org_id) |
| `TRANSACTION_TYPE_CODE` | VARCHAR2 |  | Hareket türü kodu |
| `ORDER_CATEGORY_CODE` | VARCHAR2 |  | Sipariş kategorisi |
| `WAREHOUSE_ID` | NUMBER |  | Depo (organizasyon) |
| `COST_OF_GOODS_SOLD_ACCOUNT` | NUMBER |  | Satılan malın maliyeti hesabı |
| `CURRENCY_CODE` | VARCHAR2 |  | Para birimi |
| `ACCOUNTING_RULE_ID` | NUMBER |  | Muhasebe kuralı |
| `DEMAND_CLASS_CODE` | VARCHAR2 |  | Talep sınıfı |
| `FOB_POINT_CODE` | VARCHAR2 |  | FOB kodu |
| `FREIGHT_TERMS_CODE` | VARCHAR2 |  | Navlun koşulu |
| `INVOICING_RULE_ID` | NUMBER |  | Faturalama kuralı |
| `PRICE_LIST_ID` | NUMBER |  | Fiyat listesi (sipariş) |
| `SHIPMENT_PRIORITY_CODE` | VARCHAR2 |  | Sevkiyat önceliği |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |
| `LAST_UPDATE_DATE` | DATE |  | Son değişiklik tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CUST_TRX_TYPE_ID` | [`RA_CUST_TRX_TYPES_ALL`](05-alacaklar.md#ra_cust_trx_types_all) | CUST_TRX_TYPE_ID ile eşleşir |
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | ORGANIZATION_ID ile eşleşir |
| `WAREHOUSE_ID` | [`MTL_PARAMETERS`](13-stok-tanim.md#mtl_parameters) | ORGANIZATION_ID ile eşleşir |
| `COST_OF_GOODS_SOLD_ACCOUNT` | [`GL_CODE_COMBINATIONS`](01-genel-muhasebe.md#gl_code_combinations) | CODE_COMBINATION_ID ile eşleşir |
| `CURRENCY_CODE` | [`FND_CURRENCIES`](21-kurulus.md#fnd_currencies) | CURRENCY_CODE ile eşleşir |
| `PRICE_LIST_ID` | [`QP_LIST_HEADERS_B`](#qp_list_headers_b) | LIST_HEADER_ID ile eşleşir |

## OE_TRANSACTION_TYPES_TL

Sipariş ve satır türü adları

> Her dil için ayrı satır vardır: `LANGUAGE = USERENV('LANG')` süzgeci yazın.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `NAME` | VARCHAR2 |  | Ad |
| `TRANSACTION_TYPE_ID` | NUMBER |  | Hareket türü kimliği |
| `LANGUAGE` | VARCHAR2 |  | Dil |
| `DESCRIPTION` | VARCHAR2 |  | Açıklama |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `TRANSACTION_TYPE_ID` | [`OE_TRANSACTION_TYPES_ALL`](#oe_transaction_types_all) | TRANSACTION_TYPE_ID ile eşleşir |

## OE_ORDER_HOLDS_ALL

Siparişe konan engeller

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LINE_ID` | NUMBER |  | Satır kimliği |
| `RELEASED_FLAG` | VARCHAR2 |  | Serbest bırakıldı mı? |
| `HEADER_ID` | NUMBER |  | Başlık kimliği |
| `HOLD_SOURCE_ID` | NUMBER |  | Engel kaynağı |
| `HOLD_RELEASE_ID` | NUMBER |  | Engel kaldırma kaydı |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `LINE_ID` | [`OE_ORDER_LINES_ALL`](#oe_order_lines_all) | LINE_ID ile eşleşir |
| `HEADER_ID` | [`OE_ORDER_HEADERS_ALL`](#oe_order_headers_all) | HEADER_ID ile eşleşir |
| `HOLD_SOURCE_ID` | [`OE_HOLD_SOURCES_ALL`](#oe_hold_sources_all) | HOLD_SOURCE_ID ile eşleşir |
| `HOLD_RELEASE_ID` | [`OE_HOLD_RELEASES`](#oe_hold_releases) | HOLD_RELEASE_ID ile eşleşir |

## OE_HOLD_SOURCES_ALL

Sipariş engelinin kaynağı

> Bütün faaliyet birimlerini birlikte tutar: `ORG_ID` süzgeci yazın.

**Birincil anahtar:** `HOLD_SOURCE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `HOLD_SOURCE_ID` | NUMBER |  | Engel kaynağı |
| `HOLD_ID` | NUMBER |  | Engel |
| `HOLD_COMMENT` | VARCHAR2 |  | Engel açıklaması |
| `HOLD_ENTITY_CODE` | VARCHAR2 |  | Engelin türü (C müşteri, O sipariş, I stok) |
| `HOLD_UNTIL_DATE` | DATE |  | Engelin süresi |
| `HOLD_ENTITY_ID` | NUMBER |  | Engelin uygulandığı kayıt * |
| `HOLD_RELEASE_ID` | NUMBER |  | Engel kaldırma kaydı * |
| `RELEASED_FLAG` | VARCHAR2 |  | Serbest bırakıldı mı? * |
| `ORG_ID` | NUMBER |  | Faaliyet birimi (org_id) * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `HOLD_ID` | [`OE_HOLD_DEFINITIONS`](#oe_hold_definitions) | HOLD_ID ile eşleşir |
| `HOLD_RELEASE_ID` | [`OE_HOLD_RELEASES`](#oe_hold_releases) | HOLD_RELEASE_ID ile eşleşir |
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | ORGANIZATION_ID ile eşleşir |

## OE_HOLD_DEFINITIONS

Sipariş engeli tanımları

**Birincil anahtar:** `HOLD_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `HOLD_ID` | NUMBER |  | Engel |
| `NAME` | VARCHAR2 |  | Ad |
| `TYPE_CODE` | VARCHAR2 |  | Tür kodu |
| `DESCRIPTION` | VARCHAR2 |  | Açıklama |
| `PROGRESS_WF_ON_RELEASE_FLAG` | VARCHAR2 |  | Engel kalkınca iş akışı ilerlesin mi? |

## OE_HOLD_RELEASES

Engelin kaldırılma bilgisi

**Birincil anahtar:** `HOLD_RELEASE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `HOLD_RELEASE_ID` | NUMBER |  | Engel kaldırma kaydı * |
| `RELEASE_COMMENT` | VARCHAR2 |  | Kaldırma açıklaması |
| `RELEASE_REASON_CODE` | VARCHAR2 |  | Kaldırma nedeni |
| `HOLD_SOURCE_ID` | NUMBER |  | Engel kaynağı * |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `HOLD_SOURCE_ID` | [`OE_HOLD_SOURCES_ALL`](#oe_hold_sources_all) | HOLD_SOURCE_ID ile eşleşir |

## OE_PRICE_ADJUSTMENTS

Siparişe uygulanan fiyat düzeltmeleri

> Sorgularda görülen, açıklaması yazılmayan alanlar: `PRICE_ADJUSTMENT_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LINE_ID` | NUMBER |  | Satır kimliği |
| `APPLIED_FLAG` | VARCHAR2 |  | Uygulandı mı? |
| `ARITHMETIC_OPERATOR` | VARCHAR2 |  | İşlem türü (yüzde, tutar) |
| `LIST_LINE_TYPE_CODE` | VARCHAR2 |  | Fiyat satırı türü |
| `OPERAND` | NUMBER |  | İndirim veya fiyat değeri |
| `ADJUSTED_AMOUNT` | NUMBER |  | Düzeltilmiş tutar |
| `CREDIT_OR_CHARGE_FLAG` | VARCHAR2 |  | Alacak mı masraf mı? |
| `HEADER_ID` | NUMBER |  | Başlık kimliği |
| `LIST_HEADER_ID` | NUMBER |  | Fiyat listesi |
| `LIST_LINE_NO` | VARCHAR2 |  | Fiyat satırı numarası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `LINE_ID` | [`OE_ORDER_LINES_ALL`](#oe_order_lines_all) | LINE_ID ile eşleşir |
| `HEADER_ID` | [`OE_ORDER_HEADERS_ALL`](#oe_order_headers_all) | HEADER_ID ile eşleşir |
| `LIST_HEADER_ID` | [`QP_LIST_HEADERS_B`](#qp_list_headers_b) | LIST_HEADER_ID ile eşleşir |

## OE_ORDER_SOURCES

Sipariş kaynakları

**Birincil anahtar:** `ORDER_SOURCE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ORDER_SOURCE_ID` | NUMBER |  | Sipariş kaynağı |
| `NAME` | VARCHAR2 |  | Ad |
| `DESCRIPTION` | VARCHAR2 |  | Açıklama * |
| `ENABLED_FLAG` | VARCHAR2 |  | Etkin işareti * |

## OE_HEADERS_IFACE_ALL

Sipariş aktarım başlıkları (OM)

> Bütün faaliyet birimlerini birlikte tutar: `ORG_ID` süzgeci yazın.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ORDER_SOURCE_ID` | NUMBER |  | Sipariş kaynağı * |
| `ORIG_SYS_DOCUMENT_REF` | VARCHAR2 |  | Kaynak sistemdeki belge * |
| `ORG_ID` | NUMBER |  | Faaliyet birimi (org_id) * |
| `ORDER_TYPE_ID` | NUMBER |  | Sipariş türü kimliği * |
| `ORDERED_DATE` | DATE |  | Sipariş tarihi * |
| `SOLD_TO_ORG_ID` | NUMBER |  | Satılan müşteri hesabı * |
| `SHIP_TO_ORG_ID` | NUMBER |  | Teslimat adresi (müşteri) * |
| `INVOICE_TO_ORG_ID` | NUMBER |  | Fatura adresi (müşteri) * |
| `CUSTOMER_PO_NUMBER` | VARCHAR2 |  | Müşterinin sipariş numarası (aktarım) * |
| `PRICE_LIST_ID` | NUMBER |  | Fiyat listesi (sipariş) * |
| `TRANSACTIONAL_CURR_CODE` | VARCHAR2 |  | İşlem para birimi * |
| `BOOKED_FLAG` | VARCHAR2 |  | Kesinleşti mi (booked)? * |
| `OPERATION_CODE` | VARCHAR2 |  | Operasyon kodu * |
| `ERROR_FLAG` | VARCHAR2 |  | Hatalı mı? * |
| `REQUEST_ID` | NUMBER |  | Eşzamanlı istek * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ORDER_SOURCE_ID` | [`OE_ORDER_SOURCES`](#oe_order_sources) | ORDER_SOURCE_ID ile eşleşir |
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | ORGANIZATION_ID ile eşleşir |
| `ORDER_TYPE_ID` | [`OE_TRANSACTION_TYPES_ALL`](#oe_transaction_types_all) | TRANSACTION_TYPE_ID ile eşleşir |
| `SOLD_TO_ORG_ID` | [`HZ_CUST_ACCOUNTS`](06-musteri.md#hz_cust_accounts) | CUST_ACCOUNT_ID ile eşleşir |
| `SHIP_TO_ORG_ID` | [`HZ_CUST_SITE_USES_ALL`](06-musteri.md#hz_cust_site_uses_all) | SITE_USE_ID ile eşleşir |
| `INVOICE_TO_ORG_ID` | [`HZ_CUST_SITE_USES_ALL`](06-musteri.md#hz_cust_site_uses_all) | SITE_USE_ID ile eşleşir |
| `PRICE_LIST_ID` | [`QP_LIST_HEADERS_B`](#qp_list_headers_b) | LIST_HEADER_ID ile eşleşir |
| `TRANSACTIONAL_CURR_CODE` | [`FND_CURRENCIES`](21-kurulus.md#fnd_currencies) | CURRENCY_CODE ile eşleşir |

## OE_LINES_IFACE_ALL

Sipariş aktarım satırları (OM)

> Bütün faaliyet birimlerini birlikte tutar: `ORG_ID` süzgeci yazın.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ORDER_SOURCE_ID` | NUMBER |  | Sipariş kaynağı * |
| `ORIG_SYS_DOCUMENT_REF` | VARCHAR2 |  | Kaynak sistemdeki belge * |
| `ORIG_SYS_LINE_REF` | VARCHAR2 |  | Kaynak sistemdeki satır * |
| `INVENTORY_ITEM_ID` | NUMBER |  | Stok kimliği * |
| `ORDERED_QUANTITY` | NUMBER |  | Sipariş miktarı * |
| `ORDER_QUANTITY_UOM` | VARCHAR2 |  | Sipariş birimi * |
| `UNIT_LIST_PRICE` | NUMBER |  | Birim liste fiyatı * |
| `UNIT_SELLING_PRICE` | NUMBER |  | Birim satış fiyatı * |
| `LINE_TYPE_ID` | NUMBER |  | Satır türü kimliği * |
| `SCHEDULE_SHIP_DATE` | DATE |  | Planlanan sevk tarihi * |
| `REQUEST_DATE` | DATE |  | İstek tarihi * |
| `SHIP_FROM_ORG_ID` | NUMBER |  | Çıkış organizasyonu * |
| `OPERATION_CODE` | VARCHAR2 |  | Operasyon kodu * |
| `ERROR_FLAG` | VARCHAR2 |  | Hatalı mı? * |
| `ORG_ID` | NUMBER |  | Faaliyet birimi (org_id) * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ORDER_SOURCE_ID` | [`OE_ORDER_SOURCES`](#oe_order_sources) | ORDER_SOURCE_ID ile eşleşir |
| `INVENTORY_ITEM_ID` | [`MTL_SYSTEM_ITEMS_B`](13-stok-tanim.md#mtl_system_items_b) | INVENTORY_ITEM_ID ile eşleşir |
| `LINE_TYPE_ID` | [`OE_TRANSACTION_TYPES_ALL`](#oe_transaction_types_all) | TRANSACTION_TYPE_ID ile eşleşir |
| `SHIP_FROM_ORG_ID` | [`MTL_PARAMETERS`](13-stok-tanim.md#mtl_parameters) | ORGANIZATION_ID ile eşleşir |
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | ORGANIZATION_ID ile eşleşir |

## OE_SETS

Sevkiyat ve varış kümeleri

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SET_ID` | NUMBER |  | Küme |
| `SET_NAME` | VARCHAR2 |  | Küme adı |
| `SET_TYPE` | VARCHAR2 |  | Küme türü * |
| `SET_STATUS` | VARCHAR2 |  | Küme durumu * |
| `HEADER_ID` | NUMBER |  | Başlık kimliği * |
| `SCHEDULE_SHIP_DATE` | DATE |  | Planlanan sevk tarihi * |
| `SHIP_FROM_ORG_ID` | NUMBER |  | Çıkış organizasyonu * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `SHIP_FROM_ORG_ID` | [`MTL_PARAMETERS`](13-stok-tanim.md#mtl_parameters) | ORGANIZATION_ID ile eşleşir |

## OE_LOOKUPS

Sipariş kod listeleri

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOOKUP_CODE` | VARCHAR2 |  | Kod * |
| `LOOKUP_TYPE` | VARCHAR2 |  | Kod listesi türü * |
| `MEANING` | VARCHAR2 |  | Anlamı * |
| `DESCRIPTION` | VARCHAR2 |  | Açıklama * |
| `ENABLED_FLAG` | VARCHAR2 |  | Etkin işareti * |

## JTF_RS_SALESREPS

Satış temsilcileri

**Birincil anahtar:** `SALESREP_ID`, `ORG_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SALESREP_ID` | NUMBER |  | Satış temsilcisi |
| `ORG_ID` | NUMBER |  | Faaliyet birimi (org_id) |
| `RESOURCE_ID` | NUMBER |  | Kaynak kişi (CRM) |
| `NAME` | VARCHAR2 |  | Ad |
| `SALESREP_NUMBER` | VARCHAR2 |  | Satış temsilcisi numarası |
| `END_DATE_ACTIVE` | DATE |  | Etkinliğin bitiş tarihi |
| `GL_ID_REC` | NUMBER |  | Alacak hesabı |
| `GL_ID_REV` | NUMBER |  | Gelir hesabı |
| `START_DATE_ACTIVE` | DATE |  | Etkinliğin başlangıç tarihi |
| `STATUS` | VARCHAR2 |  | Durum (A etkin, I pasif) |
| `SET_OF_BOOKS_ID` | NUMBER |  | Defter kimliği (11i, SOB) * |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | ORGANIZATION_ID ile eşleşir |
| `RESOURCE_ID` | [`JTF_RS_RESOURCE_EXTNS`](#jtf_rs_resource_extns) | RESOURCE_ID ile eşleşir |
| `GL_ID_REC` | [`GL_CODE_COMBINATIONS`](01-genel-muhasebe.md#gl_code_combinations) | CODE_COMBINATION_ID ile eşleşir |
| `GL_ID_REV` | [`GL_CODE_COMBINATIONS`](01-genel-muhasebe.md#gl_code_combinations) | CODE_COMBINATION_ID ile eşleşir |
| `SET_OF_BOOKS_ID` | [`GL_LEDGERS`](01-genel-muhasebe.md#gl_ledgers) | LEDGER_ID ile eşleşir |

## JTF_RS_RESOURCE_EXTNS

Kaynak kişiler (CRM)

**Birincil anahtar:** `RESOURCE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `RESOURCE_ID` | NUMBER |  | Kaynak kişi (CRM) * |
| `SOURCE_NAME` | VARCHAR2 |  | Kaynak kişinin adı * |
| `CATEGORY` | VARCHAR2 |  | Kişi türü (EMPLOYEE, PARTNER gibi) * |
| `RESOURCE_NUMBER` | VARCHAR2 |  | Kaynak kişi numarası * |
| `SOURCE_ID` | NUMBER |  | Kaynak kayıt * |
| `SOURCE_EMAIL` | VARCHAR2 |  | E-posta (kaynak kişi) * |
| `USER_ID` | NUMBER |  | Kullanıcı kimliği * |
| `USER_NAME` | VARCHAR2 |  | Kullanıcı adı * |
| `START_DATE_ACTIVE` | DATE |  | Etkinliğin başlangıç tarihi * |
| `END_DATE_ACTIVE` | DATE |  | Etkinliğin bitiş tarihi * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `USER_ID` | [`FND_USER`](22-sistem.md#fnd_user) | USER_ID ile eşleşir |

## QP_LIST_HEADERS_B

Fiyat listeleri ve kampanyalar

**Birincil anahtar:** `LIST_HEADER_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LIST_HEADER_ID` | NUMBER |  | Fiyat listesi |
| `LIST_TYPE_CODE` | VARCHAR2 |  | Liste türü (PRL fiyat listesi, DLT indirim, PRO promosyon) * |
| `CURRENCY_CODE` | VARCHAR2 |  | Para birimi * |
| `START_DATE_ACTIVE` | DATE |  | Etkinliğin başlangıç tarihi * |
| `END_DATE_ACTIVE` | DATE |  | Etkinliğin bitiş tarihi * |
| `ACTIVE_FLAG` | VARCHAR2 |  | Etkin mi? * |
| `AUTOMATIC_FLAG` | VARCHAR2 |  | Kendiliğinden uygulansın mı? * |
| `ORIG_ORG_ID` | NUMBER |  | Kaydı oluşturan faaliyet birimi * |
| `ROUNDING_FACTOR` | NUMBER |  | Yuvarlama basamağı * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CURRENCY_CODE` | [`FND_CURRENCIES`](21-kurulus.md#fnd_currencies) | CURRENCY_CODE ile eşleşir |

## QP_LIST_HEADERS_TL

Fiyat listesi adları

> Her dil için ayrı satır vardır: `LANGUAGE = USERENV('LANG')` süzgeci yazın.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LIST_HEADER_ID` | NUMBER |  | Fiyat listesi |
| `NAME` | VARCHAR2 |  | Ad |
| `LANGUAGE` | VARCHAR2 |  | Dil |
| `DESCRIPTION` | VARCHAR2 |  | Açıklama |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `LIST_HEADER_ID` | [`QP_LIST_HEADERS_B`](#qp_list_headers_b) | LIST_HEADER_ID ile eşleşir |

## QP_LIST_LINES

Fiyat listesi satırları

**Birincil anahtar:** `LIST_LINE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LIST_LINE_ID` | NUMBER |  | Fiyat listesi satırı |
| `LIST_LINE_TYPE_CODE` | VARCHAR2 |  | Fiyat satırı türü |
| `OPERAND` | NUMBER |  | İndirim veya fiyat değeri |
| `LIST_HEADER_ID` | NUMBER |  | Fiyat listesi |
| `LIST_LINE_NO` | VARCHAR2 |  | Fiyat satırı numarası |
| `START_DATE_ACTIVE` | DATE |  | Etkinliğin başlangıç tarihi * |
| `END_DATE_ACTIVE` | DATE |  | Etkinliğin bitiş tarihi * |
| `ARITHMETIC_OPERATOR` | VARCHAR2 |  | İşlem türü (yüzde, tutar) * |
| `LIST_PRICE` | NUMBER |  | Listedeki fiyat * |
| `MODIFIER_LEVEL_CODE` | VARCHAR2 |  | Uygulama düzeyi (sipariş, satır) * |
| `AUTOMATIC_FLAG` | VARCHAR2 |  | Kendiliğinden uygulansın mı? * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `LIST_HEADER_ID` | [`QP_LIST_HEADERS_B`](#qp_list_headers_b) | LIST_HEADER_ID ile eşleşir |

## QP_PRICING_ATTRIBUTES

Fiyat satırının ürün ve koşulları

> Sorgularda görülen, açıklaması yazılmayan alanlar: `ORIG_SYS_PRICING_ATTR_REF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `COMPARISON_OPERATOR_CODE` | VARCHAR2 |  | Karşılaştırma işleci |
| `PRICING_ATTRIBUTE` | VARCHAR2 |  | Fiyat niteliği |
| `PRICING_ATTRIBUTE_CONTEXT` | VARCHAR2 |  | Fiyat niteliği bağlamı |
| `PRICING_ATTR_VALUE_FROM` | VARCHAR2 |  | Fiyat niteliği alt değeri |
| `PRICING_ATTR_VALUE_TO` | VARCHAR2 |  | Fiyat niteliği üst değeri |
| `PRICING_ATTRIBUTE_ID` | NUMBER |  | Fiyat niteliği kaydı |
| `PRODUCT_ATTRIBUTE` | VARCHAR2 |  | Ürün niteliği (stok, kategori) |
| `PRODUCT_ATTRIBUTE_CONTEXT` | VARCHAR2 |  | Ürün niteliği bağlamı |
| `PRODUCT_ATTR_VALUE` | VARCHAR2 |  | Ürün değeri (stok kimliği gibi) |

## QP_QUALIFIERS

Fiyat listesinin geçerlilik koşulları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `QUALIFIER_ID` | NUMBER |  | Koşul kaydı * |
| `LIST_HEADER_ID` | NUMBER |  | Fiyat listesi * |
| `LIST_LINE_ID` | NUMBER |  | Fiyat listesi satırı * |
| `QUALIFIER_CONTEXT` | VARCHAR2 |  | Koşul bağlamı * |
| `QUALIFIER_ATTRIBUTE` | VARCHAR2 |  | Koşul niteliği * |
| `QUALIFIER_ATTR_VALUE` | VARCHAR2 |  | Koşul değeri * |
| `COMPARISON_OPERATOR_CODE` | VARCHAR2 |  | Karşılaştırma işleci * |
| `QUALIFIER_GROUPING_NO` | NUMBER |  | Koşul grubu * |
| `EXCLUDER_FLAG` | VARCHAR2 |  | Hariç tutan koşul mu? * |
| `START_DATE_ACTIVE` | DATE |  | Etkinliğin başlangıç tarihi * |
| `END_DATE_ACTIVE` | DATE |  | Etkinliğin bitiş tarihi * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `LIST_HEADER_ID` | [`QP_LIST_HEADERS_B`](#qp_list_headers_b) | LIST_HEADER_ID ile eşleşir |
| `LIST_LINE_ID` | [`QP_LIST_LINES`](#qp_list_lines) | LIST_LINE_ID ile eşleşir |
