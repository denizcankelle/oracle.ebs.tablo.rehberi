# System Administration (FND)

[← Home](../README.md) · [Türkçe](../../moduller/22-sistem.md) · 58 tables

| Table | Description |
|---|---|
| [`FND_USER`](#fnd_user) | Users |
| [`FND_RESPONSIBILITY`](#fnd_responsibility) | Responsibilities |
| [`FND_RESPONSIBILITY_TL`](#fnd_responsibility_tl) | Responsibility names |
| [`FND_USER_RESP_GROUPS_DIRECT`](#fnd_user_resp_groups_direct) | Responsibilities assigned to users |
| [`FND_USER_RESP_GROUPS`](#fnd_user_resp_groups) | All responsibilities of a user |
| [`FND_APPLICATION`](#fnd_application) | Applications (modules) |
| [`FND_APPLICATION_TL`](#fnd_application_tl) | Application names |
| [`FND_CONCURRENT_REQUESTS`](#fnd_concurrent_requests) | Concurrent requests (reports) |
| [`FND_CONCURRENT_PROGRAMS`](#fnd_concurrent_programs) | Concurrent programs |
| [`FND_CONCURRENT_PROGRAMS_TL`](#fnd_concurrent_programs_tl) | Concurrent program names |
| [`FND_EXECUTABLES`](#fnd_executables) | Executables |
| [`FND_CONCURRENT_QUEUES`](#fnd_concurrent_queues) | Concurrent managers |
| [`FND_CONCURRENT_PROCESSES`](#fnd_concurrent_processes) | Concurrent manager processes |
| [`FND_REQUEST_GROUPS`](#fnd_request_groups) | Request groups |
| [`FND_REQUEST_GROUP_UNITS`](#fnd_request_group_units) | Programs in a request group |
| [`FND_REQUEST_SETS`](#fnd_request_sets) | Request sets |
| [`FND_CONC_RELEASE_CLASSES`](#fnd_conc_release_classes) | Request schedules |
| [`FND_PROFILE_OPTIONS`](#fnd_profile_options) | Profile options |
| [`FND_PROFILE_OPTIONS_TL`](#fnd_profile_options_tl) | Profile option names |
| [`FND_PROFILE_OPTION_VALUES`](#fnd_profile_option_values) | Profile option values |
| [`FND_LOOKUP_VALUES`](#fnd_lookup_values) | Lookup values |
| [`FND_LOOKUP_TYPES`](#fnd_lookup_types) | Lookup types |
| [`FND_FLEX_VALUE_SETS`](#fnd_flex_value_sets) | Value sets |
| [`FND_FLEX_VALUES`](#fnd_flex_values) | Values of a value set |
| [`FND_FLEX_VALUES_TL`](#fnd_flex_values_tl) | Value descriptions |
| [`FND_FLEX_VALIDATION_TABLES`](#fnd_flex_validation_tables) | Table-validated value sets |
| [`FND_FLEX_VALUE_NORM_HIERARCHY`](#fnd_flex_value_norm_hierarchy) | Parent and child value ranges |
| [`FND_ID_FLEXS`](#fnd_id_flexs) | Key flexfields |
| [`FND_ID_FLEX_STRUCTURES`](#fnd_id_flex_structures) | Key flexfield structures |
| [`FND_ID_FLEX_SEGMENTS`](#fnd_id_flex_segments) | Key flexfield segments |
| [`FND_SEGMENT_ATTRIBUTE_VALUES`](#fnd_segment_attribute_values) | Segment qualifiers (balancing, natural account) |
| [`FND_DESCRIPTIVE_FLEXS`](#fnd_descriptive_flexs) | Descriptive flexfields |
| [`FND_DESCR_FLEX_COLUMN_USAGES`](#fnd_descr_flex_column_usages) | Descriptive flexfield segments |
| [`FND_DESCR_FLEX_CONTEXTS`](#fnd_descr_flex_contexts) | Descriptive flexfield contexts |
| [`FND_MENUS`](#fnd_menus) | Menus |
| [`FND_MENU_ENTRIES`](#fnd_menu_entries) | Menu entries |
| [`FND_FORM_FUNCTIONS`](#fnd_form_functions) | Form functions |
| [`FND_FORM`](#fnd_form) | Forms |
| [`FND_FORM_CUSTOM_RULES`](#fnd_form_custom_rules) | Form personalization rules |
| [`FND_ATTACHED_DOCUMENTS`](#fnd_attached_documents) | Attachments linked to records |
| [`FND_DOCUMENTS`](#fnd_documents) | Attached documents |
| [`FND_LOBS`](#fnd_lobs) | Uploaded files |
| [`FND_DOCUMENT_SEQUENCES`](#fnd_document_sequences) | Document sequences |
| [`FND_LOGINS`](#fnd_logins) | Login records |
| [`FND_LOG_MESSAGES`](#fnd_log_messages) | System log messages |
| [`FND_NEW_MESSAGES`](#fnd_new_messages) | Application messages |
| [`FND_TABLES`](#fnd_tables) | Dictionary of application tables |
| [`FND_COLUMNS`](#fnd_columns) | Dictionary of table columns |
| [`FND_PRODUCT_INSTALLATIONS`](#fnd_product_installations) | Installed products and patch level |
| [`FND_NODES`](#fnd_nodes) | Server nodes |
| [`XDO_TEMPLATES_B`](#xdo_templates_b) | BI Publisher templates |
| [`WF_ITEMS`](#wf_items) | Workflow processes |
| [`WF_NOTIFICATIONS`](#wf_notifications) | Workflow notifications (approvals) |
| [`WF_ITEM_ACTIVITY_STATUSES`](#wf_item_activity_statuses) | Workflow activity statuses |
| [`WF_LOCAL_ROLES`](#wf_local_roles) | Workflow roles |
| [`WF_USER_ROLE_ASSIGNMENTS`](#wf_user_role_assignments) | User role assignments |
| [`AD_BUGS`](#ad_bugs) | Applied patches |
| [`AD_PATCH_RUNS`](#ad_patch_runs) | Patch runs |

## FND_USER

Users

> Fields seen in queries, without a description: `USER_IDX`, `USER_PASSWORD`

**Primary key:** `USER_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `USER_ID` | NUMBER |  | User |
| `USER_NAME` | VARCHAR2 |  | User name |
| `DESCRIPTION` | VARCHAR2 |  | Description |
| `EMAIL_ADDRESS` | VARCHAR2 |  | Email address |
| `EMPLOYEE_ID` | NUMBER |  | Employee |
| `END_DATE` | DATE |  | End date |
| `START_DATE` | DATE |  | Start date |
| `LAST_LOGON_DATE` | DATE |  | Last logon date |
| `ENCRYPTED_USER_PASSWORD` | VARCHAR2 |  | Encrypted user password |
| `PERSON_PARTY_ID` | NUMBER |  | Person party |
| `ENCRYPTED_FOUNDATION_PASSWORD` | VARCHAR2 |  | Encrypted foundation password |
| `CREATED_BY` | NUMBER |  | Created by |
| `CREATION_DATE` | DATE |  | Creation date |
| `LAST_UPDATED_BY` | NUMBER |  | Last updated by |
| `LAST_UPDATE_DATE` | DATE |  | Last update date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `EMPLOYEE_ID` | [`PER_ALL_PEOPLE_F`](20-insan-kaynaklari.md#per_all_people_f) | matches PERSON_ID |
| `CREATED_BY` | [`FND_USER`](#fnd_user) | matches USER_ID (same table) |
| `LAST_UPDATED_BY` | [`FND_USER`](#fnd_user) | matches USER_ID (same table) |

## FND_RESPONSIBILITY

Responsibilities

> Fields seen in queries, without a description: `WEB_AGENT_NAME`, `WEB_HOST_NAME`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `RESPONSIBILITY_ID` | NUMBER |  | Responsibility |
| `APPLICATION_ID` | NUMBER |  | Application |
| `RESPONSIBILITY_KEY` | VARCHAR2 |  | Responsibility key |
| `END_DATE` | DATE |  | End date |
| `MENU_ID` | NUMBER |  | Menu |
| `START_DATE` | DATE |  | Start date |
| `REQUEST_GROUP_ID` | NUMBER |  | Request group |
| `GROUP_APPLICATION_ID` | NUMBER |  | Group application |
| `DATA_GROUP_APPLICATION_ID` | NUMBER |  | Data group application |
| `DATA_GROUP_ID` | NUMBER |  | Data group |
| `VERSION` | VARCHAR2 |  | Version |
| `CREATED_BY` | NUMBER |  | Created by |
| `CREATION_DATE` | DATE |  | Creation date |
| `LAST_UPDATE_DATE` | DATE |  | Last update date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `APPLICATION_ID` | [`FND_APPLICATION`](#fnd_application) | matches APPLICATION_ID |
| `MENU_ID` | [`FND_MENUS`](#fnd_menus) | matches MENU_ID |

## FND_RESPONSIBILITY_TL

Responsibility names

> There is one row per language: filter on `LANGUAGE = USERENV('LANG')`.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `RESPONSIBILITY_NAME` | VARCHAR2 |  | Responsibility name |
| `RESPONSIBILITY_ID` | NUMBER |  | Responsibility |
| `LANGUAGE` | VARCHAR2 |  | Language |
| `APPLICATION_ID` | NUMBER |  | Application |
| `DESCRIPTION` | VARCHAR2 |  | Description |
| `CREATED_BY` | NUMBER |  | Created by |
| `CREATION_DATE` | DATE |  | Creation date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `APPLICATION_ID` | [`FND_APPLICATION`](#fnd_application) | matches APPLICATION_ID |

## FND_USER_RESP_GROUPS_DIRECT

Responsibilities assigned to users

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `USER_ID` | NUMBER |  | User |
| `END_DATE` | DATE |  | End date |
| `RESPONSIBILITY_ID` | NUMBER |  | Responsibility |
| `START_DATE` | DATE |  | Start date |
| `DESCRIPTION` | VARCHAR2 |  | Description |
| `RESPONSIBILITY_APPLICATION_ID` | NUMBER |  | Responsibility application |
| `SECURITY_GROUP_ID` | NUMBER |  | Security group |
| `CREATED_BY` | NUMBER |  | Created by |
| `CREATION_DATE` | DATE |  | Creation date |
| `LAST_UPDATED_BY` | NUMBER |  | Last updated by |
| `LAST_UPDATE_DATE` | DATE |  | Last update date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `USER_ID` | [`FND_USER`](#fnd_user) | matches USER_ID |
| `RESPONSIBILITY_APPLICATION_ID` | [`FND_APPLICATION`](#fnd_application) | matches APPLICATION_ID |

## FND_USER_RESP_GROUPS

All responsibilities of a user

> Fields seen in queries, without a description: `TERM`, `TO`, `UAT`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `RESPONSIBILITY_ID` | NUMBER |  | Responsibility |
| `USER_ID` | NUMBER |  | User |
| `RESPONSIBILITY_APPLICATION_ID` | NUMBER |  | Responsibility application |
| `END_DATE` | DATE |  | End date |
| `START_DATE` | DATE |  | Start date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `USER_ID` | [`FND_USER`](#fnd_user) | matches USER_ID |
| `RESPONSIBILITY_APPLICATION_ID` | [`FND_APPLICATION`](#fnd_application) | matches APPLICATION_ID |

## FND_APPLICATION

Applications (modules)

**Primary key:** `APPLICATION_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `APPLICATION_ID` | NUMBER |  | Application |
| `APPLICATION_SHORT_NAME` | VARCHAR2 |  | Application short name |
| `BASEPATH` | VARCHAR2 |  | File base path |
| `PRODUCT_CODE` | VARCHAR2 |  | Product code |
| `CREATED_BY` | NUMBER |  | Created by |
| `CREATION_DATE` | DATE |  | Creation date |
| `LAST_UPDATED_BY` | NUMBER |  | Last updated by |
| `LAST_UPDATE_DATE` | DATE |  | Last update date |

## FND_APPLICATION_TL

Application names

> There is one row per language: filter on `LANGUAGE = USERENV('LANG')`.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `APPLICATION_ID` | NUMBER |  | Application |
| `APPLICATION_NAME` | VARCHAR2 |  | Application name |
| `LANGUAGE` | VARCHAR2 |  | Language |
| `DESCRIPTION` | VARCHAR2 |  | Description * |
| `CREATION_DATE` | DATE |  | Creation date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `APPLICATION_ID` | [`FND_APPLICATION`](#fnd_application) | matches APPLICATION_ID |

## FND_CONCURRENT_REQUESTS

Concurrent requests (reports)

> Fields seen in queries, without a description: `ARGUMENT10`, `ARGUMENT11`, `ARGUMENT12`, `ARGUMENT13`, `ARGUMENT14`, `ARGUMENT15`, `ARGUMENT16`, `ARGUMENT17`, `ARGUMENT18`, `ARGUMENT19`, `ARGUMENT20`, `ARGUMENT21`, `ARGUMENT22`, `ARGUMENT23`, `ARGUMENT24`, `ARGUMENT25`, `ARGUMENT4`, `ARGUMENT5`, `ARGUMENT6`, `ARGUMENT7`, `ARGUMENT8`, `ARGUMENT9`, `COMPLETION_CODE`, `LOGFILE_NODE_NAME`, `NON_CONFLICT_WAIT_SECONDS`, `NUMBER_OF_ARGUMENTS`, `NUMBER_OF_COPIES`, `PRINTER`, `PRINT_STYLE`, `RESUBMIT_INTERVAL`, `RESUBMIT_INTERVAL_TYPE_CODE`, `RESUBMIT_INTERVAL_UNIT_CODE`, `RESUB_COUNT`, `ROOT_REQUEST_ID`, `WAIT_SECONDS`

**Primary key:** `REQUEST_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `REQUEST_ID` | NUMBER |  | Request |
| `PHASE_CODE` | VARCHAR2 |  | Phase (P pending, R running, C completed, I inactive) |
| `CONCURRENT_PROGRAM_ID` | NUMBER |  | Concurrent program |
| `REQUESTED_BY` | NUMBER |  | Requested by |
| `STATUS_CODE` | VARCHAR2 |  | Outcome (C normal, G warning, E error, X terminated, D cancelled, H on hold, W paused) |
| `ACTUAL_START_DATE` | DATE |  | Actual start date |
| `PROGRAM_APPLICATION_ID` | NUMBER |  | Program application |
| `ACTUAL_COMPLETION_DATE` | DATE |  | Actual completion date |
| `DESCRIPTION` | VARCHAR2 |  | Description |
| `REQUEST_DATE` | DATE |  | Request date |
| `COMPLETION_TEXT` | VARCHAR2 |  | Completion text |
| `ARGUMENT_TEXT` | VARCHAR2 |  | Argument text |
| `HOLD_FLAG` | VARCHAR2 |  | Hold flag |
| `REQUESTED_START_DATE` | DATE |  | Requested start date |
| `RESPONSIBILITY_ID` | NUMBER |  | Responsibility |
| `LOGFILE_NAME` | VARCHAR2 |  | Log file name |
| `OUTFILE_NAME` | VARCHAR2 |  | Output file name |
| `CONTROLLING_MANAGER` | VARCHAR2 |  | Controlling manager |
| `RELEASE_CLASS_ID` | NUMBER |  | Release class |
| `ARGUMENT1` | VARCHAR2 |  | Argument 1 |
| `PARENT_REQUEST_ID` | NUMBER |  | Parent request |
| `RELEASE_CLASS_APP_ID` | NUMBER |  | Release class application |
| `ARGUMENT2` | VARCHAR2 |  | Argument 2 |
| `ARGUMENT3` | VARCHAR2 |  | Argument 3 |
| `CONFLICT_WAIT_SECONDS` | NUMBER |  | Conflict wait seconds |
| `CRM_RELEASE_DATE` | DATE |  | CRM release date |
| `CRM_TSTMP` | DATE |  | CRM timestamp |
| `INCREMENT_DATES` | VARCHAR2 |  | Increment dates |
| `LFILE_SIZE` | NUMBER |  | Log file size |
| `OFILE_SIZE` | NUMBER |  | Output file size |
| `ORACLE_PROCESS_ID` | NUMBER |  | Operating system process |
| `ORACLE_SESSION_ID` | NUMBER |  | Database session |
| `REQUEST_TYPE` | VARCHAR2 |  | Request type |
| `RESPONSIBILITY_APPLICATION_ID` | NUMBER |  | Responsibility application |
| `OS_PROCESS_ID` | NUMBER |  | Operating system process |
| `PRIORITY` | NUMBER |  | Priority |
| `ENABLE_TRACE` | VARCHAR2 |  | Enable trace * |
| `LAST_UPDATED_BY` | NUMBER |  | Last updated by |
| `LAST_UPDATE_DATE` | DATE |  | Last update date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `REQUESTED_BY` | [`FND_USER`](#fnd_user) | matches USER_ID |
| `PROGRAM_APPLICATION_ID` | [`FND_APPLICATION`](#fnd_application) | matches APPLICATION_ID |
| `PARENT_REQUEST_ID` | [`FND_CONCURRENT_REQUESTS`](#fnd_concurrent_requests) | matches REQUEST_ID (same table) |
| `RESPONSIBILITY_APPLICATION_ID` | [`FND_APPLICATION`](#fnd_application) | matches APPLICATION_ID |

## FND_CONCURRENT_PROGRAMS

Concurrent programs

> Fields seen in queries, without a description: `EXECUTABLE_APPLICATION_ID`, `EXECUTION_OPTIONS`, `OUTPUT_FILE_TYPE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CONCURRENT_PROGRAM_ID` | NUMBER |  | Concurrent program |
| `CONCURRENT_PROGRAM_NAME` | VARCHAR2 |  | Concurrent program name |
| `APPLICATION_ID` | NUMBER |  | Application |
| `ENABLED_FLAG` | VARCHAR2 |  | Enabled flag |
| `EXECUTABLE_ID` | NUMBER |  | Executable |
| `EXECUTION_METHOD_CODE` | VARCHAR2 |  | Execution method |
| `ENABLE_TRACE` | VARCHAR2 |  | Enable trace |
| `CREATED_BY` | NUMBER |  | Created by |
| `CREATION_DATE` | DATE |  | Creation date |
| `LAST_UPDATED_BY` | NUMBER |  | Last updated by |
| `LAST_UPDATE_DATE` | DATE |  | Last update date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `APPLICATION_ID` | [`FND_APPLICATION`](#fnd_application) | matches APPLICATION_ID |

## FND_CONCURRENT_PROGRAMS_TL

Concurrent program names

> There is one row per language: filter on `LANGUAGE = USERENV('LANG')`.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `USER_CONCURRENT_PROGRAM_NAME` | VARCHAR2 |  | User concurrent program name |
| `CONCURRENT_PROGRAM_ID` | NUMBER |  | Concurrent program |
| `LANGUAGE` | VARCHAR2 |  | Language |
| `APPLICATION_ID` | NUMBER |  | Application |
| `DESCRIPTION` | VARCHAR2 |  | Description |
| `CREATED_BY` | NUMBER |  | Created by |
| `CREATION_DATE` | DATE |  | Creation date |
| `LAST_UPDATE_DATE` | DATE |  | Last update date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `APPLICATION_ID` | [`FND_APPLICATION`](#fnd_application) | matches APPLICATION_ID |

## FND_EXECUTABLES

Executables

> Fields seen in queries, without a description: `SUBROUTINE_NAME`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `APPLICATION_ID` | NUMBER |  | Application |
| `EXECUTABLE_ID` | NUMBER |  | Executable |
| `EXECUTION_FILE_NAME` | VARCHAR2 |  | Execution file name |
| `EXECUTABLE_NAME` | VARCHAR2 |  | Executable name |
| `EXECUTION_METHOD_CODE` | VARCHAR2 |  | Execution method |
| `CREATED_BY` | NUMBER |  | Created by |
| `CREATION_DATE` | DATE |  | Creation date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `APPLICATION_ID` | [`FND_APPLICATION`](#fnd_application) | matches APPLICATION_ID |

## FND_CONCURRENT_QUEUES

Concurrent managers

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CONCURRENT_QUEUE_ID` | NUMBER |  | Concurrent queue |
| `APPLICATION_ID` | NUMBER |  | Application |
| `CONCURRENT_QUEUE_NAME` | VARCHAR2 |  | Concurrent queue name |
| `MAX_PROCESSES` | NUMBER |  | Maximum number of processes * |
| `RUNNING_PROCESSES` | NUMBER |  | Number of running processes * |
| `ENABLED_FLAG` | VARCHAR2 |  | Enabled flag * |
| `CONTROL_CODE` | VARCHAR2 |  | Control code * |
| `NODE_NAME` | VARCHAR2 |  | Node name * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `APPLICATION_ID` | [`FND_APPLICATION`](#fnd_application) | matches APPLICATION_ID |

## FND_CONCURRENT_PROCESSES

Concurrent manager processes

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CONCURRENT_PROCESS_ID` | NUMBER |  | Concurrent process |
| `CONCURRENT_QUEUE_ID` | NUMBER |  | Concurrent queue |
| `QUEUE_APPLICATION_ID` | NUMBER |  | Queue application |
| `LOGFILE_NAME` | VARCHAR2 |  | Log file name |
| `OS_PROCESS_ID` | NUMBER |  | Operating system process |
| `PROCESS_STATUS_CODE` | VARCHAR2 |  | Process status |

## FND_REQUEST_GROUPS

Request groups

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `REQUEST_GROUP_NAME` | VARCHAR2 |  | Request group name |
| `APPLICATION_ID` | NUMBER |  | Application |
| `REQUEST_GROUP_ID` | NUMBER |  | Request group |
| `DESCRIPTION` | VARCHAR2 |  | Description |
| `REQUEST_GROUP_CODE` | VARCHAR2 |  | Request group code |
| `CREATED_BY` | NUMBER |  | Created by |
| `CREATION_DATE` | DATE |  | Creation date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `APPLICATION_ID` | [`FND_APPLICATION`](#fnd_application) | matches APPLICATION_ID |

## FND_REQUEST_GROUP_UNITS

Programs in a request group

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `REQUEST_UNIT_ID` | NUMBER |  | Request unit |
| `REQUEST_GROUP_ID` | NUMBER |  | Request group |
| `REQUEST_UNIT_TYPE` | VARCHAR2 |  | Request unit type |
| `UNIT_APPLICATION_ID` | NUMBER |  | Unit application |
| `APPLICATION_ID` | NUMBER |  | Application |
| `CREATED_BY` | NUMBER |  | Created by |
| `CREATION_DATE` | DATE |  | Creation date |
| `LAST_UPDATED_BY` | NUMBER |  | Last updated by |
| `LAST_UPDATE_DATE` | DATE |  | Last update date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `APPLICATION_ID` | [`FND_APPLICATION`](#fnd_application) | matches APPLICATION_ID |

## FND_REQUEST_SETS

Request sets

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `APPLICATION_ID` | NUMBER |  | Application |
| `END_DATE_ACTIVE` | DATE |  | End date active |
| `REQUEST_SET_ID` | NUMBER |  | Request set |
| `OWNER` | VARCHAR2 |  | Owner * |
| `REQUEST_SET_NAME` | VARCHAR2 |  | Request set name * |
| `START_DATE_ACTIVE` | DATE |  | Start date active * |
| `CREATED_BY` | NUMBER |  | Created by |
| `CREATION_DATE` | DATE |  | Creation date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `APPLICATION_ID` | [`FND_APPLICATION`](#fnd_application) | matches APPLICATION_ID |

## FND_CONC_RELEASE_CLASSES

Request schedules

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CLASS_INFO` | VARCHAR2 |  | Schedule details |
| `CLASS_TYPE` | VARCHAR2 |  | Class type |
| `RELEASE_CLASS_ID` | NUMBER |  | Release class |
| `APPLICATION_ID` | NUMBER |  | Application |
| `DATE2` | DATE |  | Date 2 |
| `DATE1` | DATE |  | Date 1 |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `APPLICATION_ID` | [`FND_APPLICATION`](#fnd_application) | matches APPLICATION_ID |

## FND_PROFILE_OPTIONS

Profile options

> Fields seen in queries, without a description: `SQL_TEXT`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PROFILE_OPTION_NAME` | VARCHAR2 |  | Profile option name |
| `PROFILE_OPTION_ID` | NUMBER |  | Profile option |
| `APPLICATION_ID` | NUMBER |  | Application |
| `SQL_VALIDATION` | VARCHAR2 |  | SQL validation |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `APPLICATION_ID` | [`FND_APPLICATION`](#fnd_application) | matches APPLICATION_ID |

## FND_PROFILE_OPTIONS_TL

Profile option names

> There is one row per language: filter on `LANGUAGE = USERENV('LANG')`.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PROFILE_OPTION_NAME` | VARCHAR2 |  | Profile option name |
| `USER_PROFILE_OPTION_NAME` | VARCHAR2 |  | User profile option name |
| `LANGUAGE` | VARCHAR2 |  | Language |
| `DESCRIPTION` | VARCHAR2 |  | Description * |

## FND_PROFILE_OPTION_VALUES

Profile option values

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PROFILE_OPTION_VALUE` | VARCHAR2 |  | Profile option value |
| `LEVEL_ID` | NUMBER |  | Level (10001 site, 10002 application, 10003 responsibility, 10004 user, 10005 server, 10006 organization) |
| `LEVEL_VALUE` | VARCHAR2 |  | Level value |
| `LEVEL_VALUE_APPLICATION_ID` | NUMBER |  | Level value application |
| `PROFILE_OPTION_ID` | NUMBER |  | Profile option |
| `APPLICATION_ID` | NUMBER |  | Application |
| `LEVEL_VALUE2` | VARCHAR2 |  | Level value 2 |
| `LAST_UPDATED_BY` | NUMBER |  | Last updated by |
| `LAST_UPDATE_DATE` | DATE |  | Last update date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `APPLICATION_ID` | [`FND_APPLICATION`](#fnd_application) | matches APPLICATION_ID |

## FND_LOOKUP_VALUES

Lookup values

> There is one row per language: filter on `LANGUAGE = USERENV('LANG')`.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `MEANING` | VARCHAR2 |  | Meaning |
| `LOOKUP_CODE` | VARCHAR2 |  | Lookup code |
| `LOOKUP_TYPE` | VARCHAR2 |  | Lookup type |
| `LANGUAGE` | VARCHAR2 |  | Language |
| `VIEW_APPLICATION_ID` | NUMBER |  | View application |
| `DESCRIPTION` | VARCHAR2 |  | Description |
| `SECURITY_GROUP_ID` | NUMBER |  | Security group |
| `SOURCE_LANG` | VARCHAR2 |  | Source language |
| `TAG` | VARCHAR2 |  | Tag |
| `ENABLED_FLAG` | VARCHAR2 |  | Enabled flag |
| `END_DATE_ACTIVE` | DATE |  | End date active |
| `START_DATE_ACTIVE` | DATE |  | Start date active |
| `CREATED_BY` | NUMBER |  | Created by |
| `CREATION_DATE` | DATE |  | Creation date |
| `LAST_UPDATED_BY` | NUMBER |  | Last updated by |
| `LAST_UPDATE_DATE` | DATE |  | Last update date |

## FND_LOOKUP_TYPES

Lookup types

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `APPLICATION_ID` | NUMBER |  | Application |
| `LOOKUP_TYPE` | VARCHAR2 |  | Lookup type |
| `VIEW_APPLICATION_ID` | NUMBER |  | View application * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `APPLICATION_ID` | [`FND_APPLICATION`](#fnd_application) | matches APPLICATION_ID |

## FND_FLEX_VALUE_SETS

Value sets

> Fields seen in queries, without a description: `DEPENDANT_DEFAULT_MEANING`, `DEPENDANT_DEFAULT_VALUE`, `LONGLIST_FLAG`, `NUMBER_PRECISION`, `NUMERIC_MODE_ENABLED_FLAG`, `UPPERCASE_ONLY_FLAG`

**Primary key:** `FLEX_VALUE_SET_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `FLEX_VALUE_SET_ID` | NUMBER |  | Value set |
| `FLEX_VALUE_SET_NAME` | VARCHAR2 |  | Value set name |
| `VALIDATION_TYPE` | VARCHAR2 |  | Validation type |
| `FORMAT_TYPE` | VARCHAR2 |  | Format type |
| `DESCRIPTION` | VARCHAR2 |  | Description |
| `PARENT_FLEX_VALUE_SET_ID` | NUMBER |  | Parent value set |
| `MAXIMUM_SIZE` | NUMBER |  | Maximum size |
| `SECURITY_ENABLED_FLAG` | VARCHAR2 |  | Security enabled flag |
| `PROTECTED_FLAG` | VARCHAR2 |  | Protected flag * |
| `CREATED_BY` | NUMBER |  | Created by |

## FND_FLEX_VALUES

Values of a value set

> Fields seen in queries, without a description: `PARENT_FLEX_VALUE_HIGH`, `VALUE_CATEGORY`

**Primary key:** `FLEX_VALUE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `FLEX_VALUE_ID` | NUMBER |  | Value ID |
| `FLEX_VALUE_SET_ID` | NUMBER |  | Value set |
| `FLEX_VALUE` | VARCHAR2 |  | Value (code) |
| `PARENT_FLEX_VALUE_LOW` | VARCHAR2 |  | Independent parent value |
| `SUMMARY_FLAG` | VARCHAR2 |  | Summary flag |
| `ENABLED_FLAG` | VARCHAR2 |  | Enabled flag |
| `COMPILED_VALUE_ATTRIBUTES` | VARCHAR2 |  | Segment qualifiers |
| `END_DATE_ACTIVE` | DATE |  | End date active |
| `STRUCTURED_HIERARCHY_LEVEL` | VARCHAR2 |  | Structured hierarchy level |
| `HIERARCHY_LEVEL` | VARCHAR2 |  | Hierarchy level |
| `START_DATE_ACTIVE` | DATE |  | Start date active |
| `CREATED_BY` | NUMBER |  | Created by |
| `CREATION_DATE` | DATE |  | Creation date |
| `LAST_UPDATED_BY` | NUMBER |  | Last updated by |
| `LAST_UPDATE_DATE` | DATE |  | Last update date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `FLEX_VALUE_SET_ID` | [`FND_FLEX_VALUE_SETS`](#fnd_flex_value_sets) | matches FLEX_VALUE_SET_ID |

## FND_FLEX_VALUES_TL

Value descriptions

> There is one row per language: filter on `LANGUAGE = USERENV('LANG')`.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `FLEX_VALUE_ID` | NUMBER |  | Value ID |
| `DESCRIPTION` | VARCHAR2 |  | Description |
| `LANGUAGE` | VARCHAR2 |  | Language |
| `FLEX_VALUE_MEANING` | VARCHAR2 |  | Value meaning |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `FLEX_VALUE_ID` | [`FND_FLEX_VALUES`](#fnd_flex_values) | matches FLEX_VALUE_ID |

## FND_FLEX_VALIDATION_TABLES

Table-validated value sets

> Fields seen in queries, without a description: `ID_COLUMN_SIZE`, `MEANING_COLUMN_SIZE`, `MEANING_COLUMN_TYPE`, `SUMMARY_ALLOWED_FLAG`, `TABLE_APPLICATION_ID`, `VALUE_COLUMN_SIZE`, `VALUE_COLUMN_TYPE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `APPLICATION_TABLE_NAME` | VARCHAR2 |  | Application table name |
| `ID_COLUMN_NAME` | VARCHAR2 |  | ID column name |
| `MEANING_COLUMN_NAME` | VARCHAR2 |  | Meaning column name |
| `VALUE_COLUMN_NAME` | VARCHAR2 |  | Value column name |
| `ADDITIONAL_WHERE_CLAUSE` | VARCHAR2 |  | Additional where clause |
| `ID_COLUMN_TYPE` | VARCHAR2 |  | ID column type |
| `FLEX_VALUE_SET_ID` | NUMBER |  | Value set |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `FLEX_VALUE_SET_ID` | [`FND_FLEX_VALUE_SETS`](#fnd_flex_value_sets) | matches FLEX_VALUE_SET_ID |

## FND_FLEX_VALUE_NORM_HIERARCHY

Parent and child value ranges

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CHILD_FLEX_VALUE_HIGH` | VARCHAR2 |  | High end of the child value range |
| `CHILD_FLEX_VALUE_LOW` | VARCHAR2 |  | Low end of the child value range |
| `FLEX_VALUE_SET_ID` | NUMBER |  | Value set |
| `PARENT_FLEX_VALUE` | VARCHAR2 |  | Parent value |
| `RANGE_ATTRIBUTE` | VARCHAR2 |  | Range attribute (low, high) |
| `LAST_UPDATED_BY` | NUMBER |  | Last updated by |
| `LAST_UPDATE_DATE` | DATE |  | Last update date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `FLEX_VALUE_SET_ID` | [`FND_FLEX_VALUE_SETS`](#fnd_flex_value_sets) | matches FLEX_VALUE_SET_ID |

## FND_ID_FLEXS

Key flexfields

> Fields seen in queries, without a description: `DYNAMIC_INSERTS_FEASIBLE_FLAG`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `APPLICATION_ID` | NUMBER |  | Application |
| `ID_FLEX_CODE` | VARCHAR2 |  | Key flexfield code |
| `ID_FLEX_NAME` | VARCHAR2 |  | Key flexfield name |
| `APPLICATION_TABLE_NAME` | VARCHAR2 |  | Application table name |
| `UNIQUE_ID_COLUMN_NAME` | VARCHAR2 |  | Unique ID column name |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `APPLICATION_ID` | [`FND_APPLICATION`](#fnd_application) | matches APPLICATION_ID |

## FND_ID_FLEX_STRUCTURES

Key flexfield structures

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ID_FLEX_NUM` | NUMBER |  | Flexfield structure number |
| `APPLICATION_ID` | NUMBER |  | Application |
| `CONCATENATED_SEGMENT_DELIMITER` | VARCHAR2 |  | Concatenated segment delimiter |
| `ID_FLEX_CODE` | VARCHAR2 |  | Key flexfield code |
| `ID_FLEX_STRUCTURE_CODE` | VARCHAR2 |  | Flexfield structure code * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `APPLICATION_ID` | [`FND_APPLICATION`](#fnd_application) | matches APPLICATION_ID |

## FND_ID_FLEX_SEGMENTS

Key flexfield segments

> Fields seen in queries, without a description: `DISPLAY_FLAG`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ID_FLEX_NUM` | NUMBER |  | Flexfield structure number |
| `APPLICATION_ID` | NUMBER |  | Application |
| `APPLICATION_COLUMN_NAME` | VARCHAR2 |  | Application column name |
| `ID_FLEX_CODE` | VARCHAR2 |  | Key flexfield code |
| `ENABLED_FLAG` | VARCHAR2 |  | Enabled flag |
| `FLEX_VALUE_SET_ID` | NUMBER |  | Value set |
| `SEGMENT_NUM` | NUMBER |  | Segment number |
| `SEGMENT_NAME` | VARCHAR2 |  | Segment name |
| `REQUIRED_FLAG` | VARCHAR2 |  | Required flag |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `APPLICATION_ID` | [`FND_APPLICATION`](#fnd_application) | matches APPLICATION_ID |
| `FLEX_VALUE_SET_ID` | [`FND_FLEX_VALUE_SETS`](#fnd_flex_value_sets) | matches FLEX_VALUE_SET_ID |

## FND_SEGMENT_ATTRIBUTE_VALUES

Segment qualifiers (balancing, natural account)

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `APPLICATION_COLUMN_NAME` | VARCHAR2 |  | Application column name |
| `ATTRIBUTE_VALUE` | VARCHAR2 |  | Attribute value |
| `ID_FLEX_NUM` | NUMBER |  | Flexfield structure number |
| `SEGMENT_ATTRIBUTE_TYPE` | VARCHAR2 |  | Segment attribute type |
| `APPLICATION_ID` | NUMBER |  | Application |
| `ID_FLEX_CODE` | VARCHAR2 |  | Key flexfield code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `APPLICATION_ID` | [`FND_APPLICATION`](#fnd_application) | matches APPLICATION_ID |

## FND_DESCRIPTIVE_FLEXS

Descriptive flexfields

> Fields seen in queries, without a description: `CONTEXT_OVERRIDE_VALUE_SET_ID`, `CONTEXT_USER_OVERRIDE_FLAG`, `DEFAULT_CONTEXT_FIELD_NAME`, `FREEZE_FLEX_DEFINITION_FLAG`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `APPLICATION_ID` | NUMBER |  | Application |
| `APPLICATION_TABLE_NAME` | VARCHAR2 |  | Application table name |
| `CONTEXT_COLUMN_NAME` | VARCHAR2 |  | Context column name |
| `DESCRIPTIVE_FLEXFIELD_NAME` | VARCHAR2 |  | Descriptive flexfield name |
| `CONTEXT_REQUIRED_FLAG` | VARCHAR2 |  | Is the context required? * |
| `PROTECTED_FLAG` | VARCHAR2 |  | Protected flag * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `APPLICATION_ID` | [`FND_APPLICATION`](#fnd_application) | matches APPLICATION_ID |

## FND_DESCR_FLEX_COLUMN_USAGES

Descriptive flexfield segments

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `APPLICATION_COLUMN_NAME` | VARCHAR2 |  | Application column name |
| `DESCRIPTIVE_FLEXFIELD_NAME` | VARCHAR2 |  | Descriptive flexfield name |
| `ENABLED_FLAG` | VARCHAR2 |  | Enabled flag |
| `END_USER_COLUMN_NAME` | VARCHAR2 |  | End user column name |
| `APPLICATION_ID` | NUMBER |  | Application |
| `DESCRIPTIVE_FLEX_CONTEXT_CODE` | VARCHAR2 |  | Descriptive flexfield context code |
| `FLEX_VALUE_SET_ID` | NUMBER |  | Value set |
| `COLUMN_SEQ_NUM` | NUMBER |  | Column sequence * |
| `REQUIRED_FLAG` | VARCHAR2 |  | Required flag * |
| `SRW_PARAM` | VARCHAR2 |  | Report parameter name * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `APPLICATION_ID` | [`FND_APPLICATION`](#fnd_application) | matches APPLICATION_ID |
| `FLEX_VALUE_SET_ID` | [`FND_FLEX_VALUE_SETS`](#fnd_flex_value_sets) | matches FLEX_VALUE_SET_ID |

## FND_DESCR_FLEX_CONTEXTS

Descriptive flexfield contexts

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `APPLICATION_ID` | NUMBER |  | Application |
| `DESCRIPTIVE_FLEXFIELD_NAME` | VARCHAR2 |  | Descriptive flexfield name |
| `DESCRIPTIVE_FLEX_CONTEXT_CODE` | VARCHAR2 |  | Descriptive flexfield context code |
| `ENABLED_FLAG` | VARCHAR2 |  | Enabled flag |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `APPLICATION_ID` | [`FND_APPLICATION`](#fnd_application) | matches APPLICATION_ID |

## FND_MENUS

Menus

**Primary key:** `MENU_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `MENU_ID` | NUMBER |  | Menu |
| `MENU_NAME` | VARCHAR2 |  | Menu name |
| `TYPE` | VARCHAR2 |  | Type * |

## FND_MENU_ENTRIES

Menu entries

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `MENU_ID` | NUMBER |  | Menu |
| `FUNCTION_ID` | NUMBER |  | Function |
| `SUB_MENU_ID` | NUMBER |  | Sub menu |
| `ENTRY_SEQUENCE` | NUMBER |  | Menu order * |
| `GRANT_FLAG` | VARCHAR2 |  | Is access granted? * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `MENU_ID` | [`FND_MENUS`](#fnd_menus) | matches MENU_ID |
| `FUNCTION_ID` | [`FND_FORM_FUNCTIONS`](#fnd_form_functions) | matches FUNCTION_ID |

## FND_FORM_FUNCTIONS

Form functions

> Fields seen in queries, without a description: `IREP_CLASS_ID`, `IREP_DESCRIPTION`, `IREP_METHOD_NAME`, `IREP_SCOPE`

**Primary key:** `FUNCTION_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `FUNCTION_ID` | NUMBER |  | Function |
| `FUNCTION_NAME` | VARCHAR2 |  | Function name |
| `FORM_ID` | NUMBER |  | Form |
| `TYPE` | VARCHAR2 |  | Type * |
| `CREATED_BY` | NUMBER |  | Created by |
| `CREATION_DATE` | DATE |  | Creation date |
| `LAST_UPDATED_BY` | NUMBER |  | Last updated by |
| `LAST_UPDATE_DATE` | DATE |  | Last update date |

## FND_FORM

Forms

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `FORM_ID` | NUMBER |  | Form |
| `FORM_NAME` | VARCHAR2 |  | Form name |
| `APPLICATION_ID` | NUMBER |  | Application |
| `DESCRIPTION` | VARCHAR2 |  | Description * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `APPLICATION_ID` | [`FND_APPLICATION`](#fnd_application) | matches APPLICATION_ID |

## FND_FORM_CUSTOM_RULES

Form personalization rules

> Fields seen in queries, without a description: `FIRE_IN_ENTER_QUERY`, `RULE_KEY`, `RULE_TYPE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `FORM_NAME` | VARCHAR2 |  | Form name |
| `CONDITION` | VARCHAR2 |  | Condition |
| `DESCRIPTION` | VARCHAR2 |  | Description |
| `ENABLED` | VARCHAR2 |  | Enabled |
| `SEQUENCE` | NUMBER |  | Sequence |
| `TRIGGER_EVENT` | VARCHAR2 |  | Trigger event |
| `FUNCTION_NAME` | VARCHAR2 |  | Function name |
| `ID` | NUMBER |  | ID |
| `TRIGGER_OBJECT` | VARCHAR2 |  | Trigger object |
| `CREATED_BY` | NUMBER |  | Created by |
| `CREATION_DATE` | DATE |  | Creation date |

## FND_ATTACHED_DOCUMENTS

Attachments linked to records

**Primary key:** `ATTACHED_DOCUMENT_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ATTACHED_DOCUMENT_ID` | NUMBER |  | Attachment link |
| `ENTITY_NAME` | VARCHAR2 |  | Entity name |
| `PK1_VALUE` | VARCHAR2 |  | Record key 1 value |
| `DOCUMENT_ID` | NUMBER |  | Document |
| `PK2_VALUE` | VARCHAR2 |  | Record key 2 value |
| `SEQ_NUM` | NUMBER |  | Sequence no. |
| `PK3_VALUE` | VARCHAR2 |  | Record key 3 |
| `PK4_VALUE` | VARCHAR2 |  | Record key 4 |
| `PK5_VALUE` | VARCHAR2 |  | Record key 5 |
| `CREATION_DATE` | DATE |  | Creation date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DOCUMENT_ID` | [`FND_DOCUMENTS`](#fnd_documents) | matches DOCUMENT_ID |

## FND_DOCUMENTS

Attached documents

> Fields seen in queries, without a description: `DM_NODE`, `PROGRAM_ID`, `PUBLISH_FLAG`, `SECURITY_ID`, `SECURITY_TYPE`, `USAGE_TYPE`

**Primary key:** `DOCUMENT_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DOCUMENT_ID` | NUMBER |  | Document |
| `CATEGORY_ID` | NUMBER |  | Category |
| `DATATYPE_ID` | NUMBER |  | Data type |
| `MEDIA_ID` | NUMBER |  | Media |
| `FILE_NAME` | VARCHAR2 |  | File name |
| `URL` | VARCHAR2 |  | URL |
| `END_DATE_ACTIVE` | DATE |  | End date active |
| `PROGRAM_APPLICATION_ID` | NUMBER |  | Program application |
| `PROGRAM_UPDATE_DATE` | DATE |  | Program update date |
| `REQUEST_ID` | NUMBER |  | Request |
| `START_DATE_ACTIVE` | DATE |  | Start date active |
| `CREATED_BY` | NUMBER |  | Created by |
| `CREATION_DATE` | DATE |  | Creation date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `MEDIA_ID` | [`FND_LOBS`](#fnd_lobs) | matches FILE_ID |
| `PROGRAM_APPLICATION_ID` | [`FND_APPLICATION`](#fnd_application) | matches APPLICATION_ID |

## FND_LOBS

Uploaded files

> Fields seen in queries, without a description: `ORACLE_CHARSET`, `PROGRAM_TAG`

**Primary key:** `FILE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `FILE_ID` | NUMBER |  | File |
| `FILE_NAME` | VARCHAR2 |  | File name |
| `FILE_DATA` | BLOB |  | File data |
| `FILE_CONTENT_TYPE` | VARCHAR2 |  | File content type |
| `FILE_FORMAT` | VARCHAR2 |  | File format |
| `PROGRAM_NAME` | VARCHAR2 |  | Program name |
| `UPLOAD_DATE` | DATE |  | Upload date |
| `EXPIRATION_DATE` | DATE |  | Expiration date |
| `LANGUAGE` | VARCHAR2 |  | Language |

## FND_DOCUMENT_SEQUENCES

Document sequences

> Fields seen in queries, without a description: `AUDIT_TABLE_NAME`, `MESSAGE_FLAG`

**Primary key:** `DOC_SEQUENCE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DOC_SEQUENCE_ID` | NUMBER |  | Document sequence |
| `NAME` | VARCHAR2 |  | Name |
| `INITIAL_VALUE` | VARCHAR2 |  | Initial value |
| `DB_SEQUENCE_NAME` | VARCHAR2 |  | Database sequence name |
| `APPLICATION_ID` | NUMBER |  | Application |
| `END_DATE` | DATE |  | End date |
| `START_DATE` | DATE |  | Start date |
| `TABLE_NAME` | VARCHAR2 |  | Table name |
| `TYPE` | VARCHAR2 |  | Type |
| `CREATED_BY` | NUMBER |  | Created by |
| `CREATION_DATE` | DATE |  | Creation date |
| `LAST_UPDATED_BY` | NUMBER |  | Last updated by |
| `LAST_UPDATE_DATE` | DATE |  | Last update date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `APPLICATION_ID` | [`FND_APPLICATION`](#fnd_application) | matches APPLICATION_ID |

## FND_LOGINS

Login records

> Fields seen in queries, without a description: `TERMINAL_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `START_TIME` | DATE |  | Start time |
| `USER_ID` | NUMBER |  | User |
| `END_TIME` | DATE |  | End time |
| `LOGIN_ID` | NUMBER |  | Login |
| `LOGIN_TYPE` | VARCHAR2 |  | Login type |
| `PID` | VARCHAR2 |  | Process number (Oracle) * |
| `SPID` | VARCHAR2 |  | Process number on the server * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `USER_ID` | [`FND_USER`](#fnd_user) | matches USER_ID |

## FND_LOG_MESSAGES

System log messages

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOG_SEQUENCE` | NUMBER |  | Log sequence * |
| `TIMESTAMP` | DATE |  | Time * |
| `MODULE` | VARCHAR2 |  | Program module * |
| `LOG_LEVEL` | NUMBER |  | Log level * |
| `MESSAGE_TEXT` | VARCHAR2 |  | Message text * |
| `USER_ID` | NUMBER |  | User * |
| `TRANSACTION_CONTEXT_ID` | NUMBER |  | Transaction context * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `USER_ID` | [`FND_USER`](#fnd_user) | matches USER_ID |

## FND_NEW_MESSAGES

Application messages

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `MESSAGE_NAME` | VARCHAR2 |  | Message name |
| `APPLICATION_ID` | NUMBER |  | Application |
| `LANGUAGE_CODE` | VARCHAR2 |  | Language code |
| `MESSAGE_TEXT` | VARCHAR2 |  | Message text |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `APPLICATION_ID` | [`FND_APPLICATION`](#fnd_application) | matches APPLICATION_ID |

## FND_TABLES

Dictionary of application tables

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `APPLICATION_ID` | NUMBER |  | Application |
| `TABLE_ID` | NUMBER |  | Table |
| `TABLE_NAME` | VARCHAR2 |  | Table name |
| `DESCRIPTION` | VARCHAR2 |  | Description * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `APPLICATION_ID` | [`FND_APPLICATION`](#fnd_application) | matches APPLICATION_ID |

## FND_COLUMNS

Dictionary of table columns

> Fields seen in queries, without a description: `CHAR_LENGTH`, `COLUMN_SEQUENCE`, `COLUMN_TYPE`, `DATA_PRECISION`, `DATA_TYPE`, `NULLABLE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `COLUMN_NAME` | VARCHAR2 |  | Column name |
| `APPLICATION_ID` | NUMBER |  | Application |
| `COLUMN_ID` | NUMBER |  | Column |
| `TABLE_ID` | NUMBER |  | Table |
| `DESCRIPTION` | VARCHAR2 |  | Description |
| `CREATED_BY` | NUMBER |  | Created by |
| `CREATION_DATE` | DATE |  | Creation date |
| `LAST_UPDATED_BY` | NUMBER |  | Last updated by |
| `LAST_UPDATE_DATE` | DATE |  | Last update date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `APPLICATION_ID` | [`FND_APPLICATION`](#fnd_application) | matches APPLICATION_ID |

## FND_PRODUCT_INSTALLATIONS

Installed products and patch level

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `APPLICATION_ID` | NUMBER |  | Application |
| `ORACLE_ID` | NUMBER |  | Database user |
| `STATUS` | VARCHAR2 |  | Status (I installed, S shared, N not installed) |
| `PATCH_LEVEL` | VARCHAR2 |  | Patch level |
| `PRODUCT_VERSION` | VARCHAR2 |  | Product version |
| `CREATION_DATE` | DATE |  | Creation date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `APPLICATION_ID` | [`FND_APPLICATION`](#fnd_application) | matches APPLICATION_ID |

## FND_NODES

Server nodes

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `NODE_NAME` | VARCHAR2 |  | Node name |
| `SERVER_ADDRESS` | VARCHAR2 |  | Server address |
| `WEBHOST` | VARCHAR2 |  | Web host name |
| `NODE_ID` | NUMBER |  | Node ID * |
| `SUPPORT_CP` | VARCHAR2 |  | Concurrent processing server? * |
| `SUPPORT_WEB` | VARCHAR2 |  | Web server? * |
| `SUPPORT_ADMIN` | VARCHAR2 |  | Administration server? * |
| `SUPPORT_DB` | VARCHAR2 |  | Database server? * |
| `STATUS` | VARCHAR2 |  | Status * |

## XDO_TEMPLATES_B

BI Publisher templates

> Fields seen in queries, without a description: `DS_APP_SHORT_NAME`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `APPLICATION_SHORT_NAME` | VARCHAR2 |  | Application short name * |
| `DATA_SOURCE_CODE` | VARCHAR2 |  | Data definition code * |
| `TEMPLATE_CODE` | VARCHAR2 |  | Template code * |
| `TEMPLATE_ID` | NUMBER |  | Template * |
| `TEMPLATE_TYPE_CODE` | VARCHAR2 |  | Template type * |
| `CREATED_BY` | NUMBER |  | Created by |
| `CREATION_DATE` | DATE |  | Creation date |
| `LAST_UPDATE_DATE` | DATE |  | Last update date |

## WF_ITEMS

Workflow processes

**Primary key:** `ITEM_TYPE, ITEM_KEY`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ITEM_TYPE` | VARCHAR2 |  | Item or workflow type |
| `ITEM_KEY` | VARCHAR2 |  | Workflow key |
| `END_DATE` | DATE |  | End date |
| `BEGIN_DATE` | DATE |  | Begin date |
| `PARENT_ITEM_KEY` | VARCHAR2 |  | Parent workflow key |
| `PARENT_ITEM_TYPE` | VARCHAR2 |  | Parent workflow type |
| `ROOT_ACTIVITY` | VARCHAR2 |  | Root activity |
| `OWNER_ROLE` | VARCHAR2 |  | Owner role |
| `USER_KEY` | VARCHAR2 |  | User key |

## WF_NOTIFICATIONS

Workflow notifications (approvals)

> Fields seen in queries, without a description: `RESPONDER`

**Primary key:** `NOTIFICATION_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `NOTIFICATION_ID` | NUMBER |  | Notification |
| `MESSAGE_TYPE` | VARCHAR2 |  | Message type |
| `STATUS` | VARCHAR2 |  | Status (OPEN, CLOSED, CANCELED) |
| `SUBJECT` | VARCHAR2 |  | Subject |
| `MESSAGE_NAME` | VARCHAR2 |  | Message name |
| `BEGIN_DATE` | DATE |  | Begin date |
| `RECIPIENT_ROLE` | VARCHAR2 |  | Recipient role |
| `END_DATE` | DATE |  | End date |
| `FROM_USER` | VARCHAR2 |  | From user |
| `TO_USER` | VARCHAR2 |  | To user |
| `DUE_DATE` | DATE |  | Due date |
| `FROM_ROLE` | VARCHAR2 |  | From role |
| `ITEM_KEY` | VARCHAR2 |  | Workflow key |
| `MAIL_STATUS` | VARCHAR2 |  | Mail status |
| `CONTEXT` | VARCHAR2 |  | Context |
| `LANGUAGE` | VARCHAR2 |  | Language |
| `MORE_INFO_ROLE` | VARCHAR2 |  | More info role |
| `ORIGINAL_RECIPIENT` | VARCHAR2 |  | Original recipient |
| `PRIORITY` | NUMBER |  | Priority |
| `SENT_DATE` | DATE |  | Sent date |
| `USER_KEY` | VARCHAR2 |  | User key * |

## WF_ITEM_ACTIVITY_STATUSES

Workflow activity statuses

> Fields seen in queries, without a description: `ASSIGNED_USER`, `ERROR_NAME`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ACTIVITY_STATUS` | VARCHAR2 |  | Activity status |
| `ITEM_KEY` | VARCHAR2 |  | Workflow key |
| `PROCESS_ACTIVITY` | VARCHAR2 |  | Process activity |
| `ACTIVITY_RESULT_CODE` | VARCHAR2 |  | Activity result code |
| `ITEM_TYPE` | VARCHAR2 |  | Item or workflow type |
| `BEGIN_DATE` | DATE |  | Begin date |
| `ERROR_MESSAGE` | VARCHAR2 |  | Error message |
| `ERROR_STACK` | VARCHAR2 |  | Error stack |
| `DUE_DATE` | DATE |  | Due date |
| `END_DATE` | DATE |  | End date |
| `NOTIFICATION_ID` | NUMBER |  | Notification |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `NOTIFICATION_ID` | [`WF_NOTIFICATIONS`](#wf_notifications) | matches NOTIFICATION_ID |

## WF_LOCAL_ROLES

Workflow roles

> Fields seen in queries, without a description: `PARTITION_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DISPLAY_NAME` | VARCHAR2 |  | Display name |
| `NAME` | VARCHAR2 |  | Name |
| `ORIG_SYSTEM` | VARCHAR2 |  | Origin of the role |
| `ORIG_SYSTEM_ID` | NUMBER |  | Origin record of the role |

## WF_USER_ROLE_ASSIGNMENTS

User role assignments

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `EFFECTIVE_END_DATE` | DATE |  | Effective end date |
| `EFFECTIVE_START_DATE` | DATE |  | Effective start date |
| `ROLE_NAME` | VARCHAR2 |  | Role name |
| `USER_NAME` | VARCHAR2 |  | User name |

## AD_BUGS

Applied patches

**Primary key:** `BUG_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BUG_ID` | NUMBER |  | Patch record |
| `BUG_NUMBER` | VARCHAR2 |  | Patch (bug) number * |
| `APPLICATION_SHORT_NAME` | VARCHAR2 |  | Application short name * |
| `LANGUAGE` | VARCHAR2 |  | Language * |
| `CREATION_DATE` | DATE |  | Creation date |

## AD_PATCH_RUNS

Patch runs

**Primary key:** `PATCH_RUN_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PATCH_RUN_ID` | NUMBER |  | Patch run |
| `PATCH_DRIVER_ID` | NUMBER |  | Patch driver |
| `END_DATE` | DATE |  | End date |
| `APPL_TOP_ID` | NUMBER |  | APPL_TOP record |
| `START_DATE` | DATE |  | Start date * |
| `SUCCESS_FLAG` | VARCHAR2 |  | Did it succeed? * |
