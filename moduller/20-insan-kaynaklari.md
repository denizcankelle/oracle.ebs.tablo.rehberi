# İnsan Kaynakları ve Bordro (HR) Modülü

[← Ana sayfa](../README.md) · 27 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`PER_ALL_PEOPLE_F`](#per_all_people_f) | Kişiler (tarih geçmişli) | 28 |
| [`PER_ALL_ASSIGNMENTS_F`](#per_all_assignments_f) | Çalışan atamaları (tarih geçmişli) | 28 |
| [`PER_PERIODS_OF_SERVICE`](#per_periods_of_service) | Çalışma dönemleri | 10 |
| [`PER_PERSON_TYPES`](#per_person_types) | Kişi türleri | 5 |
| [`PER_ADDRESSES`](#per_addresses) | Kişi adresleri | 12 |
| [`PER_PHONES`](#per_phones) | Kişi telefonları | 6 |
| [`PER_JOBS`](#per_jobs) | İşler | 7 |
| [`PER_GRADES`](#per_grades) | Kademeler | 6 |
| [`PER_ALL_POSITIONS`](#per_all_positions) | Pozisyonlar | 7 |
| [`HR_ALL_POSITIONS_F`](#hr_all_positions_f) | Pozisyonlar (tarih geçmişli) | 7 |
| [`PER_PAY_PROPOSALS`](#per_pay_proposals) | Maaş önerileri | 8 |
| [`PER_PAY_BASES`](#per_pay_bases) | Maaş esasları | 5 |
| [`PER_ABSENCE_ATTENDANCES`](#per_absence_attendances) | Devamsızlık ve izin kayıtları | 17 |
| [`PER_ABSENCE_ATTENDANCE_TYPES`](#per_absence_attendance_types) | Devamsızlık türleri | 6 |
| [`PER_ORG_STRUCTURE_ELEMENTS`](#per_org_structure_elements) | Kuruluş hiyerarşisi bağları | 5 |
| [`PER_BUSINESS_GROUPS`](#per_business_groups) | İş grupları | 5 |
| [`PAY_ALL_PAYROLLS_F`](#pay_all_payrolls_f) | Bordro tanımları | 6 |
| [`PAY_PAYROLL_ACTIONS`](#pay_payroll_actions) | Bordro işlemleri | 9 |
| [`PAY_ASSIGNMENT_ACTIONS`](#pay_assignment_actions) | Atama bazında bordro işlemleri | 5 |
| [`PAY_ELEMENT_TYPES_F`](#pay_element_types_f) | Bordro ögeleri | 6 |
| [`PAY_ELEMENT_ENTRIES_F`](#pay_element_entries_f) | Çalışanın bordro ögeleri | 8 |
| [`PAY_ELEMENT_LINKS_F`](#pay_element_links_f) | Bordro ögesi bağlantıları | 5 |
| [`PAY_INPUT_VALUES_F`](#pay_input_values_f) | Bordro ögesinin giriş değerleri | 7 |
| [`PAY_RUN_RESULTS`](#pay_run_results) | Bordro hesap sonuçları | 6 |
| [`PAY_RUN_RESULT_VALUES`](#pay_run_result_values) | Bordro hesap sonucu değerleri | 3 |
| [`PAY_COST_ALLOCATION_KEYFLEX`](#pay_cost_allocation_keyflex) | Bordro maliyet dağıtım segmentleri | 5 |
| [`PER_TIME_PERIODS`](#per_time_periods) | Bordro dönemleri | 9 |

## PER_ALL_PEOPLE_F

Kişiler (tarih geçmişli)

> Tarih geçmişlidir: güncel satır için `TRUNC(SYSDATE) BETWEEN EFFECTIVE_START_DATE AND EFFECTIVE_END_DATE` yazın.

> Sorgularda görülen, açıklaması yazılmayan alanlar: `PER_INFORMATION10`, `PER_INFORMATION11`, `PER_INFORMATION12`, `PER_INFORMATION2`, `PER_INFORMATION3`, `PER_INFORMATION4`, `PER_INFORMATION5`, `PER_INFORMATION6`, `PER_INFORMATION7`, `PER_INFORMATION8`, `PER_INFORMATION9`

**Birincil anahtar:** `PERSON_ID`, `EFFECTIVE_START_DATE`, `EFFECTIVE_END_DATE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PERSON_ID` | NUMBER |  | Kişi |
| `EFFECTIVE_START_DATE` | DATE |  | Geçerlilik başlangıç tarihi |
| `EFFECTIVE_END_DATE` | DATE |  | Geçerlilik bitiş tarihi |
| `FULL_NAME` | VARCHAR2 |  | Adı soyadı |
| `EMPLOYEE_NUMBER` | VARCHAR2 |  | Sicil numarası |
| `BUSINESS_GROUP_ID` | NUMBER |  | İş grubu |
| `EMAIL_ADDRESS` | VARCHAR2 |  | E-posta adresi |
| `LAST_NAME` | VARCHAR2 |  | Soyadı |
| `FIRST_NAME` | VARCHAR2 |  | Ad (kişi) |
| `NPW_NUMBER` | VARCHAR2 |  | Geçici işçi numarası |
| `PERSON_TYPE_ID` | NUMBER |  | Kişi türü |
| `SEX` | VARCHAR2 |  | Cinsiyet |
| `ORIGINAL_DATE_OF_HIRE` | DATE |  | İlk işe giriş tarihi |
| `CURRENT_EMPLOYEE_FLAG` | VARCHAR2 |  | Hâlen çalışan mı? |
| `DATE_OF_BIRTH` | DATE |  | Doğum tarihi |
| `NATIONAL_IDENTIFIER` | VARCHAR2 |  | Ulusal kimlik numarası |
| `PER_INFORMATION_CATEGORY` | VARCHAR2 |  | Ek kişi bilgisi kategorisi |
| `APPLICANT_NUMBER` | VARCHAR2 |  | Aday numarası |
| `MARITAL_STATUS` | VARCHAR2 |  | Medeni hâl |
| `MIDDLE_NAMES` | VARCHAR2 |  | İkinci adlar |
| `NATIONALITY` | VARCHAR2 |  | Uyruk |
| `PER_INFORMATION1` | VARCHAR2 |  | Ek kişi bilgisi 1 |
| `TITLE` | VARCHAR2 |  | Başlık |
| `START_DATE` | DATE |  | Başlangıç tarihi |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |
| `LAST_UPDATED_BY` | NUMBER |  | Son değiştiren kullanıcı |
| `LAST_UPDATE_DATE` | DATE |  | Son değişiklik tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PERSON_TYPE_ID` | [`PER_PERSON_TYPES`](#per_person_types) | PERSON_TYPE_ID ile eşleşir |

## PER_ALL_ASSIGNMENTS_F

Çalışan atamaları (tarih geçmişli)

> Tarih geçmişlidir: güncel satır için `TRUNC(SYSDATE) BETWEEN EFFECTIVE_START_DATE AND EFFECTIVE_END_DATE` yazın.

> Sorgularda görülen, açıklaması yazılmayan alanlar: `CHANGE_REASON`, `EMPLOYEE_CATEGORY`, `INTERNAL_ADDRESS_LINE`, `MANAGER_FLAG`, `NOTICE_PERIOD`, `NOTICE_PERIOD_UOM`, `PEOPLE_GROUP_ID`, `SOFT_CODING_KEYFLEX_ID`, `TIME_NORMAL_FINISH`, `TIME_NORMAL_START`

**Birincil anahtar:** `ASSIGNMENT_ID`, `EFFECTIVE_START_DATE`, `EFFECTIVE_END_DATE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ASSIGNMENT_ID` | NUMBER |  | Atama kimliği |
| `EFFECTIVE_START_DATE` | DATE |  | Geçerlilik başlangıç tarihi |
| `EFFECTIVE_END_DATE` | DATE |  | Geçerlilik bitiş tarihi |
| `PERSON_ID` | NUMBER |  | Kişi |
| `ORGANIZATION_ID` | NUMBER |  | Çalıştığı kuruluş birimi |
| `JOB_ID` | NUMBER |  | İş |
| `ASSIGNMENT_TYPE` | VARCHAR2 |  | Atama türü |
| `PRIMARY_FLAG` | VARCHAR2 |  | Birincil mi? |
| `LOCATION_ID` | NUMBER |  | Yer kimliği |
| `POSITION_ID` | NUMBER |  | Pozisyon |
| `SUPERVISOR_ID` | NUMBER |  | Yönetici |
| `GRADE_ID` | NUMBER |  | Kademe |
| `ASSIGNMENT_STATUS_TYPE_ID` | NUMBER |  | Atama durumu |
| `ASSIGNMENT_NUMBER` | VARCHAR2 |  | Atama numarası |
| `PAYROLL_ID` | NUMBER |  | Bordro |
| `EMPLOYMENT_CATEGORY` | VARCHAR2 |  | İstihdam kategorisi |
| `BUSINESS_GROUP_ID` | NUMBER |  | İş grubu |
| `PAY_BASIS_ID` | NUMBER |  | Maaş esası |
| `NORMAL_HOURS` | NUMBER |  | Normal çalışma saati |
| `FREQUENCY` | VARCHAR2 |  | Sıklık |
| `DATE_PROBATION_END` | DATE |  | Deneme süresi bitişi |
| `DEFAULT_CODE_COMB_ID` | NUMBER |  | Varsayılan hesap |
| `PROBATION_PERIOD` | NUMBER |  | Deneme süresi |
| `PROBATION_UNIT` | VARCHAR2 |  | Deneme süresi birimi |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |
| `LAST_UPDATED_BY` | NUMBER |  | Son değiştiren kullanıcı |
| `LAST_UPDATE_DATE` | DATE |  | Son değişiklik tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PERSON_ID` | [`PER_ALL_PEOPLE_F`](#per_all_people_f) | PERSON_ID ile eşleşir |
| `ORGANIZATION_ID` | [`HR_ALL_ORGANIZATION_UNITS`](21-kurulus.md#hr_all_organization_units) | ORGANIZATION_ID ile eşleşir |
| `JOB_ID` | [`PER_JOBS`](#per_jobs) | JOB_ID ile eşleşir |
| `LOCATION_ID` | [`HR_LOCATIONS_ALL`](21-kurulus.md#hr_locations_all) | LOCATION_ID ile eşleşir |
| `POSITION_ID` | [`HR_ALL_POSITIONS_F`](#hr_all_positions_f) | POSITION_ID ile eşleşir |
| `SUPERVISOR_ID` | [`PER_ALL_PEOPLE_F`](#per_all_people_f) | PERSON_ID ile eşleşir |
| `GRADE_ID` | [`PER_GRADES`](#per_grades) | GRADE_ID ile eşleşir |
| `PAY_BASIS_ID` | [`PER_PAY_BASES`](#per_pay_bases) | PAY_BASIS_ID ile eşleşir |

## PER_PERIODS_OF_SERVICE

Çalışma dönemleri

> Sorgularda görülen, açıklaması yazılmayan alanlar: `LAST_STANDARD_PROCESS_DATE`

**Birincil anahtar:** `PERIOD_OF_SERVICE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PERIOD_OF_SERVICE_ID` | NUMBER |  | Çalışma dönemi |
| `ACTUAL_TERMINATION_DATE` | DATE |  | Fiilî işten ayrılış tarihi |
| `PERSON_ID` | NUMBER |  | Kişi |
| `DATE_START` | DATE |  | Başlangıç tarihi (kayıt) |
| `LEAVING_REASON` | VARCHAR2 |  | Ayrılma nedeni |
| `ADJUSTED_SVC_DATE` | DATE |  | Düzeltilmiş işe giriş tarihi |
| `FINAL_PROCESS_DATE` | DATE |  | Son işlem tarihi |
| `BUSINESS_GROUP_ID` | NUMBER |  | İş grubu |
| `NOTIFIED_TERMINATION_DATE` | DATE |  | Ayrılışın bildirildiği tarih |
| `PROJECTED_TERMINATION_DATE` | DATE |  | Öngörülen ayrılış tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PERSON_ID` | [`PER_ALL_PEOPLE_F`](#per_all_people_f) | PERSON_ID ile eşleşir |

## PER_PERSON_TYPES

Kişi türleri

**Birincil anahtar:** `PERSON_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PERSON_TYPE_ID` | NUMBER |  | Kişi türü |
| `SYSTEM_PERSON_TYPE` | VARCHAR2 |  | Sistemdeki kişi türü (EMP, APL, CWK) |
| `USER_PERSON_TYPE` | VARCHAR2 |  | Kişi türü adı * |
| `BUSINESS_GROUP_ID` | NUMBER |  | İş grubu * |
| `ACTIVE_FLAG` | VARCHAR2 |  | Etkin mi? * |

## PER_ADDRESSES

Kişi adresleri

> Sorgularda görülen, açıklaması yazılmayan alanlar: `ADDRESS_TYPE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ADDRESS_LINE1` | VARCHAR2 |  | Adresin 1. satırı |
| `ADDRESS_LINE2` | VARCHAR2 |  | Adresin 2. satırı |
| `POSTAL_CODE` | VARCHAR2 |  | Posta kodu |
| `ADDRESS_LINE3` | VARCHAR2 |  | Adresin 3. satırı |
| `COUNTRY` | VARCHAR2 |  | Ülke |
| `DATE_TO` | DATE |  | Geçerlilik bitişi |
| `PRIMARY_FLAG` | VARCHAR2 |  | Birincil mi? |
| `DATE_FROM` | DATE |  | Geçerlilik başlangıcı |
| `TOWN_OR_CITY` | VARCHAR2 |  | Şehir veya ilçe |
| `ADDRESS_ID` | NUMBER |  | Adres kimliği * |
| `PERSON_ID` | NUMBER |  | Kişi * |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PERSON_ID` | [`PER_ALL_PEOPLE_F`](#per_all_people_f) | PERSON_ID ile eşleşir |

## PER_PHONES

Kişi telefonları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PARENT_ID` | NUMBER |  | Üst kayıt |
| `PHONE_NUMBER` | VARCHAR2 |  | Telefon numarası |
| `PHONE_TYPE` | VARCHAR2 |  | Telefon türü |
| `DATE_FROM` | DATE |  | Geçerlilik başlangıcı |
| `DATE_TO` | DATE |  | Geçerlilik bitişi |
| `PARENT_TABLE` | VARCHAR2 |  | Üst tablo |

## PER_JOBS

İşler

**Birincil anahtar:** `JOB_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `JOB_ID` | NUMBER |  | İş |
| `NAME` | VARCHAR2 |  | Ad |
| `BUSINESS_GROUP_ID` | NUMBER |  | İş grubu |
| `DATE_TO` | DATE |  | Geçerlilik bitişi |
| `DATE_FROM` | DATE |  | Geçerlilik başlangıcı * |
| `JOB_DEFINITION_ID` | NUMBER |  | İş tanımı segmentleri * |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |

## PER_GRADES

Kademeler

**Birincil anahtar:** `GRADE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `GRADE_ID` | NUMBER |  | Kademe |
| `NAME` | VARCHAR2 |  | Ad |
| `BUSINESS_GROUP_ID` | NUMBER |  | İş grubu * |
| `DATE_FROM` | DATE |  | Geçerlilik başlangıcı * |
| `DATE_TO` | DATE |  | Geçerlilik bitişi * |
| `GRADE_DEFINITION_ID` | NUMBER |  | Kademe tanımı segmentleri * |

## PER_ALL_POSITIONS

Pozisyonlar

> Sürüm 12'de asıl kayıtlar `HR_ALL_POSITIONS_F` tablosundadır; bu ad geriye dönük uyumluluk için durur.

**Birincil anahtar:** `POSITION_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `POSITION_ID` | NUMBER |  | Pozisyon |
| `NAME` | VARCHAR2 |  | Ad |
| `BUSINESS_GROUP_ID` | NUMBER |  | İş grubu * |
| `JOB_ID` | NUMBER |  | İş * |
| `ORGANIZATION_ID` | NUMBER |  | Organizasyon * |
| `DATE_EFFECTIVE` | DATE |  | Yürürlük başlangıç anı * |
| `DATE_END` | DATE |  | Bitiş tarihi (kayıt) * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `JOB_ID` | [`PER_JOBS`](#per_jobs) | JOB_ID ile eşleşir |

## HR_ALL_POSITIONS_F

Pozisyonlar (tarih geçmişli)

> Tarih geçmişlidir: güncel satır için `TRUNC(SYSDATE) BETWEEN EFFECTIVE_START_DATE AND EFFECTIVE_END_DATE` yazın.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `EFFECTIVE_END_DATE` | DATE |  | Geçerlilik bitiş tarihi |
| `EFFECTIVE_START_DATE` | DATE |  | Geçerlilik başlangıç tarihi |
| `JOB_ID` | NUMBER |  | İş |
| `POSITION_ID` | NUMBER |  | Pozisyon * |
| `NAME` | VARCHAR2 |  | Ad * |
| `ORGANIZATION_ID` | NUMBER |  | Organizasyon * |
| `BUSINESS_GROUP_ID` | NUMBER |  | İş grubu * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `JOB_ID` | [`PER_JOBS`](#per_jobs) | JOB_ID ile eşleşir |

## PER_PAY_PROPOSALS

Maaş önerileri

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ASSIGNMENT_ID` | NUMBER |  | Atama kimliği |
| `CHANGE_DATE` | DATE |  | Değişiklik tarihi |
| `PROPOSED_SALARY_N` | NUMBER |  | Önerilen maaş |
| `APPROVED` | VARCHAR2 |  | Onaylı mı? |
| `PAY_PROPOSAL_ID` | NUMBER |  | Maaş önerisi * |
| `PROPOSAL_REASON` | VARCHAR2 |  | Maaş değişikliği nedeni * |
| `LAST_CHANGE_DATE` | DATE |  | Önceki değişiklik tarihi * |
| `NEXT_SAL_REVIEW_DATE` | DATE |  | Sonraki maaş gözden geçirme tarihi * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ASSIGNMENT_ID` | [`PER_ALL_ASSIGNMENTS_F`](#per_all_assignments_f) | ASSIGNMENT_ID ile eşleşir |

## PER_PAY_BASES

Maaş esasları

**Birincil anahtar:** `PAY_BASIS_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PAY_BASIS_ID` | NUMBER |  | Maaş esası |
| `NAME` | VARCHAR2 |  | Ad |
| `INPUT_VALUE_ID` | NUMBER |  | Giriş değeri |
| `PAY_ANNUALIZATION_FACTOR` | NUMBER |  | Yıllığa çevirme katsayısı |
| `PAY_BASIS` | VARCHAR2 |  | Maaş esası (saat, ay, yıl) |

## PER_ABSENCE_ATTENDANCES

Devamsızlık ve izin kayıtları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ABSENCE_ATTENDANCE_TYPE_ID` | NUMBER |  | Devamsızlık türü |
| `ABSENCE_DAYS` | NUMBER |  | Devamsızlık günü |
| `ABSENCE_HOURS` | NUMBER |  | Devamsızlık saati |
| `ABS_ATTENDANCE_REASON_ID` | NUMBER |  | Devamsızlık nedeni |
| `AUTHORISING_PERSON_ID` | NUMBER |  | Onaylayan kişi |
| `DATE_END` | DATE |  | Bitiş tarihi (kayıt) |
| `DATE_NOTIFICATION` | DATE |  | Bildirim tarihi |
| `DATE_PROJECTED_END` | DATE |  | Öngörülen bitiş |
| `DATE_PROJECTED_START` | DATE |  | Öngörülen başlangıç |
| `DATE_START` | DATE |  | Başlangıç tarihi (kayıt) |
| `OCCURRENCE` | NUMBER |  | Oluşum numarası |
| `PERSON_ID` | NUMBER |  | Kişi |
| `REPLACEMENT_PERSON_ID` | NUMBER |  | Yerine gelen kişi |
| `TIME_END` | VARCHAR2 |  | Bitiş saati (devamsızlık) |
| `TIME_START` | VARCHAR2 |  | Başlangıç saati (devamsızlık) |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ABSENCE_ATTENDANCE_TYPE_ID` | [`PER_ABSENCE_ATTENDANCE_TYPES`](#per_absence_attendance_types) | ABSENCE_ATTENDANCE_TYPE_ID ile eşleşir |
| `PERSON_ID` | [`PER_ALL_PEOPLE_F`](#per_all_people_f) | PERSON_ID ile eşleşir |

## PER_ABSENCE_ATTENDANCE_TYPES

Devamsızlık türleri

**Birincil anahtar:** `ABSENCE_ATTENDANCE_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ABSENCE_ATTENDANCE_TYPE_ID` | NUMBER |  | Devamsızlık türü * |
| `NAME` | VARCHAR2 |  | Ad * |
| `ABSENCE_CATEGORY` | VARCHAR2 |  | Devamsızlık kategorisi * |
| `BUSINESS_GROUP_ID` | NUMBER |  | İş grubu * |
| `DATE_EFFECTIVE` | DATE |  | Yürürlük başlangıç anı * |
| `DATE_END` | DATE |  | Bitiş tarihi (kayıt) * |

## PER_ORG_STRUCTURE_ELEMENTS

Kuruluş hiyerarşisi bağları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ORG_STRUCTURE_ELEMENT_ID` | NUMBER |  | Hiyerarşi bağı * |
| `ORG_STRUCTURE_VERSION_ID` | NUMBER |  | Hiyerarşi sürümü * |
| `ORGANIZATION_ID_PARENT` | NUMBER |  | Üst kuruluş * |
| `ORGANIZATION_ID_CHILD` | NUMBER |  | Alt kuruluş * |
| `BUSINESS_GROUP_ID` | NUMBER |  | İş grubu * |

## PER_BUSINESS_GROUPS

İş grupları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `NAME` | VARCHAR2 |  | Ad |
| `BUSINESS_GROUP_ID` | NUMBER |  | İş grubu |
| `ORGANIZATION_ID` | NUMBER |  | Organizasyon * |
| `LEGISLATION_CODE` | VARCHAR2 |  | Mevzuat (ülke) kodu * |
| `CURRENCY_CODE` | VARCHAR2 |  | Para birimi * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CURRENCY_CODE` | [`FND_CURRENCIES`](21-kurulus.md#fnd_currencies) | CURRENCY_CODE ile eşleşir |

## PAY_ALL_PAYROLLS_F

Bordro tanımları

> Tarih geçmişlidir: güncel satır için `TRUNC(SYSDATE) BETWEEN EFFECTIVE_START_DATE AND EFFECTIVE_END_DATE` yazın.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `EFFECTIVE_END_DATE` | DATE |  | Geçerlilik bitiş tarihi |
| `EFFECTIVE_START_DATE` | DATE |  | Geçerlilik başlangıç tarihi |
| `PAYROLL_NAME` | VARCHAR2 |  | Bordro adı |
| `PAYROLL_ID` | NUMBER |  | Bordro |
| `PERIOD_TYPE` | VARCHAR2 |  | Dönem türü |
| `BUSINESS_GROUP_ID` | NUMBER |  | İş grubu * |

## PAY_PAYROLL_ACTIONS

Bordro işlemleri

**Birincil anahtar:** `PAYROLL_ACTION_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PAYROLL_ACTION_ID` | NUMBER |  | Bordro işlemi |
| `ACTION_TYPE` | VARCHAR2 |  | İşlem türü |
| `EFFECTIVE_DATE` | DATE |  | Yürürlük tarihi |
| `TIME_PERIOD_ID` | NUMBER |  | Bordro dönemi |
| `DATE_EARNED` | DATE |  | Kazanç tarihi |
| `PAYROLL_ID` | NUMBER |  | Bordro |
| `ACTION_STATUS` | VARCHAR2 |  | İşlem durumu |
| `BUSINESS_GROUP_ID` | NUMBER |  | İş grubu |
| `CONSOLIDATION_SET_ID` | NUMBER |  | Birleştirme kümesi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `TIME_PERIOD_ID` | [`PER_TIME_PERIODS`](#per_time_periods) | TIME_PERIOD_ID ile eşleşir |

## PAY_ASSIGNMENT_ACTIONS

Atama bazında bordro işlemleri

**Birincil anahtar:** `ASSIGNMENT_ACTION_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ASSIGNMENT_ACTION_ID` | NUMBER |  | Atama bordro işlemi |
| `PAYROLL_ACTION_ID` | NUMBER |  | Bordro işlemi |
| `ACTION_STATUS` | VARCHAR2 |  | İşlem durumu |
| `ASSIGNMENT_ID` | NUMBER |  | Atama kimliği |
| `PRE_PAYMENT_ID` | NUMBER |  | Önceki ödeme |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PAYROLL_ACTION_ID` | [`PAY_PAYROLL_ACTIONS`](#pay_payroll_actions) | PAYROLL_ACTION_ID ile eşleşir |
| `ASSIGNMENT_ID` | [`PER_ALL_ASSIGNMENTS_F`](#per_all_assignments_f) | ASSIGNMENT_ID ile eşleşir |

## PAY_ELEMENT_TYPES_F

Bordro ögeleri

> Tarih geçmişlidir: güncel satır için `TRUNC(SYSDATE) BETWEEN EFFECTIVE_START_DATE AND EFFECTIVE_END_DATE` yazın.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `EFFECTIVE_END_DATE` | DATE |  | Geçerlilik bitiş tarihi |
| `EFFECTIVE_START_DATE` | DATE |  | Geçerlilik başlangıç tarihi |
| `ELEMENT_TYPE_ID` | NUMBER |  | Bordro ögesi |
| `CLASSIFICATION_ID` | NUMBER |  | Öge sınıfı |
| `ELEMENT_NAME` | VARCHAR2 |  | Bordro ögesinin adı |
| `INPUT_CURRENCY_CODE` | VARCHAR2 |  | Giriş para birimi |

## PAY_ELEMENT_ENTRIES_F

Çalışanın bordro ögeleri

> Tarih geçmişlidir: güncel satır için `TRUNC(SYSDATE) BETWEEN EFFECTIVE_START_DATE AND EFFECTIVE_END_DATE` yazın.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ASSIGNMENT_ID` | NUMBER |  | Atama kimliği |
| `EFFECTIVE_END_DATE` | DATE |  | Geçerlilik bitiş tarihi |
| `EFFECTIVE_START_DATE` | DATE |  | Geçerlilik başlangıç tarihi |
| `CREATOR_TYPE` | VARCHAR2 |  | Oluşturan türü |
| `ELEMENT_ENTRY_ID` | NUMBER |  | Öge girişi |
| `ELEMENT_LINK_ID` | NUMBER |  | Öge bağlantısı |
| `ELEMENT_TYPE_ID` | NUMBER |  | Bordro ögesi |
| `ENTRY_TYPE` | VARCHAR2 |  | Giriş türü (öge) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ASSIGNMENT_ID` | [`PER_ALL_ASSIGNMENTS_F`](#per_all_assignments_f) | ASSIGNMENT_ID ile eşleşir |

## PAY_ELEMENT_LINKS_F

Bordro ögesi bağlantıları

> Tarih geçmişlidir: güncel satır için `TRUNC(SYSDATE) BETWEEN EFFECTIVE_START_DATE AND EFFECTIVE_END_DATE` yazın.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `EFFECTIVE_END_DATE` | DATE |  | Geçerlilik bitiş tarihi |
| `EFFECTIVE_START_DATE` | DATE |  | Geçerlilik başlangıç tarihi |
| `ELEMENT_LINK_ID` | NUMBER |  | Öge bağlantısı |
| `ELEMENT_TYPE_ID` | NUMBER |  | Bordro ögesi |
| `BUSINESS_GROUP_ID` | NUMBER |  | İş grubu |

## PAY_INPUT_VALUES_F

Bordro ögesinin giriş değerleri

> Tarih geçmişlidir: güncel satır için `TRUNC(SYSDATE) BETWEEN EFFECTIVE_START_DATE AND EFFECTIVE_END_DATE` yazın.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `EFFECTIVE_END_DATE` | DATE |  | Geçerlilik bitiş tarihi |
| `EFFECTIVE_START_DATE` | DATE |  | Geçerlilik başlangıç tarihi |
| `INPUT_VALUE_ID` | NUMBER |  | Giriş değeri |
| `ELEMENT_TYPE_ID` | NUMBER |  | Bordro ögesi |
| `NAME` | VARCHAR2 |  | Ad |
| `UOM` | VARCHAR2 |  | Birim * |
| `DISPLAY_SEQUENCE` | NUMBER |  | Görüntüleme sırası * |

## PAY_RUN_RESULTS

Bordro hesap sonuçları

**Birincil anahtar:** `RUN_RESULT_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `RUN_RESULT_ID` | NUMBER |  | Bordro sonucu |
| `ASSIGNMENT_ACTION_ID` | NUMBER |  | Atama bordro işlemi |
| `ELEMENT_TYPE_ID` | NUMBER |  | Bordro ögesi |
| `STATUS` | VARCHAR2 |  | Durum * |
| `SOURCE_ID` | NUMBER |  | Kaynak kayıt * |
| `SOURCE_TYPE` | VARCHAR2 |  | Kaynak türü (belge) * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ASSIGNMENT_ACTION_ID` | [`PAY_ASSIGNMENT_ACTIONS`](#pay_assignment_actions) | ASSIGNMENT_ACTION_ID ile eşleşir |

## PAY_RUN_RESULT_VALUES

Bordro hesap sonucu değerleri

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `INPUT_VALUE_ID` | NUMBER |  | Giriş değeri |
| `RESULT_VALUE` | VARCHAR2 |  | Hesaplanan değer |
| `RUN_RESULT_ID` | NUMBER |  | Bordro sonucu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `RUN_RESULT_ID` | [`PAY_RUN_RESULTS`](#pay_run_results) | RUN_RESULT_ID ile eşleşir |

## PAY_COST_ALLOCATION_KEYFLEX

Bordro maliyet dağıtım segmentleri

**Birincil anahtar:** `COST_ALLOCATION_KEYFLEX_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `COST_ALLOCATION_KEYFLEX_ID` | NUMBER |  | Maliyet dağıtım segmentleri |
| `SEGMENT1` | VARCHAR2 |  | Birinci segment |
| `SEGMENT2` | VARCHAR2 |  | İkinci segment |
| `SEGMENT3` | VARCHAR2 |  | Üçüncü segment |
| `SEGMENT4` | VARCHAR2 |  | Dördüncü segment |

## PER_TIME_PERIODS

Bordro dönemleri

**Birincil anahtar:** `TIME_PERIOD_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `TIME_PERIOD_ID` | NUMBER |  | Bordro dönemi |
| `PERIOD_NAME` | VARCHAR2 |  | Dönem adı |
| `END_DATE` | DATE |  | Bitiş tarihi |
| `START_DATE` | DATE |  | Başlangıç tarihi |
| `PAYROLL_ID` | NUMBER |  | Bordro * |
| `PERIOD_NUM` | NUMBER |  | Dönem numarası * |
| `PERIOD_TYPE` | VARCHAR2 |  | Dönem türü * |
| `REGULAR_PAYMENT_DATE` | DATE |  | Normal ödeme tarihi * |
| `CUT_OFF_DATE` | DATE |  | Kesim tarihi * |
