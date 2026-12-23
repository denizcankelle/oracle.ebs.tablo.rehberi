# Kuruluş ve Şirket Yapısı Modülü

[← Ana sayfa](../README.md) · 8 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`HR_ALL_ORGANIZATION_UNITS`](#hr_all_organization_units) | Kuruluş birimleri (faaliyet birimi, depo, departman) | 13 |
| [`HR_ALL_ORGANIZATION_UNITS_TL`](#hr_all_organization_units_tl) | Kuruluş birimi adları | 3 |
| [`HR_ORGANIZATION_INFORMATION`](#hr_organization_information) | Kuruluş biriminin sınıfları ve ek bilgisi | 8 |
| [`HR_OPERATING_UNITS`](#hr_operating_units) | Faaliyet birimleri (org_id) | 9 |
| [`HR_LOCATIONS_ALL`](#hr_locations_all) | İş yerleri ve adresleri | 17 |
| [`XLE_ENTITY_PROFILES`](#xle_entity_profiles) | Tüzel kişiler | 5 |
| [`FND_CURRENCIES`](#fnd_currencies) | Para birimleri | 5 |
| [`FND_TERRITORIES_TL`](#fnd_territories_tl) | Ülkeler | 4 |

## HR_ALL_ORGANIZATION_UNITS

Kuruluş birimleri (faaliyet birimi, depo, departman)

**Birincil anahtar:** `ORGANIZATION_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ORGANIZATION_ID` | NUMBER |  | Kuruluş birimi kimliği |
| `NAME` | VARCHAR2 |  | Ad |
| `DATE_TO` | DATE |  | Geçerlilik bitişi |
| `LOCATION_ID` | NUMBER |  | Yer kimliği |
| `BUSINESS_GROUP_ID` | NUMBER |  | İş grubu |
| `DATE_FROM` | DATE |  | Geçerlilik başlangıcı |
| `TYPE` | VARCHAR2 |  | Tür |
| `ATTRIBUTE_CATEGORY` | VARCHAR2 |  | Açıklayıcı alan bağlamı |
| `COST_ALLOCATION_KEYFLEX_ID` | NUMBER |  | Maliyet dağıtım segmentleri |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |
| `LAST_UPDATED_BY` | NUMBER |  | Son değiştiren kullanıcı |
| `LAST_UPDATE_DATE` | DATE |  | Son değişiklik tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `LOCATION_ID` | [`HR_LOCATIONS_ALL`](#hr_locations_all) | LOCATION_ID ile eşleşir |
| `COST_ALLOCATION_KEYFLEX_ID` | [`PAY_COST_ALLOCATION_KEYFLEX`](20-insan-kaynaklari.md#pay_cost_allocation_keyflex) | COST_ALLOCATION_KEYFLEX_ID ile eşleşir |

## HR_ALL_ORGANIZATION_UNITS_TL

Kuruluş birimi adları

> Her dil için ayrı satır vardır: `LANGUAGE = USERENV('LANG')` süzgeci yazın.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `NAME` | VARCHAR2 |  | Ad |
| `ORGANIZATION_ID` | NUMBER |  | Kuruluş birimi kimliği |
| `LANGUAGE` | VARCHAR2 |  | Dil |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ORGANIZATION_ID` | [`HR_ALL_ORGANIZATION_UNITS`](#hr_all_organization_units) | ORGANIZATION_ID ile eşleşir |

## HR_ORGANIZATION_INFORMATION

Kuruluş biriminin sınıfları ve ek bilgisi

> Sorgularda görülen, açıklaması yazılmayan alanlar: `ORG_INFORMATION10`, `ORG_INFORMATION11`, `ORG_INFORMATION12`, `ORG_INFORMATION13`, `ORG_INFORMATION14`, `ORG_INFORMATION15`, `ORG_INFORMATION16`, `ORG_INFORMATION17`, `ORG_INFORMATION18`, `ORG_INFORMATION19`, `ORG_INFORMATION20`, `ORG_INFORMATION4`, `ORG_INFORMATION7`, `ORG_INFORMATION8`, `ORG_INFORMATION9`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ORGANIZATION_ID` | NUMBER |  | Organizasyon |
| `ORG_INFORMATION_CONTEXT` | VARCHAR2 |  | Kuruluş bilgisi bağlamı |
| `ORG_INFORMATION3` | VARCHAR2 |  | Kuruluş bilgisi 3 |
| `ORG_INFORMATION1` | VARCHAR2 |  | Kuruluş bilgisi 1 |
| `ORG_INFORMATION2` | VARCHAR2 |  | Kuruluş bilgisi 2 |
| `ORG_INFORMATION5` | VARCHAR2 |  | Kuruluş bilgisi 5 |
| `ORG_INFORMATION6` | VARCHAR2 |  | Kuruluş bilgisi 6 |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ORGANIZATION_ID` | [`HR_ALL_ORGANIZATION_UNITS`](#hr_all_organization_units) | ORGANIZATION_ID ile eşleşir |

## HR_OPERATING_UNITS

Faaliyet birimleri (org_id)

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ORGANIZATION_ID` | NUMBER |  | Faaliyet birimi kimliği (org_id) |
| `NAME` | VARCHAR2 |  | Ad |
| `SET_OF_BOOKS_ID` | NUMBER |  | Defter kimliği (11i, SOB) |
| `SHORT_CODE` | VARCHAR2 |  | Kısa kod |
| `BUSINESS_GROUP_ID` | NUMBER |  | İş grubu |
| `USABLE_FLAG` | VARCHAR2 |  | Kullanılabilir mi? |
| `DATE_TO` | DATE |  | Geçerlilik bitişi |
| `DEFAULT_LEGAL_CONTEXT_ID` | NUMBER |  | Varsayılan tüzel kişi |
| `DATE_FROM` | DATE |  | Geçerlilik başlangıcı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `SET_OF_BOOKS_ID` | [`GL_LEDGERS`](01-genel-muhasebe.md#gl_ledgers) | LEDGER_ID ile eşleşir |

## HR_LOCATIONS_ALL

İş yerleri ve adresleri

> Sorgularda görülen, açıklaması yazılmayan alanlar: `BILL_TO_SITE_FLAG`, `IN_ORGANIZATION_FLAG`, `OFFICE_SITE_FLAG`, `RECEIVING_SITE_FLAG`, `REGION_3`, `SHIP_TO_SITE_FLAG`

**Birincil anahtar:** `LOCATION_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOCATION_ID` | NUMBER |  | Yer kimliği |
| `LOCATION_CODE` | VARCHAR2 |  | Yer kodu |
| `COUNTRY` | VARCHAR2 |  | Ülke |
| `ADDRESS_LINE_2` | VARCHAR2 |  | Adresin ikinci satırı |
| `ADDRESS_LINE_3` | VARCHAR2 |  | Adresin üçüncü satırı |
| `DESCRIPTION` | VARCHAR2 |  | Açıklama |
| `POSTAL_CODE` | VARCHAR2 |  | Posta kodu |
| `TOWN_OR_CITY` | VARCHAR2 |  | Şehir veya ilçe |
| `REGION_2` | VARCHAR2 |  | İl veya eyalet |
| `INACTIVE_DATE` | DATE |  | Pasif olma tarihi |
| `INVENTORY_ORGANIZATION_ID` | NUMBER |  | Depo organizasyonu |
| `BUSINESS_GROUP_ID` | NUMBER |  | İş grubu |
| `SHIP_TO_LOCATION_ID` | NUMBER |  | Teslim edilecek yer |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |
| `LAST_UPDATED_BY` | NUMBER |  | Son değiştiren kullanıcı |
| `LAST_UPDATE_DATE` | DATE |  | Son değişiklik tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `INVENTORY_ORGANIZATION_ID` | [`MTL_PARAMETERS`](13-stok-tanim.md#mtl_parameters) | ORGANIZATION_ID ile eşleşir |
| `SHIP_TO_LOCATION_ID` | [`HR_LOCATIONS_ALL`](#hr_locations_all) | LOCATION_ID ile eşleşir (aynı tablo) |

## XLE_ENTITY_PROFILES

Tüzel kişiler

**Birincil anahtar:** `LEGAL_ENTITY_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LEGAL_ENTITY_ID` | NUMBER |  | Tüzel kişi |
| `NAME` | VARCHAR2 |  | Ad |
| `LEGAL_ENTITY_IDENTIFIER` | VARCHAR2 |  | Tüzel kişi numarası |
| `PARTY_ID` | NUMBER |  | Taraf |
| `TRANSACTING_ENTITY_FLAG` | VARCHAR2 |  | İşlem yapan tüzel kişi mi? |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PARTY_ID` | [`HZ_PARTIES`](06-musteri.md#hz_parties) | PARTY_ID ile eşleşir |

## FND_CURRENCIES

Para birimleri

**Birincil anahtar:** `CURRENCY_CODE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CURRENCY_CODE` | VARCHAR2 |  | Para birimi |
| `PRECISION` | NUMBER |  | Ondalık basamak sayısı |
| `EXTENDED_PRECISION` | NUMBER |  | Genişletilmiş ondalık basamak |
| `MINIMUM_ACCOUNTABLE_UNIT` | NUMBER |  | En küçük para birimi |
| `ENABLED_FLAG` | VARCHAR2 |  | Etkin işareti |

## FND_TERRITORIES_TL

Ülkeler

> Her dil için ayrı satır vardır: `LANGUAGE = USERENV('LANG')` süzgeci yazın.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `TERRITORY_SHORT_NAME` | VARCHAR2 |  | Ülke adı |
| `TERRITORY_CODE` | VARCHAR2 |  | Ülke (kod) |
| `LANGUAGE` | VARCHAR2 |  | Dil |
| `DESCRIPTION` | VARCHAR2 |  | Açıklama * |
