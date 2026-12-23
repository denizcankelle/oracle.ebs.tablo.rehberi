# Sistem Yönetimi (FND) Modülü

[← Ana sayfa](../README.md) · 58 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`FND_USER`](#fnd_user) | Kullanıcılar | 15 |
| [`FND_RESPONSIBILITY`](#fnd_responsibility) | Sorumluluklar | 14 |
| [`FND_RESPONSIBILITY_TL`](#fnd_responsibility_tl) | Sorumluluk adları | 7 |
| [`FND_USER_RESP_GROUPS_DIRECT`](#fnd_user_resp_groups_direct) | Kullanıcıya verilen sorumluluklar | 11 |
| [`FND_USER_RESP_GROUPS`](#fnd_user_resp_groups) | Kullanıcının bütün sorumlulukları | 5 |
| [`FND_APPLICATION`](#fnd_application) | Uygulamalar (modüller) | 8 |
| [`FND_APPLICATION_TL`](#fnd_application_tl) | Uygulama adları | 5 |
| [`FND_CONCURRENT_REQUESTS`](#fnd_concurrent_requests) | Eşzamanlı işlem istekleri (raporlar) | 39 |
| [`FND_CONCURRENT_PROGRAMS`](#fnd_concurrent_programs) | Eşzamanlı programlar | 11 |
| [`FND_CONCURRENT_PROGRAMS_TL`](#fnd_concurrent_programs_tl) | Eşzamanlı program adları | 8 |
| [`FND_EXECUTABLES`](#fnd_executables) | Çalıştırılabilir dosya tanımları | 7 |
| [`FND_CONCURRENT_QUEUES`](#fnd_concurrent_queues) | Eşzamanlı işlem yöneticileri | 8 |
| [`FND_CONCURRENT_PROCESSES`](#fnd_concurrent_processes) | Çalışan işlem yöneticisi süreçleri | 6 |
| [`FND_REQUEST_GROUPS`](#fnd_request_groups) | İstek grupları | 7 |
| [`FND_REQUEST_GROUP_UNITS`](#fnd_request_group_units) | İstek grubundaki programlar | 9 |
| [`FND_REQUEST_SETS`](#fnd_request_sets) | İstek kümeleri | 8 |
| [`FND_CONC_RELEASE_CLASSES`](#fnd_conc_release_classes) | Zamanlama tanımları | 6 |
| [`FND_PROFILE_OPTIONS`](#fnd_profile_options) | Profil seçenekleri | 4 |
| [`FND_PROFILE_OPTIONS_TL`](#fnd_profile_options_tl) | Profil seçeneği adları | 4 |
| [`FND_PROFILE_OPTION_VALUES`](#fnd_profile_option_values) | Profil seçeneği değerleri | 9 |
| [`FND_LOOKUP_VALUES`](#fnd_lookup_values) | Kod listesi değerleri | 16 |
| [`FND_LOOKUP_TYPES`](#fnd_lookup_types) | Kod listesi türleri | 3 |
| [`FND_FLEX_VALUE_SETS`](#fnd_flex_value_sets) | Değer kümeleri | 10 |
| [`FND_FLEX_VALUES`](#fnd_flex_values) | Değer kümesinin değerleri | 15 |
| [`FND_FLEX_VALUES_TL`](#fnd_flex_values_tl) | Değer açıklamaları | 4 |
| [`FND_FLEX_VALIDATION_TABLES`](#fnd_flex_validation_tables) | Tabloya bağlı değer kümeleri | 7 |
| [`FND_FLEX_VALUE_NORM_HIERARCHY`](#fnd_flex_value_norm_hierarchy) | Üst ve alt değer aralıkları | 7 |
| [`FND_ID_FLEXS`](#fnd_id_flexs) | Anahtar esnek alanlar | 5 |
| [`FND_ID_FLEX_STRUCTURES`](#fnd_id_flex_structures) | Anahtar esnek alan yapıları | 5 |
| [`FND_ID_FLEX_SEGMENTS`](#fnd_id_flex_segments) | Anahtar esnek alan segmentleri | 9 |
| [`FND_SEGMENT_ATTRIBUTE_VALUES`](#fnd_segment_attribute_values) | Segment nitelikleri (dengeleyen, doğal hesap) | 6 |
| [`FND_DESCRIPTIVE_FLEXS`](#fnd_descriptive_flexs) | Açıklayıcı esnek alanlar | 6 |
| [`FND_DESCR_FLEX_COLUMN_USAGES`](#fnd_descr_flex_column_usages) | Açıklayıcı esnek alan segmentleri | 10 |
| [`FND_DESCR_FLEX_CONTEXTS`](#fnd_descr_flex_contexts) | Açıklayıcı esnek alan bağlamları | 4 |
| [`FND_MENUS`](#fnd_menus) | Menüler | 3 |
| [`FND_MENU_ENTRIES`](#fnd_menu_entries) | Menü öğeleri | 5 |
| [`FND_FORM_FUNCTIONS`](#fnd_form_functions) | Form işlevleri | 8 |
| [`FND_FORM`](#fnd_form) | Formlar | 4 |
| [`FND_FORM_CUSTOM_RULES`](#fnd_form_custom_rules) | Form kişiselleştirme kuralları | 11 |
| [`FND_ATTACHED_DOCUMENTS`](#fnd_attached_documents) | Kayıtlara bağlı ekler | 10 |
| [`FND_DOCUMENTS`](#fnd_documents) | Ek belgeler | 13 |
| [`FND_LOBS`](#fnd_lobs) | Yüklenen dosyalar | 9 |
| [`FND_DOCUMENT_SEQUENCES`](#fnd_document_sequences) | Belge numara serileri | 13 |
| [`FND_LOGINS`](#fnd_logins) | Oturum açma kayıtları | 7 |
| [`FND_LOG_MESSAGES`](#fnd_log_messages) | Sistem günlüğü mesajları | 7 |
| [`FND_NEW_MESSAGES`](#fnd_new_messages) | Uygulama mesajları | 4 |
| [`FND_TABLES`](#fnd_tables) | Uygulama tablolarının sözlüğü | 4 |
| [`FND_COLUMNS`](#fnd_columns) | Tablo sütunlarının sözlüğü | 9 |
| [`FND_PRODUCT_INSTALLATIONS`](#fnd_product_installations) | Kurulu ürünler ve yama düzeyi | 6 |
| [`FND_NODES`](#fnd_nodes) | Sunucular | 9 |
| [`XDO_TEMPLATES_B`](#xdo_templates_b) | BI Publisher şablonları | 8 |
| [`WF_ITEMS`](#wf_items) | İş akışı süreçleri | 9 |
| [`WF_NOTIFICATIONS`](#wf_notifications) | İş akışı bildirimleri (onaylar) | 21 |
| [`WF_ITEM_ACTIVITY_STATUSES`](#wf_item_activity_statuses) | İş akışı adımlarının durumu | 11 |
| [`WF_LOCAL_ROLES`](#wf_local_roles) | İş akışı rolleri | 4 |
| [`WF_USER_ROLE_ASSIGNMENTS`](#wf_user_role_assignments) | Kullanıcı ve rol eşleşmeleri | 4 |
| [`AD_BUGS`](#ad_bugs) | Uygulanan yamalar | 5 |
| [`AD_PATCH_RUNS`](#ad_patch_runs) | Yama çalıştırmaları | 6 |

## FND_USER

Kullanıcılar

> Sorgularda görülen, açıklaması yazılmayan alanlar: `USER_IDX`, `USER_PASSWORD`

**Birincil anahtar:** `USER_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `USER_ID` | NUMBER |  | Kullanıcı kimliği |
| `USER_NAME` | VARCHAR2 |  | Kullanıcı adı |
| `DESCRIPTION` | VARCHAR2 |  | Açıklama |
| `EMAIL_ADDRESS` | VARCHAR2 |  | E-posta adresi |
| `EMPLOYEE_ID` | NUMBER |  | Çalışan |
| `END_DATE` | DATE |  | Bitiş tarihi |
| `START_DATE` | DATE |  | Başlangıç tarihi |
| `LAST_LOGON_DATE` | DATE |  | Son giriş tarihi |
| `ENCRYPTED_USER_PASSWORD` | VARCHAR2 |  | Şifreli kullanıcı parolası |
| `PERSON_PARTY_ID` | NUMBER |  | Kişinin taraf kimliği |
| `ENCRYPTED_FOUNDATION_PASSWORD` | VARCHAR2 |  | Şifreli sistem parolası |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |
| `LAST_UPDATED_BY` | NUMBER |  | Son değiştiren kullanıcı |
| `LAST_UPDATE_DATE` | DATE |  | Son değişiklik tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `EMPLOYEE_ID` | [`PER_ALL_PEOPLE_F`](20-insan-kaynaklari.md#per_all_people_f) | PERSON_ID ile eşleşir |
| `CREATED_BY` | [`FND_USER`](#fnd_user) | USER_ID ile eşleşir (aynı tablo) |
| `LAST_UPDATED_BY` | [`FND_USER`](#fnd_user) | USER_ID ile eşleşir (aynı tablo) |

## FND_RESPONSIBILITY

Sorumluluklar

> Sorgularda görülen, açıklaması yazılmayan alanlar: `WEB_AGENT_NAME`, `WEB_HOST_NAME`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `RESPONSIBILITY_ID` | NUMBER |  | Sorumluluk |
| `APPLICATION_ID` | NUMBER |  | Uygulama kimliği |
| `RESPONSIBILITY_KEY` | VARCHAR2 |  | Sorumluluk anahtarı |
| `END_DATE` | DATE |  | Bitiş tarihi |
| `MENU_ID` | NUMBER |  | Menü |
| `START_DATE` | DATE |  | Başlangıç tarihi |
| `REQUEST_GROUP_ID` | NUMBER |  | İstek grubu |
| `GROUP_APPLICATION_ID` | NUMBER |  | Grubun uygulaması |
| `DATA_GROUP_APPLICATION_ID` | NUMBER |  | Veri grubunun uygulaması |
| `DATA_GROUP_ID` | NUMBER |  | Veri grubu |
| `VERSION` | VARCHAR2 |  | Sürüm |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |
| `LAST_UPDATE_DATE` | DATE |  | Son değişiklik tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `APPLICATION_ID` | [`FND_APPLICATION`](#fnd_application) | APPLICATION_ID ile eşleşir |
| `MENU_ID` | [`FND_MENUS`](#fnd_menus) | MENU_ID ile eşleşir |

## FND_RESPONSIBILITY_TL

Sorumluluk adları

> Her dil için ayrı satır vardır: `LANGUAGE = USERENV('LANG')` süzgeci yazın.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `RESPONSIBILITY_NAME` | VARCHAR2 |  | Sorumluluk adı |
| `RESPONSIBILITY_ID` | NUMBER |  | Sorumluluk |
| `LANGUAGE` | VARCHAR2 |  | Dil |
| `APPLICATION_ID` | NUMBER |  | Uygulama kimliği |
| `DESCRIPTION` | VARCHAR2 |  | Açıklama |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `APPLICATION_ID` | [`FND_APPLICATION`](#fnd_application) | APPLICATION_ID ile eşleşir |

## FND_USER_RESP_GROUPS_DIRECT

Kullanıcıya verilen sorumluluklar

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `USER_ID` | NUMBER |  | Kullanıcı kimliği |
| `END_DATE` | DATE |  | Bitiş tarihi |
| `RESPONSIBILITY_ID` | NUMBER |  | Sorumluluk |
| `START_DATE` | DATE |  | Başlangıç tarihi |
| `DESCRIPTION` | VARCHAR2 |  | Açıklama |
| `RESPONSIBILITY_APPLICATION_ID` | NUMBER |  | Sorumluluğun uygulaması |
| `SECURITY_GROUP_ID` | NUMBER |  | Güvenlik grubu |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |
| `LAST_UPDATED_BY` | NUMBER |  | Son değiştiren kullanıcı |
| `LAST_UPDATE_DATE` | DATE |  | Son değişiklik tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `USER_ID` | [`FND_USER`](#fnd_user) | USER_ID ile eşleşir |
| `RESPONSIBILITY_APPLICATION_ID` | [`FND_APPLICATION`](#fnd_application) | APPLICATION_ID ile eşleşir |

## FND_USER_RESP_GROUPS

Kullanıcının bütün sorumlulukları

> Sorgularda görülen, açıklaması yazılmayan alanlar: `TERM`, `TO`, `UAT`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `RESPONSIBILITY_ID` | NUMBER |  | Sorumluluk |
| `USER_ID` | NUMBER |  | Kullanıcı kimliği |
| `RESPONSIBILITY_APPLICATION_ID` | NUMBER |  | Sorumluluğun uygulaması |
| `END_DATE` | DATE |  | Bitiş tarihi |
| `START_DATE` | DATE |  | Başlangıç tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `USER_ID` | [`FND_USER`](#fnd_user) | USER_ID ile eşleşir |
| `RESPONSIBILITY_APPLICATION_ID` | [`FND_APPLICATION`](#fnd_application) | APPLICATION_ID ile eşleşir |

## FND_APPLICATION

Uygulamalar (modüller)

**Birincil anahtar:** `APPLICATION_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `APPLICATION_ID` | NUMBER |  | Uygulama kimliği |
| `APPLICATION_SHORT_NAME` | VARCHAR2 |  | Uygulama kısa adı |
| `BASEPATH` | VARCHAR2 |  | Dosya yolu |
| `PRODUCT_CODE` | VARCHAR2 |  | Ürün (modül) kodu |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |
| `LAST_UPDATED_BY` | NUMBER |  | Son değiştiren kullanıcı |
| `LAST_UPDATE_DATE` | DATE |  | Son değişiklik tarihi |

## FND_APPLICATION_TL

Uygulama adları

> Her dil için ayrı satır vardır: `LANGUAGE = USERENV('LANG')` süzgeci yazın.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `APPLICATION_ID` | NUMBER |  | Uygulama kimliği |
| `APPLICATION_NAME` | VARCHAR2 |  | Uygulama adı |
| `LANGUAGE` | VARCHAR2 |  | Dil |
| `DESCRIPTION` | VARCHAR2 |  | Açıklama * |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `APPLICATION_ID` | [`FND_APPLICATION`](#fnd_application) | APPLICATION_ID ile eşleşir |

## FND_CONCURRENT_REQUESTS

Eşzamanlı işlem istekleri (raporlar)

> Sorgularda görülen, açıklaması yazılmayan alanlar: `ARGUMENT10`, `ARGUMENT11`, `ARGUMENT12`, `ARGUMENT13`, `ARGUMENT14`, `ARGUMENT15`, `ARGUMENT16`, `ARGUMENT17`, `ARGUMENT18`, `ARGUMENT19`, `ARGUMENT20`, `ARGUMENT21`, `ARGUMENT22`, `ARGUMENT23`, `ARGUMENT24`, `ARGUMENT25`, `ARGUMENT4`, `ARGUMENT5`, `ARGUMENT6`, `ARGUMENT7`, `ARGUMENT8`, `ARGUMENT9`, `COMPLETION_CODE`, `LOGFILE_NODE_NAME`, `NON_CONFLICT_WAIT_SECONDS`, `NUMBER_OF_ARGUMENTS`, `NUMBER_OF_COPIES`, `PRINTER`, `PRINT_STYLE`, `RESUBMIT_INTERVAL`, `RESUBMIT_INTERVAL_TYPE_CODE`, `RESUBMIT_INTERVAL_UNIT_CODE`, `RESUB_COUNT`, `ROOT_REQUEST_ID`, `WAIT_SECONDS`

**Birincil anahtar:** `REQUEST_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `REQUEST_ID` | NUMBER |  | Eşzamanlı istek |
| `PHASE_CODE` | VARCHAR2 |  | İşlemin aşaması (P bekliyor, R çalışıyor, C bitti, I pasif) |
| `CONCURRENT_PROGRAM_ID` | NUMBER |  | Eşzamanlı program |
| `REQUESTED_BY` | NUMBER |  | İsteyen kullanıcı |
| `STATUS_CODE` | VARCHAR2 |  | Sonuç (C normal, G uyarı, E hata, X sonlandırıldı, D iptal, H beklemede, W duraklatıldı) |
| `ACTUAL_START_DATE` | DATE |  | Gerçekleşen başlangıç |
| `PROGRAM_APPLICATION_ID` | NUMBER |  | Programın uygulaması |
| `ACTUAL_COMPLETION_DATE` | DATE |  | Gerçekleşen tamamlanma tarihi |
| `DESCRIPTION` | VARCHAR2 |  | Açıklama |
| `REQUEST_DATE` | DATE |  | İstek tarihi |
| `COMPLETION_TEXT` | VARCHAR2 |  | Tamamlanma mesajı |
| `ARGUMENT_TEXT` | VARCHAR2 |  | Parametrelerin metni |
| `HOLD_FLAG` | VARCHAR2 |  | Engelli mi? |
| `REQUESTED_START_DATE` | DATE |  | İstenen başlama zamanı |
| `RESPONSIBILITY_ID` | NUMBER |  | Sorumluluk |
| `LOGFILE_NAME` | VARCHAR2 |  | Günlük dosyası |
| `OUTFILE_NAME` | VARCHAR2 |  | Çıktı dosyası |
| `CONTROLLING_MANAGER` | VARCHAR2 |  | Yürüten yönetici |
| `RELEASE_CLASS_ID` | NUMBER |  | Zamanlama |
| `ARGUMENT1` | VARCHAR2 |  | Parametre 1 |
| `PARENT_REQUEST_ID` | NUMBER |  | Üst istek |
| `RELEASE_CLASS_APP_ID` | NUMBER |  | Zamanlamanın uygulaması |
| `ARGUMENT2` | VARCHAR2 |  | Parametre 2 |
| `ARGUMENT3` | VARCHAR2 |  | Parametre 3 |
| `CONFLICT_WAIT_SECONDS` | NUMBER |  | Çakışma bekleme süresi (sn) |
| `CRM_RELEASE_DATE` | DATE |  | CRM sürüm tarihi |
| `CRM_TSTMP` | DATE |  | CRM zaman damgası |
| `INCREMENT_DATES` | VARCHAR2 |  | Tarihleri artır |
| `LFILE_SIZE` | NUMBER |  | Günlük dosyası boyutu |
| `OFILE_SIZE` | NUMBER |  | Çıktı dosyası boyutu |
| `ORACLE_PROCESS_ID` | NUMBER |  | İşletim sistemi süreci |
| `ORACLE_SESSION_ID` | NUMBER |  | Veritabanı oturumu |
| `REQUEST_TYPE` | VARCHAR2 |  | İstek türü |
| `RESPONSIBILITY_APPLICATION_ID` | NUMBER |  | Sorumluluğun uygulaması |
| `OS_PROCESS_ID` | NUMBER |  | İşletim sistemi süreç kimliği |
| `PRIORITY` | NUMBER |  | Öncelik |
| `ENABLE_TRACE` | VARCHAR2 |  | İzleme (trace) açık mı? * |
| `LAST_UPDATED_BY` | NUMBER |  | Son değiştiren kullanıcı |
| `LAST_UPDATE_DATE` | DATE |  | Son değişiklik tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `REQUESTED_BY` | [`FND_USER`](#fnd_user) | USER_ID ile eşleşir |
| `PROGRAM_APPLICATION_ID` | [`FND_APPLICATION`](#fnd_application) | APPLICATION_ID ile eşleşir |
| `PARENT_REQUEST_ID` | [`FND_CONCURRENT_REQUESTS`](#fnd_concurrent_requests) | REQUEST_ID ile eşleşir (aynı tablo) |
| `RESPONSIBILITY_APPLICATION_ID` | [`FND_APPLICATION`](#fnd_application) | APPLICATION_ID ile eşleşir |

## FND_CONCURRENT_PROGRAMS

Eşzamanlı programlar

> Sorgularda görülen, açıklaması yazılmayan alanlar: `EXECUTABLE_APPLICATION_ID`, `EXECUTION_OPTIONS`, `OUTPUT_FILE_TYPE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CONCURRENT_PROGRAM_ID` | NUMBER |  | Eşzamanlı program |
| `CONCURRENT_PROGRAM_NAME` | VARCHAR2 |  | Eşzamanlı program kısa adı |
| `APPLICATION_ID` | NUMBER |  | Uygulama kimliği |
| `ENABLED_FLAG` | VARCHAR2 |  | Etkin işareti |
| `EXECUTABLE_ID` | NUMBER |  | Çalıştırılabilir dosya |
| `EXECUTION_METHOD_CODE` | VARCHAR2 |  | Çalıştırma yöntemi |
| `ENABLE_TRACE` | VARCHAR2 |  | İzleme (trace) açık mı? |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |
| `LAST_UPDATED_BY` | NUMBER |  | Son değiştiren kullanıcı |
| `LAST_UPDATE_DATE` | DATE |  | Son değişiklik tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `APPLICATION_ID` | [`FND_APPLICATION`](#fnd_application) | APPLICATION_ID ile eşleşir |

## FND_CONCURRENT_PROGRAMS_TL

Eşzamanlı program adları

> Her dil için ayrı satır vardır: `LANGUAGE = USERENV('LANG')` süzgeci yazın.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `USER_CONCURRENT_PROGRAM_NAME` | VARCHAR2 |  | Eşzamanlı program adı |
| `CONCURRENT_PROGRAM_ID` | NUMBER |  | Eşzamanlı program |
| `LANGUAGE` | VARCHAR2 |  | Dil |
| `APPLICATION_ID` | NUMBER |  | Uygulama kimliği |
| `DESCRIPTION` | VARCHAR2 |  | Açıklama |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |
| `LAST_UPDATE_DATE` | DATE |  | Son değişiklik tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `APPLICATION_ID` | [`FND_APPLICATION`](#fnd_application) | APPLICATION_ID ile eşleşir |

## FND_EXECUTABLES

Çalıştırılabilir dosya tanımları

> Sorgularda görülen, açıklaması yazılmayan alanlar: `SUBROUTINE_NAME`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `APPLICATION_ID` | NUMBER |  | Uygulama kimliği |
| `EXECUTABLE_ID` | NUMBER |  | Çalıştırılabilir dosya |
| `EXECUTION_FILE_NAME` | VARCHAR2 |  | Dosya veya paket adı |
| `EXECUTABLE_NAME` | VARCHAR2 |  | Çalıştırılabilir ad |
| `EXECUTION_METHOD_CODE` | VARCHAR2 |  | Çalıştırma yöntemi |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `APPLICATION_ID` | [`FND_APPLICATION`](#fnd_application) | APPLICATION_ID ile eşleşir |

## FND_CONCURRENT_QUEUES

Eşzamanlı işlem yöneticileri

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CONCURRENT_QUEUE_ID` | NUMBER |  | İşlem yöneticisi |
| `APPLICATION_ID` | NUMBER |  | Uygulama kimliği |
| `CONCURRENT_QUEUE_NAME` | VARCHAR2 |  | İşlem yöneticisi adı |
| `MAX_PROCESSES` | NUMBER |  | En çok süreç sayısı * |
| `RUNNING_PROCESSES` | NUMBER |  | Çalışan süreç sayısı * |
| `ENABLED_FLAG` | VARCHAR2 |  | Etkin işareti * |
| `CONTROL_CODE` | VARCHAR2 |  | Denetim kodu * |
| `NODE_NAME` | VARCHAR2 |  | Sunucu adı * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `APPLICATION_ID` | [`FND_APPLICATION`](#fnd_application) | APPLICATION_ID ile eşleşir |

## FND_CONCURRENT_PROCESSES

Çalışan işlem yöneticisi süreçleri

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CONCURRENT_PROCESS_ID` | NUMBER |  | İşlem yöneticisi süreci |
| `CONCURRENT_QUEUE_ID` | NUMBER |  | İşlem yöneticisi |
| `QUEUE_APPLICATION_ID` | NUMBER |  | Kuyruğun uygulaması |
| `LOGFILE_NAME` | VARCHAR2 |  | Günlük dosyası |
| `OS_PROCESS_ID` | NUMBER |  | İşletim sistemi süreç kimliği |
| `PROCESS_STATUS_CODE` | VARCHAR2 |  | İşleme durumu |

## FND_REQUEST_GROUPS

İstek grupları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `REQUEST_GROUP_NAME` | VARCHAR2 |  | İstek grubu adı |
| `APPLICATION_ID` | NUMBER |  | Uygulama kimliği |
| `REQUEST_GROUP_ID` | NUMBER |  | İstek grubu |
| `DESCRIPTION` | VARCHAR2 |  | Açıklama |
| `REQUEST_GROUP_CODE` | VARCHAR2 |  | İstek grubu kodu |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `APPLICATION_ID` | [`FND_APPLICATION`](#fnd_application) | APPLICATION_ID ile eşleşir |

## FND_REQUEST_GROUP_UNITS

İstek grubundaki programlar

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `REQUEST_UNIT_ID` | NUMBER |  | İstek birimi |
| `REQUEST_GROUP_ID` | NUMBER |  | İstek grubu |
| `REQUEST_UNIT_TYPE` | VARCHAR2 |  | İstek birimi türü |
| `UNIT_APPLICATION_ID` | NUMBER |  | Birimin uygulaması |
| `APPLICATION_ID` | NUMBER |  | Uygulama kimliği |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |
| `LAST_UPDATED_BY` | NUMBER |  | Son değiştiren kullanıcı |
| `LAST_UPDATE_DATE` | DATE |  | Son değişiklik tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `APPLICATION_ID` | [`FND_APPLICATION`](#fnd_application) | APPLICATION_ID ile eşleşir |

## FND_REQUEST_SETS

İstek kümeleri

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `APPLICATION_ID` | NUMBER |  | Uygulama kimliği |
| `END_DATE_ACTIVE` | DATE |  | Etkinliğin bitiş tarihi |
| `REQUEST_SET_ID` | NUMBER |  | İstek kümesi |
| `OWNER` | VARCHAR2 |  | Sahip * |
| `REQUEST_SET_NAME` | VARCHAR2 |  | İstek kümesi adı * |
| `START_DATE_ACTIVE` | DATE |  | Etkinliğin başlangıç tarihi * |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `APPLICATION_ID` | [`FND_APPLICATION`](#fnd_application) | APPLICATION_ID ile eşleşir |

## FND_CONC_RELEASE_CLASSES

Zamanlama tanımları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CLASS_INFO` | VARCHAR2 |  | Zamanlama ayrıntısı |
| `CLASS_TYPE` | VARCHAR2 |  | Sınıf türü |
| `RELEASE_CLASS_ID` | NUMBER |  | Zamanlama |
| `APPLICATION_ID` | NUMBER |  | Uygulama kimliği |
| `DATE2` | DATE |  | Tarih 2 |
| `DATE1` | DATE |  | Tarih 1 |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `APPLICATION_ID` | [`FND_APPLICATION`](#fnd_application) | APPLICATION_ID ile eşleşir |

## FND_PROFILE_OPTIONS

Profil seçenekleri

> Sorgularda görülen, açıklaması yazılmayan alanlar: `SQL_TEXT`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PROFILE_OPTION_NAME` | VARCHAR2 |  | Profil seçeneğinin sistem adı |
| `PROFILE_OPTION_ID` | NUMBER |  | Profil seçeneği |
| `APPLICATION_ID` | NUMBER |  | Uygulama kimliği |
| `SQL_VALIDATION` | VARCHAR2 |  | SQL doğrulaması |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `APPLICATION_ID` | [`FND_APPLICATION`](#fnd_application) | APPLICATION_ID ile eşleşir |

## FND_PROFILE_OPTIONS_TL

Profil seçeneği adları

> Her dil için ayrı satır vardır: `LANGUAGE = USERENV('LANG')` süzgeci yazın.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PROFILE_OPTION_NAME` | VARCHAR2 |  | Profil seçeneğinin sistem adı |
| `USER_PROFILE_OPTION_NAME` | VARCHAR2 |  | Profil seçeneği adı |
| `LANGUAGE` | VARCHAR2 |  | Dil |
| `DESCRIPTION` | VARCHAR2 |  | Açıklama * |

## FND_PROFILE_OPTION_VALUES

Profil seçeneği değerleri

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PROFILE_OPTION_VALUE` | VARCHAR2 |  | Profil seçeneği değeri |
| `LEVEL_ID` | NUMBER |  | Düzey (10001 site, 10002 uygulama, 10003 sorumluluk, 10004 kullanıcı, 10005 sunucu, 10006 organizasyon) |
| `LEVEL_VALUE` | VARCHAR2 |  | Düzey değeri |
| `LEVEL_VALUE_APPLICATION_ID` | NUMBER |  | Düzeyin uygulaması |
| `PROFILE_OPTION_ID` | NUMBER |  | Profil seçeneği |
| `APPLICATION_ID` | NUMBER |  | Uygulama kimliği |
| `LEVEL_VALUE2` | VARCHAR2 |  | İkinci düzey değeri |
| `LAST_UPDATED_BY` | NUMBER |  | Son değiştiren kullanıcı |
| `LAST_UPDATE_DATE` | DATE |  | Son değişiklik tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `APPLICATION_ID` | [`FND_APPLICATION`](#fnd_application) | APPLICATION_ID ile eşleşir |

## FND_LOOKUP_VALUES

Kod listesi değerleri

> Her dil için ayrı satır vardır: `LANGUAGE = USERENV('LANG')` süzgeci yazın.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `MEANING` | VARCHAR2 |  | Anlamı |
| `LOOKUP_CODE` | VARCHAR2 |  | Kod |
| `LOOKUP_TYPE` | VARCHAR2 |  | Kod listesi türü |
| `LANGUAGE` | VARCHAR2 |  | Dil |
| `VIEW_APPLICATION_ID` | NUMBER |  | Listenin uygulaması |
| `DESCRIPTION` | VARCHAR2 |  | Açıklama |
| `SECURITY_GROUP_ID` | NUMBER |  | Güvenlik grubu |
| `SOURCE_LANG` | VARCHAR2 |  | Kaynak dil |
| `TAG` | VARCHAR2 |  | Etiket |
| `ENABLED_FLAG` | VARCHAR2 |  | Etkin işareti |
| `END_DATE_ACTIVE` | DATE |  | Etkinliğin bitiş tarihi |
| `START_DATE_ACTIVE` | DATE |  | Etkinliğin başlangıç tarihi |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |
| `LAST_UPDATED_BY` | NUMBER |  | Son değiştiren kullanıcı |
| `LAST_UPDATE_DATE` | DATE |  | Son değişiklik tarihi |

## FND_LOOKUP_TYPES

Kod listesi türleri

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `APPLICATION_ID` | NUMBER |  | Uygulama kimliği |
| `LOOKUP_TYPE` | VARCHAR2 |  | Kod listesi türü |
| `VIEW_APPLICATION_ID` | NUMBER |  | Listenin uygulaması * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `APPLICATION_ID` | [`FND_APPLICATION`](#fnd_application) | APPLICATION_ID ile eşleşir |

## FND_FLEX_VALUE_SETS

Değer kümeleri

> Sorgularda görülen, açıklaması yazılmayan alanlar: `DEPENDANT_DEFAULT_MEANING`, `DEPENDANT_DEFAULT_VALUE`, `LONGLIST_FLAG`, `NUMBER_PRECISION`, `NUMERIC_MODE_ENABLED_FLAG`, `UPPERCASE_ONLY_FLAG`

**Birincil anahtar:** `FLEX_VALUE_SET_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `FLEX_VALUE_SET_ID` | NUMBER |  | Değer kümesi |
| `FLEX_VALUE_SET_NAME` | VARCHAR2 |  | Değer kümesi adı |
| `VALIDATION_TYPE` | VARCHAR2 |  | Doğrulama türü |
| `FORMAT_TYPE` | VARCHAR2 |  | Değer biçimi |
| `DESCRIPTION` | VARCHAR2 |  | Açıklama |
| `PARENT_FLEX_VALUE_SET_ID` | NUMBER |  | Üst değer kümesi |
| `MAXIMUM_SIZE` | NUMBER |  | En büyük uzunluk |
| `SECURITY_ENABLED_FLAG` | VARCHAR2 |  | Güvenlik açık mı? |
| `PROTECTED_FLAG` | VARCHAR2 |  | Korumalı mı? * |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |

## FND_FLEX_VALUES

Değer kümesinin değerleri

> Sorgularda görülen, açıklaması yazılmayan alanlar: `PARENT_FLEX_VALUE_HIGH`, `VALUE_CATEGORY`

**Birincil anahtar:** `FLEX_VALUE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `FLEX_VALUE_ID` | NUMBER |  | Değer kimliği |
| `FLEX_VALUE_SET_ID` | NUMBER |  | Değer kümesi |
| `FLEX_VALUE` | VARCHAR2 |  | Değer (kod) |
| `PARENT_FLEX_VALUE_LOW` | VARCHAR2 |  | Bağımsız üst değer |
| `SUMMARY_FLAG` | VARCHAR2 |  | Özet hesap mı? |
| `ENABLED_FLAG` | VARCHAR2 |  | Etkin işareti |
| `COMPILED_VALUE_ATTRIBUTES` | VARCHAR2 |  | Segment nitelikleri |
| `END_DATE_ACTIVE` | DATE |  | Etkinliğin bitiş tarihi |
| `STRUCTURED_HIERARCHY_LEVEL` | VARCHAR2 |  | Hiyerarşi düzeyi (yapısal) |
| `HIERARCHY_LEVEL` | VARCHAR2 |  | Hiyerarşi düzeyi |
| `START_DATE_ACTIVE` | DATE |  | Etkinliğin başlangıç tarihi |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |
| `LAST_UPDATED_BY` | NUMBER |  | Son değiştiren kullanıcı |
| `LAST_UPDATE_DATE` | DATE |  | Son değişiklik tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `FLEX_VALUE_SET_ID` | [`FND_FLEX_VALUE_SETS`](#fnd_flex_value_sets) | FLEX_VALUE_SET_ID ile eşleşir |

## FND_FLEX_VALUES_TL

Değer açıklamaları

> Her dil için ayrı satır vardır: `LANGUAGE = USERENV('LANG')` süzgeci yazın.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `FLEX_VALUE_ID` | NUMBER |  | Değer kimliği |
| `DESCRIPTION` | VARCHAR2 |  | Açıklama |
| `LANGUAGE` | VARCHAR2 |  | Dil |
| `FLEX_VALUE_MEANING` | VARCHAR2 |  | Değerin anlamı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `FLEX_VALUE_ID` | [`FND_FLEX_VALUES`](#fnd_flex_values) | FLEX_VALUE_ID ile eşleşir |

## FND_FLEX_VALIDATION_TABLES

Tabloya bağlı değer kümeleri

> Sorgularda görülen, açıklaması yazılmayan alanlar: `ID_COLUMN_SIZE`, `MEANING_COLUMN_SIZE`, `MEANING_COLUMN_TYPE`, `SUMMARY_ALLOWED_FLAG`, `TABLE_APPLICATION_ID`, `VALUE_COLUMN_SIZE`, `VALUE_COLUMN_TYPE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `APPLICATION_TABLE_NAME` | VARCHAR2 |  | Uygulama tablosu |
| `ID_COLUMN_NAME` | VARCHAR2 |  | Kimlik sütunu |
| `MEANING_COLUMN_NAME` | VARCHAR2 |  | Anlam sütunu |
| `VALUE_COLUMN_NAME` | VARCHAR2 |  | Değer sütunu |
| `ADDITIONAL_WHERE_CLAUSE` | VARCHAR2 |  | Ek koşul (WHERE) |
| `ID_COLUMN_TYPE` | VARCHAR2 |  | Kimlik sütunu türü |
| `FLEX_VALUE_SET_ID` | NUMBER |  | Değer kümesi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `FLEX_VALUE_SET_ID` | [`FND_FLEX_VALUE_SETS`](#fnd_flex_value_sets) | FLEX_VALUE_SET_ID ile eşleşir |

## FND_FLEX_VALUE_NORM_HIERARCHY

Üst ve alt değer aralıkları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CHILD_FLEX_VALUE_HIGH` | VARCHAR2 |  | Alt değer aralığı üst sınırı |
| `CHILD_FLEX_VALUE_LOW` | VARCHAR2 |  | Alt değer aralığı alt sınırı |
| `FLEX_VALUE_SET_ID` | NUMBER |  | Değer kümesi |
| `PARENT_FLEX_VALUE` | VARCHAR2 |  | Üst değer |
| `RANGE_ATTRIBUTE` | VARCHAR2 |  | Aralık niteliği (düşük, yüksek) |
| `LAST_UPDATED_BY` | NUMBER |  | Son değiştiren kullanıcı |
| `LAST_UPDATE_DATE` | DATE |  | Son değişiklik tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `FLEX_VALUE_SET_ID` | [`FND_FLEX_VALUE_SETS`](#fnd_flex_value_sets) | FLEX_VALUE_SET_ID ile eşleşir |

## FND_ID_FLEXS

Anahtar esnek alanlar

> Sorgularda görülen, açıklaması yazılmayan alanlar: `DYNAMIC_INSERTS_FEASIBLE_FLAG`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `APPLICATION_ID` | NUMBER |  | Uygulama kimliği |
| `ID_FLEX_CODE` | VARCHAR2 |  | Anahtar esnek alan kodu |
| `ID_FLEX_NAME` | VARCHAR2 |  | Anahtar esnek alan adı |
| `APPLICATION_TABLE_NAME` | VARCHAR2 |  | Uygulama tablosu |
| `UNIQUE_ID_COLUMN_NAME` | VARCHAR2 |  | Benzersiz kimlik sütunu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `APPLICATION_ID` | [`FND_APPLICATION`](#fnd_application) | APPLICATION_ID ile eşleşir |

## FND_ID_FLEX_STRUCTURES

Anahtar esnek alan yapıları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ID_FLEX_NUM` | NUMBER |  | Esnek alan yapı numarası |
| `APPLICATION_ID` | NUMBER |  | Uygulama kimliği |
| `CONCATENATED_SEGMENT_DELIMITER` | VARCHAR2 |  | Segment ayırıcısı |
| `ID_FLEX_CODE` | VARCHAR2 |  | Anahtar esnek alan kodu |
| `ID_FLEX_STRUCTURE_CODE` | VARCHAR2 |  | Esnek alan yapısı kodu * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `APPLICATION_ID` | [`FND_APPLICATION`](#fnd_application) | APPLICATION_ID ile eşleşir |

## FND_ID_FLEX_SEGMENTS

Anahtar esnek alan segmentleri

> Sorgularda görülen, açıklaması yazılmayan alanlar: `DISPLAY_FLAG`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ID_FLEX_NUM` | NUMBER |  | Esnek alan yapı numarası |
| `APPLICATION_ID` | NUMBER |  | Uygulama kimliği |
| `APPLICATION_COLUMN_NAME` | VARCHAR2 |  | Uygulama sütununun adı |
| `ID_FLEX_CODE` | VARCHAR2 |  | Anahtar esnek alan kodu |
| `ENABLED_FLAG` | VARCHAR2 |  | Etkin işareti |
| `FLEX_VALUE_SET_ID` | NUMBER |  | Değer kümesi |
| `SEGMENT_NUM` | NUMBER |  | Segment numarası |
| `SEGMENT_NAME` | VARCHAR2 |  | Segment adı |
| `REQUIRED_FLAG` | VARCHAR2 |  | Zorunlu mu? |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `APPLICATION_ID` | [`FND_APPLICATION`](#fnd_application) | APPLICATION_ID ile eşleşir |
| `FLEX_VALUE_SET_ID` | [`FND_FLEX_VALUE_SETS`](#fnd_flex_value_sets) | FLEX_VALUE_SET_ID ile eşleşir |

## FND_SEGMENT_ATTRIBUTE_VALUES

Segment nitelikleri (dengeleyen, doğal hesap)

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `APPLICATION_COLUMN_NAME` | VARCHAR2 |  | Uygulama sütununun adı |
| `ATTRIBUTE_VALUE` | VARCHAR2 |  | Nitelik değeri |
| `ID_FLEX_NUM` | NUMBER |  | Esnek alan yapı numarası |
| `SEGMENT_ATTRIBUTE_TYPE` | VARCHAR2 |  | Segment niteliği türü |
| `APPLICATION_ID` | NUMBER |  | Uygulama kimliği |
| `ID_FLEX_CODE` | VARCHAR2 |  | Anahtar esnek alan kodu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `APPLICATION_ID` | [`FND_APPLICATION`](#fnd_application) | APPLICATION_ID ile eşleşir |

## FND_DESCRIPTIVE_FLEXS

Açıklayıcı esnek alanlar

> Sorgularda görülen, açıklaması yazılmayan alanlar: `CONTEXT_OVERRIDE_VALUE_SET_ID`, `CONTEXT_USER_OVERRIDE_FLAG`, `DEFAULT_CONTEXT_FIELD_NAME`, `FREEZE_FLEX_DEFINITION_FLAG`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `APPLICATION_ID` | NUMBER |  | Uygulama kimliği |
| `APPLICATION_TABLE_NAME` | VARCHAR2 |  | Uygulama tablosu |
| `CONTEXT_COLUMN_NAME` | VARCHAR2 |  | Bağlam sütunu |
| `DESCRIPTIVE_FLEXFIELD_NAME` | VARCHAR2 |  | Açıklayıcı esnek alan adı |
| `CONTEXT_REQUIRED_FLAG` | VARCHAR2 |  | Bağlam zorunlu mu? * |
| `PROTECTED_FLAG` | VARCHAR2 |  | Korumalı mı? * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `APPLICATION_ID` | [`FND_APPLICATION`](#fnd_application) | APPLICATION_ID ile eşleşir |

## FND_DESCR_FLEX_COLUMN_USAGES

Açıklayıcı esnek alan segmentleri

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `APPLICATION_COLUMN_NAME` | VARCHAR2 |  | Uygulama sütununun adı |
| `DESCRIPTIVE_FLEXFIELD_NAME` | VARCHAR2 |  | Açıklayıcı esnek alan adı |
| `ENABLED_FLAG` | VARCHAR2 |  | Etkin işareti |
| `END_USER_COLUMN_NAME` | VARCHAR2 |  | Kullanıcıya görünen ad |
| `APPLICATION_ID` | NUMBER |  | Uygulama kimliği |
| `DESCRIPTIVE_FLEX_CONTEXT_CODE` | VARCHAR2 |  | Esnek alan bağlamı |
| `FLEX_VALUE_SET_ID` | NUMBER |  | Değer kümesi |
| `COLUMN_SEQ_NUM` | NUMBER |  | Sütun sırası * |
| `REQUIRED_FLAG` | VARCHAR2 |  | Zorunlu mu? * |
| `SRW_PARAM` | VARCHAR2 |  | Rapor parametresi adı * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `APPLICATION_ID` | [`FND_APPLICATION`](#fnd_application) | APPLICATION_ID ile eşleşir |
| `FLEX_VALUE_SET_ID` | [`FND_FLEX_VALUE_SETS`](#fnd_flex_value_sets) | FLEX_VALUE_SET_ID ile eşleşir |

## FND_DESCR_FLEX_CONTEXTS

Açıklayıcı esnek alan bağlamları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `APPLICATION_ID` | NUMBER |  | Uygulama kimliği |
| `DESCRIPTIVE_FLEXFIELD_NAME` | VARCHAR2 |  | Açıklayıcı esnek alan adı |
| `DESCRIPTIVE_FLEX_CONTEXT_CODE` | VARCHAR2 |  | Esnek alan bağlamı |
| `ENABLED_FLAG` | VARCHAR2 |  | Etkin işareti |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `APPLICATION_ID` | [`FND_APPLICATION`](#fnd_application) | APPLICATION_ID ile eşleşir |

## FND_MENUS

Menüler

**Birincil anahtar:** `MENU_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `MENU_ID` | NUMBER |  | Menü |
| `MENU_NAME` | VARCHAR2 |  | Menü adı |
| `TYPE` | VARCHAR2 |  | Tür * |

## FND_MENU_ENTRIES

Menü öğeleri

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `MENU_ID` | NUMBER |  | Menü |
| `FUNCTION_ID` | NUMBER |  | İşlev |
| `SUB_MENU_ID` | NUMBER |  | Alt menü |
| `ENTRY_SEQUENCE` | NUMBER |  | Menü sırası * |
| `GRANT_FLAG` | VARCHAR2 |  | Yetki verilsin mi? * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `MENU_ID` | [`FND_MENUS`](#fnd_menus) | MENU_ID ile eşleşir |
| `FUNCTION_ID` | [`FND_FORM_FUNCTIONS`](#fnd_form_functions) | FUNCTION_ID ile eşleşir |

## FND_FORM_FUNCTIONS

Form işlevleri

> Sorgularda görülen, açıklaması yazılmayan alanlar: `IREP_CLASS_ID`, `IREP_DESCRIPTION`, `IREP_METHOD_NAME`, `IREP_SCOPE`

**Birincil anahtar:** `FUNCTION_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `FUNCTION_ID` | NUMBER |  | İşlev |
| `FUNCTION_NAME` | VARCHAR2 |  | İşlev adı |
| `FORM_ID` | NUMBER |  | Form |
| `TYPE` | VARCHAR2 |  | Tür * |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |
| `LAST_UPDATED_BY` | NUMBER |  | Son değiştiren kullanıcı |
| `LAST_UPDATE_DATE` | DATE |  | Son değişiklik tarihi |

## FND_FORM

Formlar

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `FORM_ID` | NUMBER |  | Form |
| `FORM_NAME` | VARCHAR2 |  | Form adı |
| `APPLICATION_ID` | NUMBER |  | Uygulama kimliği |
| `DESCRIPTION` | VARCHAR2 |  | Açıklama * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `APPLICATION_ID` | [`FND_APPLICATION`](#fnd_application) | APPLICATION_ID ile eşleşir |

## FND_FORM_CUSTOM_RULES

Form kişiselleştirme kuralları

> Sorgularda görülen, açıklaması yazılmayan alanlar: `FIRE_IN_ENTER_QUERY`, `RULE_KEY`, `RULE_TYPE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `FORM_NAME` | VARCHAR2 |  | Form adı |
| `CONDITION` | VARCHAR2 |  | Koşul |
| `DESCRIPTION` | VARCHAR2 |  | Açıklama |
| `ENABLED` | VARCHAR2 |  | Etkin |
| `SEQUENCE` | NUMBER |  | Sıra |
| `TRIGGER_EVENT` | VARCHAR2 |  | Tetikleyen olay |
| `FUNCTION_NAME` | VARCHAR2 |  | İşlev adı |
| `ID` | NUMBER |  | Kimlik |
| `TRIGGER_OBJECT` | VARCHAR2 |  | Tetikleyen nesne |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |

## FND_ATTACHED_DOCUMENTS

Kayıtlara bağlı ekler

**Birincil anahtar:** `ATTACHED_DOCUMENT_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ATTACHED_DOCUMENT_ID` | NUMBER |  | Ek bağlantısı |
| `ENTITY_NAME` | VARCHAR2 |  | Varlık (kuruluş) adı |
| `PK1_VALUE` | VARCHAR2 |  | Kayıt anahtarı 1 |
| `DOCUMENT_ID` | NUMBER |  | Belge |
| `PK2_VALUE` | VARCHAR2 |  | Kayıt anahtarı 2 |
| `SEQ_NUM` | NUMBER |  | Sıra no |
| `PK3_VALUE` | VARCHAR2 |  | Kayıt anahtarı 3 |
| `PK4_VALUE` | VARCHAR2 |  | Kayıt anahtarı 4 |
| `PK5_VALUE` | VARCHAR2 |  | Kayıt anahtarı 5 |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `DOCUMENT_ID` | [`FND_DOCUMENTS`](#fnd_documents) | DOCUMENT_ID ile eşleşir |

## FND_DOCUMENTS

Ek belgeler

> Sorgularda görülen, açıklaması yazılmayan alanlar: `DM_NODE`, `PROGRAM_ID`, `PUBLISH_FLAG`, `SECURITY_ID`, `SECURITY_TYPE`, `USAGE_TYPE`

**Birincil anahtar:** `DOCUMENT_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DOCUMENT_ID` | NUMBER |  | Belge |
| `CATEGORY_ID` | NUMBER |  | Kategori |
| `DATATYPE_ID` | NUMBER |  | Veri türü kimliği |
| `MEDIA_ID` | NUMBER |  | Ortam (dosya) kimliği |
| `FILE_NAME` | VARCHAR2 |  | Dosya adı |
| `URL` | VARCHAR2 |  | Web adresi |
| `END_DATE_ACTIVE` | DATE |  | Etkinliğin bitiş tarihi |
| `PROGRAM_APPLICATION_ID` | NUMBER |  | Programın uygulaması |
| `PROGRAM_UPDATE_DATE` | DATE |  | Programın güncelleme tarihi |
| `REQUEST_ID` | NUMBER |  | Eşzamanlı istek |
| `START_DATE_ACTIVE` | DATE |  | Etkinliğin başlangıç tarihi |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `MEDIA_ID` | [`FND_LOBS`](#fnd_lobs) | FILE_ID ile eşleşir |
| `PROGRAM_APPLICATION_ID` | [`FND_APPLICATION`](#fnd_application) | APPLICATION_ID ile eşleşir |

## FND_LOBS

Yüklenen dosyalar

> Sorgularda görülen, açıklaması yazılmayan alanlar: `ORACLE_CHARSET`, `PROGRAM_TAG`

**Birincil anahtar:** `FILE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `FILE_ID` | NUMBER |  | Dosya kimliği |
| `FILE_NAME` | VARCHAR2 |  | Dosya adı |
| `FILE_DATA` | BLOB |  | Dosya içeriği |
| `FILE_CONTENT_TYPE` | VARCHAR2 |  | Dosya türü |
| `FILE_FORMAT` | VARCHAR2 |  | Dosya biçimi |
| `PROGRAM_NAME` | VARCHAR2 |  | Program adı |
| `UPLOAD_DATE` | DATE |  | Yükleme tarihi |
| `EXPIRATION_DATE` | DATE |  | Son geçerlilik tarihi |
| `LANGUAGE` | VARCHAR2 |  | Dil |

## FND_DOCUMENT_SEQUENCES

Belge numara serileri

> Sorgularda görülen, açıklaması yazılmayan alanlar: `AUDIT_TABLE_NAME`, `MESSAGE_FLAG`

**Birincil anahtar:** `DOC_SEQUENCE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DOC_SEQUENCE_ID` | NUMBER |  | Belge numara serisi |
| `NAME` | VARCHAR2 |  | Ad |
| `INITIAL_VALUE` | VARCHAR2 |  | Başlangıç değeri |
| `DB_SEQUENCE_NAME` | VARCHAR2 |  | Veritabanı sıra adı |
| `APPLICATION_ID` | NUMBER |  | Uygulama kimliği |
| `END_DATE` | DATE |  | Bitiş tarihi |
| `START_DATE` | DATE |  | Başlangıç tarihi |
| `TABLE_NAME` | VARCHAR2 |  | Tablo adı |
| `TYPE` | VARCHAR2 |  | Tür |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |
| `LAST_UPDATED_BY` | NUMBER |  | Son değiştiren kullanıcı |
| `LAST_UPDATE_DATE` | DATE |  | Son değişiklik tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `APPLICATION_ID` | [`FND_APPLICATION`](#fnd_application) | APPLICATION_ID ile eşleşir |

## FND_LOGINS

Oturum açma kayıtları

> Sorgularda görülen, açıklaması yazılmayan alanlar: `TERMINAL_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `START_TIME` | DATE |  | Başlangıç saati |
| `USER_ID` | NUMBER |  | Kullanıcı kimliği |
| `END_TIME` | DATE |  | Bitiş saati |
| `LOGIN_ID` | NUMBER |  | Oturum açma kaydı |
| `LOGIN_TYPE` | VARCHAR2 |  | Oturum türü |
| `PID` | VARCHAR2 |  | Süreç numarası (Oracle) * |
| `SPID` | VARCHAR2 |  | Sunucudaki süreç numarası * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `USER_ID` | [`FND_USER`](#fnd_user) | USER_ID ile eşleşir |

## FND_LOG_MESSAGES

Sistem günlüğü mesajları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOG_SEQUENCE` | NUMBER |  | Günlük sırası * |
| `TIMESTAMP` | DATE |  | Zaman * |
| `MODULE` | VARCHAR2 |  | Program modülü * |
| `LOG_LEVEL` | NUMBER |  | Günlük düzeyi * |
| `MESSAGE_TEXT` | VARCHAR2 |  | Mesaj metni * |
| `USER_ID` | NUMBER |  | Kullanıcı kimliği * |
| `TRANSACTION_CONTEXT_ID` | NUMBER |  | İşlem bağlamı * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `USER_ID` | [`FND_USER`](#fnd_user) | USER_ID ile eşleşir |

## FND_NEW_MESSAGES

Uygulama mesajları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `MESSAGE_NAME` | VARCHAR2 |  | Mesaj adı |
| `APPLICATION_ID` | NUMBER |  | Uygulama kimliği |
| `LANGUAGE_CODE` | VARCHAR2 |  | Dil kodu |
| `MESSAGE_TEXT` | VARCHAR2 |  | Mesaj metni |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `APPLICATION_ID` | [`FND_APPLICATION`](#fnd_application) | APPLICATION_ID ile eşleşir |

## FND_TABLES

Uygulama tablolarının sözlüğü

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `APPLICATION_ID` | NUMBER |  | Uygulama kimliği |
| `TABLE_ID` | NUMBER |  | Tablo kimliği |
| `TABLE_NAME` | VARCHAR2 |  | Tablo adı |
| `DESCRIPTION` | VARCHAR2 |  | Açıklama * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `APPLICATION_ID` | [`FND_APPLICATION`](#fnd_application) | APPLICATION_ID ile eşleşir |

## FND_COLUMNS

Tablo sütunlarının sözlüğü

> Sorgularda görülen, açıklaması yazılmayan alanlar: `CHAR_LENGTH`, `COLUMN_SEQUENCE`, `COLUMN_TYPE`, `DATA_PRECISION`, `DATA_TYPE`, `NULLABLE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `COLUMN_NAME` | VARCHAR2 |  | Sütun adı |
| `APPLICATION_ID` | NUMBER |  | Uygulama kimliği |
| `COLUMN_ID` | NUMBER |  | Sütun kimliği |
| `TABLE_ID` | NUMBER |  | Tablo kimliği |
| `DESCRIPTION` | VARCHAR2 |  | Açıklama |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |
| `LAST_UPDATED_BY` | NUMBER |  | Son değiştiren kullanıcı |
| `LAST_UPDATE_DATE` | DATE |  | Son değişiklik tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `APPLICATION_ID` | [`FND_APPLICATION`](#fnd_application) | APPLICATION_ID ile eşleşir |

## FND_PRODUCT_INSTALLATIONS

Kurulu ürünler ve yama düzeyi

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `APPLICATION_ID` | NUMBER |  | Uygulama kimliği |
| `ORACLE_ID` | NUMBER |  | Veritabanı kullanıcısı |
| `STATUS` | VARCHAR2 |  | Durum (I kurulu, S paylaşımlı, N kurulu değil) |
| `PATCH_LEVEL` | VARCHAR2 |  | Yama düzeyi |
| `PRODUCT_VERSION` | VARCHAR2 |  | Ürün sürümü |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `APPLICATION_ID` | [`FND_APPLICATION`](#fnd_application) | APPLICATION_ID ile eşleşir |

## FND_NODES

Sunucular

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `NODE_NAME` | VARCHAR2 |  | Sunucu adı |
| `SERVER_ADDRESS` | VARCHAR2 |  | Sunucu adresi |
| `WEBHOST` | VARCHAR2 |  | Web sunucusunun adı |
| `NODE_ID` | NUMBER |  | Sunucu kimliği * |
| `SUPPORT_CP` | VARCHAR2 |  | Eşzamanlı işlem sunucusu mu? * |
| `SUPPORT_WEB` | VARCHAR2 |  | Web sunucusu mu? * |
| `SUPPORT_ADMIN` | VARCHAR2 |  | Yönetim sunucusu mu? * |
| `SUPPORT_DB` | VARCHAR2 |  | Veritabanı sunucusu mu? * |
| `STATUS` | VARCHAR2 |  | Durum * |

## XDO_TEMPLATES_B

BI Publisher şablonları

> Sorgularda görülen, açıklaması yazılmayan alanlar: `DS_APP_SHORT_NAME`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `APPLICATION_SHORT_NAME` | VARCHAR2 |  | Uygulama kısa adı * |
| `DATA_SOURCE_CODE` | VARCHAR2 |  | Veri tanımı kodu * |
| `TEMPLATE_CODE` | VARCHAR2 |  | Şablon kodu * |
| `TEMPLATE_ID` | NUMBER |  | Şablon * |
| `TEMPLATE_TYPE_CODE` | VARCHAR2 |  | Şablon türü * |
| `CREATED_BY` | NUMBER |  | Oluşturan kullanıcı |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |
| `LAST_UPDATE_DATE` | DATE |  | Son değişiklik tarihi |

## WF_ITEMS

İş akışı süreçleri

**Birincil anahtar:** `ITEM_TYPE`, `ITEM_KEY`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ITEM_TYPE` | VARCHAR2 |  | Stok veya iş akışı türü |
| `ITEM_KEY` | VARCHAR2 |  | İş akışı anahtarı |
| `END_DATE` | DATE |  | Bitiş tarihi |
| `BEGIN_DATE` | DATE |  | Başlama tarihi |
| `PARENT_ITEM_KEY` | VARCHAR2 |  | Üst iş akışı anahtarı |
| `PARENT_ITEM_TYPE` | VARCHAR2 |  | Üst iş akışı türü |
| `ROOT_ACTIVITY` | VARCHAR2 |  | Kök aktivite |
| `OWNER_ROLE` | VARCHAR2 |  | Sahip rol |
| `USER_KEY` | VARCHAR2 |  | Kullanıcı anahtarı |

## WF_NOTIFICATIONS

İş akışı bildirimleri (onaylar)

> Sorgularda görülen, açıklaması yazılmayan alanlar: `RESPONDER`

**Birincil anahtar:** `NOTIFICATION_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `NOTIFICATION_ID` | NUMBER |  | Bildirim |
| `MESSAGE_TYPE` | VARCHAR2 |  | Mesaj türü |
| `STATUS` | VARCHAR2 |  | Durum (OPEN açık, CLOSED kapalı, CANCELED iptal) |
| `SUBJECT` | VARCHAR2 |  | Konu |
| `MESSAGE_NAME` | VARCHAR2 |  | Mesaj adı |
| `BEGIN_DATE` | DATE |  | Başlama tarihi |
| `RECIPIENT_ROLE` | VARCHAR2 |  | Alıcı rol |
| `END_DATE` | DATE |  | Bitiş tarihi |
| `FROM_USER` | VARCHAR2 |  | Gönderen kullanıcı |
| `TO_USER` | VARCHAR2 |  | Alıcı kullanıcı |
| `DUE_DATE` | DATE |  | Vade tarihi |
| `FROM_ROLE` | VARCHAR2 |  | Gönderen rol |
| `ITEM_KEY` | VARCHAR2 |  | İş akışı anahtarı |
| `MAIL_STATUS` | VARCHAR2 |  | E-posta gönderim durumu |
| `CONTEXT` | VARCHAR2 |  | Bağlam |
| `LANGUAGE` | VARCHAR2 |  | Dil |
| `MORE_INFO_ROLE` | VARCHAR2 |  | Bilgi istenen rol |
| `ORIGINAL_RECIPIENT` | VARCHAR2 |  | Asıl alıcı |
| `PRIORITY` | NUMBER |  | Öncelik |
| `SENT_DATE` | DATE |  | Gönderim tarihi |
| `USER_KEY` | VARCHAR2 |  | Kullanıcı anahtarı * |

## WF_ITEM_ACTIVITY_STATUSES

İş akışı adımlarının durumu

> Sorgularda görülen, açıklaması yazılmayan alanlar: `ASSIGNED_USER`, `ERROR_NAME`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ACTIVITY_STATUS` | VARCHAR2 |  | Aktivitenin durumu |
| `ITEM_KEY` | VARCHAR2 |  | İş akışı anahtarı |
| `PROCESS_ACTIVITY` | VARCHAR2 |  | Süreç aktivitesi |
| `ACTIVITY_RESULT_CODE` | VARCHAR2 |  | Aktivite sonucu |
| `ITEM_TYPE` | VARCHAR2 |  | Stok veya iş akışı türü |
| `BEGIN_DATE` | DATE |  | Başlama tarihi |
| `ERROR_MESSAGE` | VARCHAR2 |  | Hata mesajı |
| `ERROR_STACK` | VARCHAR2 |  | Hata ayrıntısı |
| `DUE_DATE` | DATE |  | Vade tarihi |
| `END_DATE` | DATE |  | Bitiş tarihi |
| `NOTIFICATION_ID` | NUMBER |  | Bildirim |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `NOTIFICATION_ID` | [`WF_NOTIFICATIONS`](#wf_notifications) | NOTIFICATION_ID ile eşleşir |

## WF_LOCAL_ROLES

İş akışı rolleri

> Sorgularda görülen, açıklaması yazılmayan alanlar: `PARTITION_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DISPLAY_NAME` | VARCHAR2 |  | Görünen ad |
| `NAME` | VARCHAR2 |  | Ad |
| `ORIG_SYSTEM` | VARCHAR2 |  | Rolün kaynağı |
| `ORIG_SYSTEM_ID` | NUMBER |  | Rolün kaynak kaydı |

## WF_USER_ROLE_ASSIGNMENTS

Kullanıcı ve rol eşleşmeleri

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `EFFECTIVE_END_DATE` | DATE |  | Geçerlilik bitiş tarihi |
| `EFFECTIVE_START_DATE` | DATE |  | Geçerlilik başlangıç tarihi |
| `ROLE_NAME` | VARCHAR2 |  | Rol adı |
| `USER_NAME` | VARCHAR2 |  | Kullanıcı adı |

## AD_BUGS

Uygulanan yamalar

**Birincil anahtar:** `BUG_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BUG_ID` | NUMBER |  | Yama kaydı |
| `BUG_NUMBER` | VARCHAR2 |  | Yama (bug) numarası * |
| `APPLICATION_SHORT_NAME` | VARCHAR2 |  | Uygulama kısa adı * |
| `LANGUAGE` | VARCHAR2 |  | Dil * |
| `CREATION_DATE` | DATE |  | Oluşturulma tarihi |

## AD_PATCH_RUNS

Yama çalıştırmaları

**Birincil anahtar:** `PATCH_RUN_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PATCH_RUN_ID` | NUMBER |  | Yama çalıştırması |
| `PATCH_DRIVER_ID` | NUMBER |  | Yama sürücüsü |
| `END_DATE` | DATE |  | Bitiş tarihi |
| `APPL_TOP_ID` | NUMBER |  | Uygulama dizini kaydı |
| `START_DATE` | DATE |  | Başlangıç tarihi * |
| `SUCCESS_FLAG` | VARCHAR2 |  | Başarılı mı? * |
