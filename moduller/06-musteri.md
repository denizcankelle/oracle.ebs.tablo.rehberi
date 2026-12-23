# Müşteri ve Taraflar (TCA) Modülü

[← Ana sayfa](../README.md) · 19 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`HZ_PARTIES`](#hz_parties) | Taraflar: kuruluş ve kişiler | 35 |
| [`HZ_CUST_ACCOUNTS`](#hz_cust_accounts) | Müşteri hesapları | 12 |
| [`HZ_CUST_ACCT_SITES_ALL`](#hz_cust_acct_sites_all) | Müşteri hesabının adresleri | 11 |
| [`HZ_CUST_SITE_USES_ALL`](#hz_cust_site_uses_all) | Müşteri adresinin kullanım amaçları (fatura, teslimat) | 32 |
| [`HZ_PARTY_SITES`](#hz_party_sites) | Tarafın adresleri | 11 |
| [`HZ_PARTY_SITE_USES`](#hz_party_site_uses) | Taraf adresinin kullanım amaçları | 5 |
| [`HZ_LOCATIONS`](#hz_locations) | Adres bilgileri | 13 |
| [`HZ_CONTACT_POINTS`](#hz_contact_points) | Telefon, e-posta ve web adresleri | 9 |
| [`HZ_RELATIONSHIPS`](#hz_relationships) | Taraflar arası ilişkiler | 12 |
| [`HZ_ORG_CONTACTS`](#hz_org_contacts) | Kuruluşun ilgili kişileri | 6 |
| [`HZ_CUST_ACCOUNT_ROLES`](#hz_cust_account_roles) | Müşteri hesabının ilgili kişileri | 8 |
| [`HZ_CUSTOMER_PROFILES`](#hz_customer_profiles) | Müşteri profilleri (kredi, tahsilat) | 14 |
| [`HZ_CUST_PROFILE_CLASSES`](#hz_cust_profile_classes) | Müşteri profil sınıfları | 7 |
| [`HZ_CUST_PROFILE_AMTS`](#hz_cust_profile_amts) | Para birimi bazında kredi limitleri | 8 |
| [`HZ_ORGANIZATION_PROFILES`](#hz_organization_profiles) | Kuruluş profilleri | 7 |
| [`HZ_PERSON_PROFILES`](#hz_person_profiles) | Kişi profilleri | 9 |
| [`HZ_CUST_ACCT_RELATE_ALL`](#hz_cust_acct_relate_all) | Müşteri hesapları arası ilişkiler | 9 |
| [`HZ_CODE_ASSIGNMENTS`](#hz_code_assignments) | Tarafların sınıf kodları | 6 |
| [`AR_CUSTOMERS`](#ar_customers) | Müşteri özet görünümü | 7 |

## HZ_PARTIES

Taraflar: kuruluş ve kişiler

> Sorgularda görülen, açıklaması yazılmayan alanlar: `CATEGORY_CODE`, `CUSTOMER_KEY`, `PERSON_NAME_SUFFIX`, `PRIMARY_PHONE_CONTACT_PT_ID`, `PRIMARY_PHONE_COUNTRY_CODE`, `PRIMARY_PHONE_PURPOSE`, `SALUTATION`, `SIC_CODE`

**Birincil anahtar:** `PARTY_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PARTY_ID` | NUMBER |  | Taraf |
| `PARTY_NAME` | VARCHAR2 |  | Taraf adı |
| `PARTY_NUMBER` | VARCHAR2 |  | Taraf numarası |
| `PARTY_TYPE` | VARCHAR2 |  | Taraf türü |
| `ADDRESS1` | VARCHAR2 |  | Adres satırı 1 |
| `ADDRESS2` | VARCHAR2 |  | Adres satırı 2 |
| `JGZZ_FISCAL_CODE` | VARCHAR2 |  | Mali kimlik numarası |
| `PERSON_LAST_NAME` | VARCHAR2 |  | Kişinin soyadı |
| `ADDRESS3` | VARCHAR2 |  | Adres satırı 3 |
| `PERSON_FIRST_NAME` | VARCHAR2 |  | Kişinin adı |
| `CITY` | VARCHAR2 |  | Şehir |
| `COUNTRY` | VARCHAR2 |  | Ülke |
| `PERSON_MIDDLE_NAME` | VARCHAR2 |  | Kişinin ikinci adı |
| `STATUS` | VARCHAR2 |  | Durum (A etkin, I pasif) |
| `EMAIL_ADDRESS` | VARCHAR2 |  | E-posta adresi |
| `TAX_REFERENCE` | VARCHAR2 |  | Vergi referans numarası |
| `KNOWN_AS` | VARCHAR2 |  | Bilinen adı |
| `PRIMARY_PHONE_AREA_CODE` | VARCHAR2 |  | Birincil telefon alan kodu |
| `PRIMARY_PHONE_NUMBER` | VARCHAR2 |  | Birincil telefon numarası |
| `URL` | VARCHAR2 |  | Web adresi |
| `DUNS_NUMBER_C` | VARCHAR2 |  | DUNS numarası |
| `PERSON_PRE_NAME_ADJUNCT` | VARCHAR2 |  | Hitap (ön ek) |
| `PERSON_TITLE` | VARCHAR2 |  | Kişinin unvanı |
| `POSTAL_CODE` | VARCHAR2 |  | Posta kodu |
| `ADDRESS4` | VARCHAR2 |  | Adres satırı 4 |
| `ATTRIBUTE_CATEGORY` | VARCHAR2 |  | Açıklayıcı alan bağlamı |
| `ORGANIZATION_NAME_PHONETIC` | VARCHAR2 |  | Kuruluşun diğer adı |
| `PRIMARY_PHONE_EXTENSION` | VARCHAR2 |  | Birincil telefon dahilisi |
| `PRIMARY_PHONE_LINE_TYPE` | VARCHAR2 |  | Birincil telefon türü |
| `PROVINCE` | VARCHAR2 |  | İl veya eyalet (kod) |
| `STATE` | VARCHAR2 |  | İl veya eyalet adı |
| `ORIG_SYSTEM_REFERENCE` | VARCHAR2 |  | Kaynak sistem referansı * |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |
| `LAST_UPDATE_DATE` | DATE |  | Son değişiklik tarihi |

## HZ_CUST_ACCOUNTS

Müşteri hesapları

> Sorgularda görülen, açıklaması yazılmayan alanlar: `CREATED_BY_MODULE`, `SALES_CHANNEL_CODE`

**Birincil anahtar:** `CUST_ACCOUNT_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CUST_ACCOUNT_ID` | NUMBER |  | Müşteri hesabı |
| `PARTY_ID` | NUMBER |  | Taraf |
| `ACCOUNT_NUMBER` | VARCHAR2 |  | Hesap numarası |
| `ACCOUNT_NAME` | VARCHAR2 |  | Hesap adı |
| `CUSTOMER_CLASS_CODE` | VARCHAR2 |  | Müşteri sınıfı |
| `STATUS` | VARCHAR2 |  | Durum (A etkin, I pasif) |
| `PRICE_LIST_ID` | NUMBER |  | Fiyat listesi (sipariş) |
| `TAX_HEADER_LEVEL_FLAG` | VARCHAR2 |  | Vergi başlıkta mı hesaplanır? |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |
| `LAST_UPDATED_BY` | NUMBER |  | Son değiştiren kullanıcı |
| `LAST_UPDATE_DATE` | DATE |  | Son değişiklik tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PARTY_ID` | [`HZ_PARTIES`](#hz_parties) | PARTY_ID ile eşleşir |
| `PRICE_LIST_ID` | [`QP_LIST_HEADERS_B`](11-siparis.md#qp_list_headers_b) | LIST_HEADER_ID ile eşleşir |

## HZ_CUST_ACCT_SITES_ALL

Müşteri hesabının adresleri

> Bütün faaliyet birimlerini birlikte tutar: `ORG_ID` süzgeci yazın.

> Sorgularda görülen, açıklaması yazılmayan alanlar: `ECE_TP_LOCATION_CODE`

**Birincil anahtar:** `CUST_ACCT_SITE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CUST_ACCT_SITE_ID` | NUMBER |  | Müşteri adresi |
| `PARTY_SITE_ID` | NUMBER |  | Tarafın adresi |
| `CUST_ACCOUNT_ID` | NUMBER |  | Müşteri hesabı |
| `ORG_ID` | NUMBER |  | Faaliyet birimi (org_id) |
| `STATUS` | VARCHAR2 |  | Durum (A etkin, I pasif) |
| `ORIG_SYSTEM_REFERENCE` | VARCHAR2 |  | Kaynak sistem referansı |
| `BILL_TO_FLAG` | VARCHAR2 |  | Fatura adresi mi? |
| `SHIP_TO_FLAG` | VARCHAR2 |  | Teslimat adresi mi? |
| `TERRITORY_ID` | NUMBER |  | Satış bölgesi |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |
| `LAST_UPDATE_DATE` | DATE |  | Son değişiklik tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PARTY_SITE_ID` | [`HZ_PARTY_SITES`](#hz_party_sites) | PARTY_SITE_ID ile eşleşir |
| `CUST_ACCOUNT_ID` | [`HZ_CUST_ACCOUNTS`](#hz_cust_accounts) | CUST_ACCOUNT_ID ile eşleşir |
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | ORGANIZATION_ID ile eşleşir |

## HZ_CUST_SITE_USES_ALL

Müşteri adresinin kullanım amaçları (fatura, teslimat)

> Bütün faaliyet birimlerini birlikte tutar: `ORG_ID` süzgeci yazın.

> Sorgularda görülen, açıklaması yazılmayan alanlar: `FREIGHT_TERM`, `SHIP_SETS_INCLUDE_LINES_FLAG`, `TAX_ROUNDING_RULE`

**Birincil anahtar:** `SITE_USE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SITE_USE_ID` | NUMBER |  | Adres kullanımı |
| `CUST_ACCT_SITE_ID` | NUMBER |  | Müşteri adresi |
| `LOCATION` | VARCHAR2 |  | Yer |
| `SITE_USE_CODE` | VARCHAR2 |  | Adres kullanım amacı (BILL_TO, SHIP_TO) |
| `STATUS` | VARCHAR2 |  | Durum (A etkin, I pasif) |
| `TAX_REFERENCE` | VARCHAR2 |  | Vergi referans numarası |
| `ORG_ID` | NUMBER |  | Faaliyet birimi (org_id) |
| `PRICE_LIST_ID` | NUMBER |  | Fiyat listesi (sipariş) |
| `TERRITORY_ID` | NUMBER |  | Satış bölgesi |
| `PRIMARY_FLAG` | VARCHAR2 |  | Birincil mi? |
| `GL_ID_REC` | NUMBER |  | Alacak hesabı |
| `PAYMENT_TERM_ID` | NUMBER |  | Ödeme koşulu |
| `PRIMARY_SALESREP_ID` | NUMBER |  | Birincil satış temsilcisi |
| `TAX_CODE` | VARCHAR2 |  | Vergi kodu |
| `BILL_TO_SITE_USE_ID` | NUMBER |  | Fatura adresi kullanımı |
| `GL_ID_REV` | NUMBER |  | Gelir hesabı |
| `ORDER_TYPE_ID` | NUMBER |  | Sipariş türü kimliği |
| `TAX_HEADER_LEVEL_FLAG` | VARCHAR2 |  | Vergi başlıkta mı hesaplanır? |
| `WAREHOUSE_ID` | NUMBER |  | Depo (organizasyon) |
| `DEMAND_CLASS_CODE` | VARCHAR2 |  | Talep sınıfı |
| `FOB_POINT` | VARCHAR2 |  | FOB noktası |
| `GL_ID_CLEARING` | NUMBER |  | Geçici hesap |
| `GL_ID_FREIGHT` | NUMBER |  | Navlun hesabı |
| `GL_ID_TAX` | NUMBER |  | Vergi hesabı |
| `GL_ID_UNBILLED` | NUMBER |  | Faturalanmamış alacak hesabı |
| `GL_ID_UNEARNED` | NUMBER |  | Kazanılmamış gelir hesabı |
| `ORIG_SYSTEM_REFERENCE` | VARCHAR2 |  | Kaynak sistem referansı |
| `SHIP_VIA` | VARCHAR2 |  | Sevk eden |
| `REQUEST_ID` | NUMBER |  | Eşzamanlı istek * |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |
| `LAST_UPDATE_DATE` | DATE |  | Son değişiklik tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CUST_ACCT_SITE_ID` | [`HZ_CUST_ACCT_SITES_ALL`](#hz_cust_acct_sites_all) | CUST_ACCT_SITE_ID ile eşleşir |
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | ORGANIZATION_ID ile eşleşir |
| `PRICE_LIST_ID` | [`QP_LIST_HEADERS_B`](11-siparis.md#qp_list_headers_b) | LIST_HEADER_ID ile eşleşir |
| `GL_ID_REC` | [`GL_CODE_COMBINATIONS`](01-genel-muhasebe.md#gl_code_combinations) | CODE_COMBINATION_ID ile eşleşir |
| `PRIMARY_SALESREP_ID` | [`JTF_RS_SALESREPS`](11-siparis.md#jtf_rs_salesreps) | SALESREP_ID ile eşleşir |
| `BILL_TO_SITE_USE_ID` | [`HZ_CUST_SITE_USES_ALL`](#hz_cust_site_uses_all) | SITE_USE_ID ile eşleşir (aynı tablo) |
| `GL_ID_REV` | [`GL_CODE_COMBINATIONS`](01-genel-muhasebe.md#gl_code_combinations) | CODE_COMBINATION_ID ile eşleşir |
| `ORDER_TYPE_ID` | [`OE_TRANSACTION_TYPES_ALL`](11-siparis.md#oe_transaction_types_all) | TRANSACTION_TYPE_ID ile eşleşir |
| `WAREHOUSE_ID` | [`MTL_PARAMETERS`](13-stok-tanim.md#mtl_parameters) | ORGANIZATION_ID ile eşleşir |

## HZ_PARTY_SITES

Tarafın adresleri

> Sorgularda görülen, açıklaması yazılmayan alanlar: `ADDRESSEE`, `IDENTIFYING_ADDRESS_FLAG`, `MAILSTOP`

**Birincil anahtar:** `PARTY_SITE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PARTY_SITE_ID` | NUMBER |  | Tarafın adresi |
| `LOCATION_ID` | NUMBER |  | Yer kimliği |
| `PARTY_ID` | NUMBER |  | Taraf |
| `PARTY_SITE_NAME` | VARCHAR2 |  | Taraf adresi adı |
| `PARTY_SITE_NUMBER` | VARCHAR2 |  | Taraf adresi numarası |
| `STATUS` | VARCHAR2 |  | Durum (A etkin, I pasif) |
| `ATTRIBUTE_CATEGORY` | VARCHAR2 |  | Açıklayıcı alan bağlamı |
| `END_DATE_ACTIVE` | DATE |  | Etkinliğin bitiş tarihi * |
| `START_DATE_ACTIVE` | DATE |  | Etkinliğin başlangıç tarihi * |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |
| `LAST_UPDATE_DATE` | DATE |  | Son değişiklik tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `LOCATION_ID` | [`HZ_LOCATIONS`](#hz_locations) | LOCATION_ID ile eşleşir |
| `PARTY_ID` | [`HZ_PARTIES`](#hz_parties) | PARTY_ID ile eşleşir |

## HZ_PARTY_SITE_USES

Taraf adresinin kullanım amaçları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SITE_USE_TYPE` | VARCHAR2 |  | Adres kullanım türü |
| `PARTY_SITE_ID` | NUMBER |  | Tarafın adresi |
| `PARTY_SITE_USE_ID` | NUMBER |  | Taraf adresi kullanımı |
| `STATUS` | VARCHAR2 |  | Durum (A etkin, I pasif) |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PARTY_SITE_ID` | [`HZ_PARTY_SITES`](#hz_party_sites) | PARTY_SITE_ID ile eşleşir |

## HZ_LOCATIONS

Adres bilgileri

> Sorgularda görülen, açıklaması yazılmayan alanlar: `POSTAL_PLUS4_CODE`

**Birincil anahtar:** `LOCATION_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOCATION_ID` | NUMBER |  | Yer kimliği |
| `ADDRESS1` | VARCHAR2 |  | Adres satırı 1 |
| `CITY` | VARCHAR2 |  | Şehir |
| `ADDRESS2` | VARCHAR2 |  | Adres satırı 2 |
| `ADDRESS3` | VARCHAR2 |  | Adres satırı 3 |
| `ADDRESS4` | VARCHAR2 |  | Adres satırı 4 |
| `COUNTRY` | VARCHAR2 |  | Ülke |
| `POSTAL_CODE` | VARCHAR2 |  | Posta kodu |
| `STATE` | VARCHAR2 |  | İl veya eyalet adı |
| `COUNTY` | VARCHAR2 |  | İlçe |
| `PROVINCE` | VARCHAR2 |  | İl veya eyalet (kod) |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |
| `LAST_UPDATE_DATE` | DATE |  | Son değişiklik tarihi |

## HZ_CONTACT_POINTS

Telefon, e-posta ve web adresleri

> Sorgularda görülen, açıklaması yazılmayan alanlar: `OBJECT_VERSION_NUMBER`, `PHONE_EXTENSION`, `PHONE_LINE_TYPE`

**Birincil anahtar:** `CONTACT_POINT_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CONTACT_POINT_ID` | NUMBER |  | İletişim bilgisi |
| `EMAIL_ADDRESS` | VARCHAR2 |  | E-posta adresi |
| `PHONE_AREA_CODE` | VARCHAR2 |  | Telefon alan kodu (birincil) |
| `PHONE_NUMBER` | VARCHAR2 |  | Telefon numarası |
| `PRIMARY_FLAG` | VARCHAR2 |  | Birincil mi? |
| `CONTACT_POINT_TYPE` | VARCHAR2 |  | İletişim bilgisi türü |
| `OWNER_TABLE_ID` | NUMBER |  | Sahip tablo kaydı |
| `OWNER_TABLE_NAME` | VARCHAR2 |  | Sahip tablo |
| `STATUS` | VARCHAR2 |  | Durum (A etkin, I pasif) |

## HZ_RELATIONSHIPS

Taraflar arası ilişkiler

> Sorgularda görülen, açıklaması yazılmayan alanlar: `RELATIONSHIP_CODE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PARTY_ID` | NUMBER |  | Taraf |
| `SUBJECT_ID` | NUMBER |  | İlişkinin öznesi |
| `OBJECT_ID` | NUMBER |  | Nesne kimliği |
| `RELATIONSHIP_ID` | NUMBER |  | İlişki |
| `DIRECTIONAL_FLAG` | VARCHAR2 |  | Yönlü ilişki mi? |
| `SUBJECT_TABLE_NAME` | VARCHAR2 |  | İlişki öznesinin tablosu |
| `SUBJECT_TYPE` | VARCHAR2 |  | İlişki öznesinin türü |
| `OBJECT_TABLE_NAME` | VARCHAR2 |  | Nesnenin tablosu |
| `STATUS` | VARCHAR2 |  | Durum (A etkin, I pasif) |
| `END_DATE` | DATE |  | Bitiş tarihi |
| `OBJECT_TYPE` | VARCHAR2 |  | Nesne türü |
| `RELATIONSHIP_TYPE` | VARCHAR2 |  | İlişki türü |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PARTY_ID` | [`HZ_PARTIES`](#hz_parties) | PARTY_ID ile eşleşir |

## HZ_ORG_CONTACTS

Kuruluşun ilgili kişileri

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PARTY_RELATIONSHIP_ID` | NUMBER |  | Taraf ilişkisi |
| `CONTACT_NUMBER` | VARCHAR2 |  | İlgili kişi numarası |
| `JOB_TITLE` | VARCHAR2 |  | Görev unvanı |
| `JOB_TITLE_CODE` | VARCHAR2 |  | Görev unvanı kodu |
| `ORG_CONTACT_ID` | NUMBER |  | Kuruluş ilgili kişisi * |
| `DEPARTMENT` | VARCHAR2 |  | Bölüm * |

## HZ_CUST_ACCOUNT_ROLES

Müşteri hesabının ilgili kişileri

**Birincil anahtar:** `CUST_ACCOUNT_ROLE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CUST_ACCOUNT_ROLE_ID` | NUMBER |  | Müşteri rolü |
| `PARTY_ID` | NUMBER |  | Taraf |
| `CUST_ACCT_SITE_ID` | NUMBER |  | Müşteri adresi |
| `ROLE_TYPE` | VARCHAR2 |  | Rol türü |
| `CUST_ACCOUNT_ID` | NUMBER |  | Müşteri hesabı |
| `CURRENT_ROLE_STATE` | VARCHAR2 |  | Güncel rol durumu |
| `STATUS` | VARCHAR2 |  | Durum (A etkin, I pasif) |
| `LAST_UPDATE_DATE` | DATE |  | Son değişiklik tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PARTY_ID` | [`HZ_PARTIES`](#hz_parties) | PARTY_ID ile eşleşir |
| `CUST_ACCT_SITE_ID` | [`HZ_CUST_ACCT_SITES_ALL`](#hz_cust_acct_sites_all) | CUST_ACCT_SITE_ID ile eşleşir |
| `CUST_ACCOUNT_ID` | [`HZ_CUST_ACCOUNTS`](#hz_cust_accounts) | CUST_ACCOUNT_ID ile eşleşir |

## HZ_CUSTOMER_PROFILES

Müşteri profilleri (kredi, tahsilat)

> Sorgularda görülen, açıklaması yazılmayan alanlar: `CREDIT_BALANCE_STATEMENTS`, `DISCOUNT_TERMS`, `DUNNING_LETTERS`, `SEND_STATEMENTS`

**Birincil anahtar:** `CUST_ACCOUNT_PROFILE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CUST_ACCOUNT_PROFILE_ID` | NUMBER |  | Müşteri profili |
| `CUST_ACCOUNT_ID` | NUMBER |  | Müşteri hesabı |
| `SITE_USE_ID` | NUMBER |  | Adres kullanımı |
| `PROFILE_CLASS_ID` | NUMBER |  | Profil sınıfı |
| `COLLECTOR_ID` | NUMBER |  | Tahsilat sorumlusu |
| `PARTY_ID` | NUMBER |  | Taraf |
| `CREDIT_HOLD` | VARCHAR2 |  | Kredi engeli var mı? |
| `CREDIT_CHECKING` | VARCHAR2 |  | Kredi denetimi yapılsın mı? |
| `STANDARD_TERMS` | NUMBER |  | Varsayılan ödeme koşulu |
| `STATEMENT_CYCLE_ID` | NUMBER |  | Hesap özeti dönemi |
| `STATUS` | VARCHAR2 |  | Durum (A etkin, I pasif) |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |
| `LAST_UPDATE_DATE` | DATE |  | Son değişiklik tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CUST_ACCOUNT_ID` | [`HZ_CUST_ACCOUNTS`](#hz_cust_accounts) | CUST_ACCOUNT_ID ile eşleşir |
| `SITE_USE_ID` | [`HZ_CUST_SITE_USES_ALL`](#hz_cust_site_uses_all) | SITE_USE_ID ile eşleşir |
| `PROFILE_CLASS_ID` | [`HZ_CUST_PROFILE_CLASSES`](#hz_cust_profile_classes) | PROFILE_CLASS_ID ile eşleşir |
| `COLLECTOR_ID` | [`AR_COLLECTORS`](05-alacaklar.md#ar_collectors) | COLLECTOR_ID ile eşleşir |
| `PARTY_ID` | [`HZ_PARTIES`](#hz_parties) | PARTY_ID ile eşleşir |
| `STATEMENT_CYCLE_ID` | [`AR_STATEMENT_CYCLES`](05-alacaklar.md#ar_statement_cycles) | STATEMENT_CYCLE_ID ile eşleşir |

## HZ_CUST_PROFILE_CLASSES

Müşteri profil sınıfları

**Birincil anahtar:** `PROFILE_CLASS_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PROFILE_CLASS_ID` | NUMBER |  | Profil sınıfı |
| `NAME` | VARCHAR2 |  | Ad |
| `DESCRIPTION` | VARCHAR2 |  | Açıklama * |
| `STATUS` | VARCHAR2 |  | Durum (A etkin, I pasif) * |
| `CREDIT_CHECKING` | VARCHAR2 |  | Kredi denetimi yapılsın mı? * |
| `COLLECTOR_ID` | NUMBER |  | Tahsilat sorumlusu * |
| `STANDARD_TERMS` | NUMBER |  | Varsayılan ödeme koşulu * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `COLLECTOR_ID` | [`AR_COLLECTORS`](05-alacaklar.md#ar_collectors) | COLLECTOR_ID ile eşleşir |

## HZ_CUST_PROFILE_AMTS

Para birimi bazında kredi limitleri

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `OVERALL_CREDIT_LIMIT` | NUMBER |  | Genel kredi limiti |
| `TRX_CREDIT_LIMIT` | NUMBER |  | İşlem kredi limiti |
| `AUTO_REC_MIN_RECEIPT_AMOUNT` | NUMBER |  | Otomatik tahsilat alt sınırı |
| `CURRENCY_CODE` | VARCHAR2 |  | Para birimi |
| `CUST_ACCOUNT_PROFILE_ID` | NUMBER |  | Müşteri profili |
| `MIN_DUNNING_AMOUNT` | NUMBER |  | En düşük ihtar tutarı |
| `MIN_DUNNING_INVOICE_AMOUNT` | NUMBER |  | İhtar için en düşük fatura tutarı |
| `MIN_STATEMENT_AMOUNT` | NUMBER |  | En düşük hesap özeti tutarı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CURRENCY_CODE` | [`FND_CURRENCIES`](21-kurulus.md#fnd_currencies) | CURRENCY_CODE ile eşleşir |
| `CUST_ACCOUNT_PROFILE_ID` | [`HZ_CUSTOMER_PROFILES`](#hz_customer_profiles) | CUST_ACCOUNT_PROFILE_ID ile eşleşir |

## HZ_ORGANIZATION_PROFILES

Kuruluş profilleri

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `EFFECTIVE_END_DATE` | DATE |  | Geçerlilik bitiş tarihi |
| `BANK_OR_BRANCH_NUMBER` | VARCHAR2 |  | Banka veya şube kodu |
| `EFFECTIVE_START_DATE` | DATE |  | Geçerlilik başlangıç tarihi |
| `PARTY_ID` | NUMBER |  | Taraf |
| `ORGANIZATION_PROFILE_ID` | NUMBER |  | Kuruluş profili * |
| `ORGANIZATION_NAME` | VARCHAR2 |  | Kuruluş adı * |
| `JGZZ_FISCAL_CODE` | VARCHAR2 |  | Mali kimlik numarası * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PARTY_ID` | [`HZ_PARTIES`](#hz_parties) | PARTY_ID ile eşleşir |

## HZ_PERSON_PROFILES

Kişi profilleri

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PERSON_PROFILE_ID` | NUMBER |  | Kişi profili * |
| `PARTY_ID` | NUMBER |  | Taraf * |
| `PERSON_NAME` | VARCHAR2 |  | Kişinin adı soyadı * |
| `PERSON_FIRST_NAME` | VARCHAR2 |  | Kişinin adı * |
| `PERSON_LAST_NAME` | VARCHAR2 |  | Kişinin soyadı * |
| `MARITAL_STATUS` | VARCHAR2 |  | Medeni hâl * |
| `DATE_OF_BIRTH` | DATE |  | Doğum tarihi * |
| `EFFECTIVE_START_DATE` | DATE |  | Geçerlilik başlangıç tarihi * |
| `EFFECTIVE_END_DATE` | DATE |  | Geçerlilik bitiş tarihi * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PARTY_ID` | [`HZ_PARTIES`](#hz_parties) | PARTY_ID ile eşleşir |

## HZ_CUST_ACCT_RELATE_ALL

Müşteri hesapları arası ilişkiler

> Bütün faaliyet birimlerini birlikte tutar: `ORG_ID` süzgeci yazın.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CUST_ACCOUNT_ID` | NUMBER |  | Müşteri hesabı |
| `RELATIONSHIP_TYPE` | VARCHAR2 |  | İlişki türü |
| `CUST_ACCT_RELATE_ID` | NUMBER |  | Hesap ilişkisi kaydı * |
| `RELATED_CUST_ACCOUNT_ID` | NUMBER |  | İlişkili müşteri hesabı * |
| `CUSTOMER_RECIPROCAL_FLAG` | VARCHAR2 |  | İlişki karşılıklı mı? * |
| `BILL_TO_FLAG` | VARCHAR2 |  | Fatura adresi mi? * |
| `SHIP_TO_FLAG` | VARCHAR2 |  | Teslimat adresi mi? * |
| `STATUS` | VARCHAR2 |  | Durum (A etkin, I pasif) * |
| `ORG_ID` | NUMBER |  | Faaliyet birimi (org_id) * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CUST_ACCOUNT_ID` | [`HZ_CUST_ACCOUNTS`](#hz_cust_accounts) | CUST_ACCOUNT_ID ile eşleşir |
| `RELATED_CUST_ACCOUNT_ID` | [`HZ_CUST_ACCOUNTS`](#hz_cust_accounts) | CUST_ACCOUNT_ID ile eşleşir |
| `ORG_ID` | [`HR_OPERATING_UNITS`](21-kurulus.md#hr_operating_units) | ORGANIZATION_ID ile eşleşir |

## HZ_CODE_ASSIGNMENTS

Tarafların sınıf kodları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CLASS_CATEGORY` | VARCHAR2 |  | Sınıf kategorisi |
| `CLASS_CODE` | VARCHAR2 |  | Sınıf kodu |
| `OWNER_TABLE_ID` | NUMBER |  | Sahip tablo kaydı |
| `END_DATE_ACTIVE` | DATE |  | Etkinliğin bitiş tarihi * |
| `START_DATE_ACTIVE` | DATE |  | Etkinliğin başlangıç tarihi * |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |

## AR_CUSTOMERS

Müşteri özet görünümü

> Sürüm 12'de asıl kayıtlar `HZ_CUST_ACCOUNTS` tablosundadır; bu ad geriye dönük uyumluluk için durur.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CUSTOMER_ID` | NUMBER |  | Müşteri kimliği |
| `CUSTOMER_NAME` | VARCHAR2 |  | Müşteri adı |
| `CUSTOMER_NUMBER` | VARCHAR2 |  | Müşteri numarası |
| `CUSTOMER_TYPE` | VARCHAR2 |  | Müşteri türü (R dış, I iç) * |
| `ORIG_SYSTEM_REFERENCE` | VARCHAR2 |  | Kaynak sistem referansı * |
| `TAX_REFERENCE` | VARCHAR2 |  | Vergi referans numarası * |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CUSTOMER_ID` | [`HZ_CUST_ACCOUNTS`](#hz_cust_accounts) | CUST_ACCOUNT_ID ile eşleşir |
