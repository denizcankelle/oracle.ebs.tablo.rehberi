# Human Resources and Payroll (HR)

[← Home](../README.md) · [Türkçe](../../moduller/20-insan-kaynaklari.md) · 27 tables

| Table | Description |
|---|---|
| [`PER_ALL_PEOPLE_F`](#per_all_people_f) | People (date-tracked) |
| [`PER_ALL_ASSIGNMENTS_F`](#per_all_assignments_f) | Employee assignments (date-tracked) |
| [`PER_PERIODS_OF_SERVICE`](#per_periods_of_service) | Periods of service |
| [`PER_PERSON_TYPES`](#per_person_types) | Person types |
| [`PER_ADDRESSES`](#per_addresses) | Addresses of people |
| [`PER_PHONES`](#per_phones) | Phone numbers of people |
| [`PER_JOBS`](#per_jobs) | Jobs |
| [`PER_GRADES`](#per_grades) | Grades |
| [`PER_ALL_POSITIONS`](#per_all_positions) | Positions |
| [`HR_ALL_POSITIONS_F`](#hr_all_positions_f) | Positions (date-tracked) |
| [`PER_PAY_PROPOSALS`](#per_pay_proposals) | Salary proposals |
| [`PER_PAY_BASES`](#per_pay_bases) | Pay bases |
| [`PER_ABSENCE_ATTENDANCES`](#per_absence_attendances) | Absence records |
| [`PER_ABSENCE_ATTENDANCE_TYPES`](#per_absence_attendance_types) | Absence types |
| [`PER_ORG_STRUCTURE_ELEMENTS`](#per_org_structure_elements) | Organization hierarchy elements |
| [`PER_BUSINESS_GROUPS`](#per_business_groups) | Business groups |
| [`PAY_ALL_PAYROLLS_F`](#pay_all_payrolls_f) | Payroll definitions |
| [`PAY_PAYROLL_ACTIONS`](#pay_payroll_actions) | Payroll actions |
| [`PAY_ASSIGNMENT_ACTIONS`](#pay_assignment_actions) | Payroll actions by assignment |
| [`PAY_ELEMENT_TYPES_F`](#pay_element_types_f) | Payroll elements |
| [`PAY_ELEMENT_ENTRIES_F`](#pay_element_entries_f) | Element entries of an employee |
| [`PAY_ELEMENT_LINKS_F`](#pay_element_links_f) | Element links |
| [`PAY_INPUT_VALUES_F`](#pay_input_values_f) | Input values of an element |
| [`PAY_RUN_RESULTS`](#pay_run_results) | Payroll run results |
| [`PAY_RUN_RESULT_VALUES`](#pay_run_result_values) | Values of payroll run results |
| [`PAY_COST_ALLOCATION_KEYFLEX`](#pay_cost_allocation_keyflex) | Payroll cost allocation segments |
| [`PER_TIME_PERIODS`](#per_time_periods) | Payroll periods |

## PER_ALL_PEOPLE_F

People (date-tracked)

> Date-tracked: for the current row use `TRUNC(SYSDATE) BETWEEN EFFECTIVE_START_DATE AND EFFECTIVE_END_DATE`.

> Fields seen in queries, without a description: `PER_INFORMATION10`, `PER_INFORMATION11`, `PER_INFORMATION12`, `PER_INFORMATION2`, `PER_INFORMATION3`, `PER_INFORMATION4`, `PER_INFORMATION5`, `PER_INFORMATION6`, `PER_INFORMATION7`, `PER_INFORMATION8`, `PER_INFORMATION9`

**Primary key:** `PERSON_ID, EFFECTIVE_START_DATE, EFFECTIVE_END_DATE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PERSON_ID` | NUMBER |  | Person |
| `EFFECTIVE_START_DATE` | DATE |  | Effective start date |
| `EFFECTIVE_END_DATE` | DATE |  | Effective end date |
| `FULL_NAME` | VARCHAR2 |  | Full name |
| `EMPLOYEE_NUMBER` | VARCHAR2 |  | Employee number |
| `BUSINESS_GROUP_ID` | NUMBER |  | Business group |
| `EMAIL_ADDRESS` | VARCHAR2 |  | Email address |
| `LAST_NAME` | VARCHAR2 |  | Last name |
| `FIRST_NAME` | VARCHAR2 |  | First name |
| `NPW_NUMBER` | VARCHAR2 |  | Contingent worker number |
| `PERSON_TYPE_ID` | NUMBER |  | Person type |
| `SEX` | VARCHAR2 |  | Sex |
| `ORIGINAL_DATE_OF_HIRE` | DATE |  | Original date of hire |
| `CURRENT_EMPLOYEE_FLAG` | VARCHAR2 |  | Current employee flag |
| `DATE_OF_BIRTH` | DATE |  | Date of birth |
| `NATIONAL_IDENTIFIER` | VARCHAR2 |  | National identifier |
| `PER_INFORMATION_CATEGORY` | VARCHAR2 |  | Per information category |
| `APPLICANT_NUMBER` | VARCHAR2 |  | Applicant number |
| `MARITAL_STATUS` | VARCHAR2 |  | Marital status |
| `MIDDLE_NAMES` | VARCHAR2 |  | Middle names |
| `NATIONALITY` | VARCHAR2 |  | Nationality |
| `PER_INFORMATION1` | VARCHAR2 |  | Per information 1 |
| `TITLE` | VARCHAR2 |  | Title |
| `START_DATE` | DATE |  | Start date |
| `CREATED_BY` | NUMBER |  | Created by |
| `CREATION_DATE` | DATE |  | Creation date |
| `LAST_UPDATED_BY` | NUMBER |  | Last updated by |
| `LAST_UPDATE_DATE` | DATE |  | Last update date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PERSON_TYPE_ID` | [`PER_PERSON_TYPES`](#per_person_types) | matches PERSON_TYPE_ID |

## PER_ALL_ASSIGNMENTS_F

Employee assignments (date-tracked)

> Date-tracked: for the current row use `TRUNC(SYSDATE) BETWEEN EFFECTIVE_START_DATE AND EFFECTIVE_END_DATE`.

> Fields seen in queries, without a description: `CHANGE_REASON`, `EMPLOYEE_CATEGORY`, `INTERNAL_ADDRESS_LINE`, `MANAGER_FLAG`, `NOTICE_PERIOD`, `NOTICE_PERIOD_UOM`, `PEOPLE_GROUP_ID`, `SOFT_CODING_KEYFLEX_ID`, `TIME_NORMAL_FINISH`, `TIME_NORMAL_START`

**Primary key:** `ASSIGNMENT_ID, EFFECTIVE_START_DATE, EFFECTIVE_END_DATE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ASSIGNMENT_ID` | NUMBER |  | Assignment |
| `EFFECTIVE_START_DATE` | DATE |  | Effective start date |
| `EFFECTIVE_END_DATE` | DATE |  | Effective end date |
| `PERSON_ID` | NUMBER |  | Person |
| `ORGANIZATION_ID` | NUMBER |  | Organization the person works in |
| `JOB_ID` | NUMBER |  | Job (position type) |
| `ASSIGNMENT_TYPE` | VARCHAR2 |  | Assignment type |
| `PRIMARY_FLAG` | VARCHAR2 |  | Primary flag |
| `LOCATION_ID` | NUMBER |  | Location |
| `POSITION_ID` | NUMBER |  | Position |
| `SUPERVISOR_ID` | NUMBER |  | Supervisor |
| `GRADE_ID` | NUMBER |  | Grade |
| `ASSIGNMENT_STATUS_TYPE_ID` | NUMBER |  | Assignment status type |
| `ASSIGNMENT_NUMBER` | VARCHAR2 |  | Assignment number |
| `PAYROLL_ID` | NUMBER |  | Payroll |
| `EMPLOYMENT_CATEGORY` | VARCHAR2 |  | Employment category |
| `BUSINESS_GROUP_ID` | NUMBER |  | Business group |
| `PAY_BASIS_ID` | NUMBER |  | Payment basis |
| `NORMAL_HOURS` | NUMBER |  | Normal hours |
| `FREQUENCY` | VARCHAR2 |  | Frequency |
| `DATE_PROBATION_END` | DATE |  | Date probation end |
| `DEFAULT_CODE_COMB_ID` | NUMBER |  | Default account |
| `PROBATION_PERIOD` | NUMBER |  | Probation period |
| `PROBATION_UNIT` | VARCHAR2 |  | Probation unit |
| `CREATED_BY` | NUMBER |  | Created by |
| `CREATION_DATE` | DATE |  | Creation date |
| `LAST_UPDATED_BY` | NUMBER |  | Last updated by |
| `LAST_UPDATE_DATE` | DATE |  | Last update date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PERSON_ID` | [`PER_ALL_PEOPLE_F`](#per_all_people_f) | matches PERSON_ID |
| `ORGANIZATION_ID` | [`HR_ALL_ORGANIZATION_UNITS`](21-kurulus.md#hr_all_organization_units) | matches ORGANIZATION_ID |
| `JOB_ID` | [`PER_JOBS`](#per_jobs) | matches JOB_ID |
| `LOCATION_ID` | [`HR_LOCATIONS_ALL`](21-kurulus.md#hr_locations_all) | matches LOCATION_ID |
| `POSITION_ID` | [`HR_ALL_POSITIONS_F`](#hr_all_positions_f) | matches POSITION_ID |
| `SUPERVISOR_ID` | [`PER_ALL_PEOPLE_F`](#per_all_people_f) | matches PERSON_ID |
| `GRADE_ID` | [`PER_GRADES`](#per_grades) | matches GRADE_ID |
| `PAY_BASIS_ID` | [`PER_PAY_BASES`](#per_pay_bases) | matches PAY_BASIS_ID |

## PER_PERIODS_OF_SERVICE

Periods of service

> Fields seen in queries, without a description: `LAST_STANDARD_PROCESS_DATE`

**Primary key:** `PERIOD_OF_SERVICE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PERIOD_OF_SERVICE_ID` | NUMBER |  | Period of service |
| `ACTUAL_TERMINATION_DATE` | DATE |  | Actual termination date |
| `PERSON_ID` | NUMBER |  | Person |
| `DATE_START` | DATE |  | Start date (record) |
| `LEAVING_REASON` | VARCHAR2 |  | Leaving reason |
| `ADJUSTED_SVC_DATE` | DATE |  | Adjusted service date |
| `FINAL_PROCESS_DATE` | DATE |  | Final process date |
| `BUSINESS_GROUP_ID` | NUMBER |  | Business group |
| `NOTIFIED_TERMINATION_DATE` | DATE |  | Date the termination was notified |
| `PROJECTED_TERMINATION_DATE` | DATE |  | Projected termination date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PERSON_ID` | [`PER_ALL_PEOPLE_F`](#per_all_people_f) | matches PERSON_ID |

## PER_PERSON_TYPES

Person types

**Primary key:** `PERSON_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PERSON_TYPE_ID` | NUMBER |  | Person type |
| `SYSTEM_PERSON_TYPE` | VARCHAR2 |  | System person type (EMP, APL, CWK) |
| `USER_PERSON_TYPE` | VARCHAR2 |  | Person type name * |
| `BUSINESS_GROUP_ID` | NUMBER |  | Business group * |
| `ACTIVE_FLAG` | VARCHAR2 |  | Active flag * |

## PER_ADDRESSES

Addresses of people

> Fields seen in queries, without a description: `ADDRESS_TYPE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ADDRESS_LINE1` | VARCHAR2 |  | Address, line 1 |
| `ADDRESS_LINE2` | VARCHAR2 |  | Address, line 2 |
| `POSTAL_CODE` | VARCHAR2 |  | Postal code |
| `ADDRESS_LINE3` | VARCHAR2 |  | Address, line 3 |
| `COUNTRY` | VARCHAR2 |  | Country |
| `DATE_TO` | DATE |  | Valid to |
| `PRIMARY_FLAG` | VARCHAR2 |  | Primary flag |
| `DATE_FROM` | DATE |  | Valid from |
| `TOWN_OR_CITY` | VARCHAR2 |  | Town or city |
| `ADDRESS_ID` | NUMBER |  | Address * |
| `PERSON_ID` | NUMBER |  | Person * |
| `CREATION_DATE` | DATE |  | Creation date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PERSON_ID` | [`PER_ALL_PEOPLE_F`](#per_all_people_f) | matches PERSON_ID |

## PER_PHONES

Phone numbers of people

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PARENT_ID` | NUMBER |  | Parent |
| `PHONE_NUMBER` | VARCHAR2 |  | Phone number |
| `PHONE_TYPE` | VARCHAR2 |  | Phone type |
| `DATE_FROM` | DATE |  | Valid from |
| `DATE_TO` | DATE |  | Valid to |
| `PARENT_TABLE` | VARCHAR2 |  | Parent table |

## PER_JOBS

Jobs

**Primary key:** `JOB_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `JOB_ID` | NUMBER |  | Job (position type) |
| `NAME` | VARCHAR2 |  | Name |
| `BUSINESS_GROUP_ID` | NUMBER |  | Business group |
| `DATE_TO` | DATE |  | Valid to |
| `DATE_FROM` | DATE |  | Valid from * |
| `JOB_DEFINITION_ID` | NUMBER |  | Job definition segments * |
| `CREATION_DATE` | DATE |  | Creation date |

## PER_GRADES

Grades

**Primary key:** `GRADE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `GRADE_ID` | NUMBER |  | Grade |
| `NAME` | VARCHAR2 |  | Name |
| `BUSINESS_GROUP_ID` | NUMBER |  | Business group * |
| `DATE_FROM` | DATE |  | Valid from * |
| `DATE_TO` | DATE |  | Valid to * |
| `GRADE_DEFINITION_ID` | NUMBER |  | Grade definition segments * |

## PER_ALL_POSITIONS

Positions

> In release 12 the records are in `HR_ALL_POSITIONS_F`; this name is kept for backward compatibility.

**Primary key:** `POSITION_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `POSITION_ID` | NUMBER |  | Position |
| `NAME` | VARCHAR2 |  | Name |
| `BUSINESS_GROUP_ID` | NUMBER |  | Business group * |
| `JOB_ID` | NUMBER |  | Job (position type) * |
| `ORGANIZATION_ID` | NUMBER |  | Organization * |
| `DATE_EFFECTIVE` | DATE |  | Effective from (timestamp) * |
| `DATE_END` | DATE |  | End date (record) * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `JOB_ID` | [`PER_JOBS`](#per_jobs) | matches JOB_ID |

## HR_ALL_POSITIONS_F

Positions (date-tracked)

> Date-tracked: for the current row use `TRUNC(SYSDATE) BETWEEN EFFECTIVE_START_DATE AND EFFECTIVE_END_DATE`.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `EFFECTIVE_END_DATE` | DATE |  | Effective end date |
| `EFFECTIVE_START_DATE` | DATE |  | Effective start date |
| `JOB_ID` | NUMBER |  | Job (position type) |
| `POSITION_ID` | NUMBER |  | Position * |
| `NAME` | VARCHAR2 |  | Name * |
| `ORGANIZATION_ID` | NUMBER |  | Organization * |
| `BUSINESS_GROUP_ID` | NUMBER |  | Business group * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `JOB_ID` | [`PER_JOBS`](#per_jobs) | matches JOB_ID |

## PER_PAY_PROPOSALS

Salary proposals

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ASSIGNMENT_ID` | NUMBER |  | Assignment |
| `CHANGE_DATE` | DATE |  | Change date |
| `PROPOSED_SALARY_N` | NUMBER |  | Proposed salary |
| `APPROVED` | VARCHAR2 |  | Is it approved? |
| `PAY_PROPOSAL_ID` | NUMBER |  | Salary proposal * |
| `PROPOSAL_REASON` | VARCHAR2 |  | Reason for the salary change * |
| `LAST_CHANGE_DATE` | DATE |  | Date of the previous change * |
| `NEXT_SAL_REVIEW_DATE` | DATE |  | Next salary review date * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ASSIGNMENT_ID` | [`PER_ALL_ASSIGNMENTS_F`](#per_all_assignments_f) | matches ASSIGNMENT_ID |

## PER_PAY_BASES

Pay bases

**Primary key:** `PAY_BASIS_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PAY_BASIS_ID` | NUMBER |  | Payment basis |
| `NAME` | VARCHAR2 |  | Name |
| `INPUT_VALUE_ID` | NUMBER |  | Input value |
| `PAY_ANNUALIZATION_FACTOR` | NUMBER |  | Annualization factor |
| `PAY_BASIS` | VARCHAR2 |  | Pay basis (hour, month, year) |

## PER_ABSENCE_ATTENDANCES

Absence records

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ABSENCE_ATTENDANCE_TYPE_ID` | NUMBER |  | Absence attendance type |
| `ABSENCE_DAYS` | NUMBER |  | Absence days |
| `ABSENCE_HOURS` | NUMBER |  | Absence hours |
| `ABS_ATTENDANCE_REASON_ID` | NUMBER |  | Absence attendance reason |
| `AUTHORISING_PERSON_ID` | NUMBER |  | Authorizing person |
| `DATE_END` | DATE |  | End date (record) |
| `DATE_NOTIFICATION` | DATE |  | Date notification |
| `DATE_PROJECTED_END` | DATE |  | Date projected end |
| `DATE_PROJECTED_START` | DATE |  | Date projected start |
| `DATE_START` | DATE |  | Start date (record) |
| `OCCURRENCE` | NUMBER |  | Occurrence |
| `PERSON_ID` | NUMBER |  | Person |
| `REPLACEMENT_PERSON_ID` | NUMBER |  | Replacement person |
| `TIME_END` | VARCHAR2 |  | Time end |
| `TIME_START` | VARCHAR2 |  | Time start |
| `CREATED_BY` | NUMBER |  | Created by |
| `CREATION_DATE` | DATE |  | Creation date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ABSENCE_ATTENDANCE_TYPE_ID` | [`PER_ABSENCE_ATTENDANCE_TYPES`](#per_absence_attendance_types) | matches ABSENCE_ATTENDANCE_TYPE_ID |
| `PERSON_ID` | [`PER_ALL_PEOPLE_F`](#per_all_people_f) | matches PERSON_ID |

## PER_ABSENCE_ATTENDANCE_TYPES

Absence types

**Primary key:** `ABSENCE_ATTENDANCE_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ABSENCE_ATTENDANCE_TYPE_ID` | NUMBER |  | Absence attendance type * |
| `NAME` | VARCHAR2 |  | Name * |
| `ABSENCE_CATEGORY` | VARCHAR2 |  | Absence category * |
| `BUSINESS_GROUP_ID` | NUMBER |  | Business group * |
| `DATE_EFFECTIVE` | DATE |  | Effective from (timestamp) * |
| `DATE_END` | DATE |  | End date (record) * |

## PER_ORG_STRUCTURE_ELEMENTS

Organization hierarchy elements

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ORG_STRUCTURE_ELEMENT_ID` | NUMBER |  | Hierarchy element * |
| `ORG_STRUCTURE_VERSION_ID` | NUMBER |  | Hierarchy version * |
| `ORGANIZATION_ID_PARENT` | NUMBER |  | Parent organization * |
| `ORGANIZATION_ID_CHILD` | NUMBER |  | Child organization * |
| `BUSINESS_GROUP_ID` | NUMBER |  | Business group * |

## PER_BUSINESS_GROUPS

Business groups

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `NAME` | VARCHAR2 |  | Name |
| `BUSINESS_GROUP_ID` | NUMBER |  | Business group |
| `ORGANIZATION_ID` | NUMBER |  | Organization * |
| `LEGISLATION_CODE` | VARCHAR2 |  | Legislation (country) code * |
| `CURRENCY_CODE` | VARCHAR2 |  | Currency * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CURRENCY_CODE` | [`FND_CURRENCIES`](21-kurulus.md#fnd_currencies) | matches CURRENCY_CODE |

## PAY_ALL_PAYROLLS_F

Payroll definitions

> Date-tracked: for the current row use `TRUNC(SYSDATE) BETWEEN EFFECTIVE_START_DATE AND EFFECTIVE_END_DATE`.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `EFFECTIVE_END_DATE` | DATE |  | Effective end date |
| `EFFECTIVE_START_DATE` | DATE |  | Effective start date |
| `PAYROLL_NAME` | VARCHAR2 |  | Payroll name |
| `PAYROLL_ID` | NUMBER |  | Payroll |
| `PERIOD_TYPE` | VARCHAR2 |  | Period type |
| `BUSINESS_GROUP_ID` | NUMBER |  | Business group * |

## PAY_PAYROLL_ACTIONS

Payroll actions

**Primary key:** `PAYROLL_ACTION_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PAYROLL_ACTION_ID` | NUMBER |  | Payroll action |
| `ACTION_TYPE` | VARCHAR2 |  | Action type |
| `EFFECTIVE_DATE` | DATE |  | Effective date |
| `TIME_PERIOD_ID` | NUMBER |  | Time period |
| `DATE_EARNED` | DATE |  | Date earned |
| `PAYROLL_ID` | NUMBER |  | Payroll |
| `ACTION_STATUS` | VARCHAR2 |  | Action status |
| `BUSINESS_GROUP_ID` | NUMBER |  | Business group |
| `CONSOLIDATION_SET_ID` | NUMBER |  | Consolidation set |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `TIME_PERIOD_ID` | [`PER_TIME_PERIODS`](#per_time_periods) | matches TIME_PERIOD_ID |

## PAY_ASSIGNMENT_ACTIONS

Payroll actions by assignment

**Primary key:** `ASSIGNMENT_ACTION_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ASSIGNMENT_ACTION_ID` | NUMBER |  | Assignment action |
| `PAYROLL_ACTION_ID` | NUMBER |  | Payroll action |
| `ACTION_STATUS` | VARCHAR2 |  | Action status |
| `ASSIGNMENT_ID` | NUMBER |  | Assignment |
| `PRE_PAYMENT_ID` | NUMBER |  | Pre-payment record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PAYROLL_ACTION_ID` | [`PAY_PAYROLL_ACTIONS`](#pay_payroll_actions) | matches PAYROLL_ACTION_ID |
| `ASSIGNMENT_ID` | [`PER_ALL_ASSIGNMENTS_F`](#per_all_assignments_f) | matches ASSIGNMENT_ID |

## PAY_ELEMENT_TYPES_F

Payroll elements

> Date-tracked: for the current row use `TRUNC(SYSDATE) BETWEEN EFFECTIVE_START_DATE AND EFFECTIVE_END_DATE`.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `EFFECTIVE_END_DATE` | DATE |  | Effective end date |
| `EFFECTIVE_START_DATE` | DATE |  | Effective start date |
| `ELEMENT_TYPE_ID` | NUMBER |  | Element type |
| `CLASSIFICATION_ID` | NUMBER |  | Element classification |
| `ELEMENT_NAME` | VARCHAR2 |  | Element name |
| `INPUT_CURRENCY_CODE` | VARCHAR2 |  | Input currency |

## PAY_ELEMENT_ENTRIES_F

Element entries of an employee

> Date-tracked: for the current row use `TRUNC(SYSDATE) BETWEEN EFFECTIVE_START_DATE AND EFFECTIVE_END_DATE`.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ASSIGNMENT_ID` | NUMBER |  | Assignment |
| `EFFECTIVE_END_DATE` | DATE |  | Effective end date |
| `EFFECTIVE_START_DATE` | DATE |  | Effective start date |
| `CREATOR_TYPE` | VARCHAR2 |  | Creator type |
| `ELEMENT_ENTRY_ID` | NUMBER |  | Element entry |
| `ELEMENT_LINK_ID` | NUMBER |  | Element link |
| `ELEMENT_TYPE_ID` | NUMBER |  | Element type |
| `ENTRY_TYPE` | VARCHAR2 |  | Element entry type |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ASSIGNMENT_ID` | [`PER_ALL_ASSIGNMENTS_F`](#per_all_assignments_f) | matches ASSIGNMENT_ID |

## PAY_ELEMENT_LINKS_F

Element links

> Date-tracked: for the current row use `TRUNC(SYSDATE) BETWEEN EFFECTIVE_START_DATE AND EFFECTIVE_END_DATE`.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `EFFECTIVE_END_DATE` | DATE |  | Effective end date |
| `EFFECTIVE_START_DATE` | DATE |  | Effective start date |
| `ELEMENT_LINK_ID` | NUMBER |  | Element link |
| `ELEMENT_TYPE_ID` | NUMBER |  | Element type |
| `BUSINESS_GROUP_ID` | NUMBER |  | Business group |

## PAY_INPUT_VALUES_F

Input values of an element

> Date-tracked: for the current row use `TRUNC(SYSDATE) BETWEEN EFFECTIVE_START_DATE AND EFFECTIVE_END_DATE`.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `EFFECTIVE_END_DATE` | DATE |  | Effective end date |
| `EFFECTIVE_START_DATE` | DATE |  | Effective start date |
| `INPUT_VALUE_ID` | NUMBER |  | Input value |
| `ELEMENT_TYPE_ID` | NUMBER |  | Element type |
| `NAME` | VARCHAR2 |  | Name |
| `UOM` | VARCHAR2 |  | Unit * |
| `DISPLAY_SEQUENCE` | NUMBER |  | Display order * |

## PAY_RUN_RESULTS

Payroll run results

**Primary key:** `RUN_RESULT_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `RUN_RESULT_ID` | NUMBER |  | Run result |
| `ASSIGNMENT_ACTION_ID` | NUMBER |  | Assignment action |
| `ELEMENT_TYPE_ID` | NUMBER |  | Element type |
| `STATUS` | VARCHAR2 |  | Status * |
| `SOURCE_ID` | NUMBER |  | Source * |
| `SOURCE_TYPE` | VARCHAR2 |  | Source type * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ASSIGNMENT_ACTION_ID` | [`PAY_ASSIGNMENT_ACTIONS`](#pay_assignment_actions) | matches ASSIGNMENT_ACTION_ID |

## PAY_RUN_RESULT_VALUES

Values of payroll run results

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `INPUT_VALUE_ID` | NUMBER |  | Input value |
| `RESULT_VALUE` | VARCHAR2 |  | Result value |
| `RUN_RESULT_ID` | NUMBER |  | Run result |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `RUN_RESULT_ID` | [`PAY_RUN_RESULTS`](#pay_run_results) | matches RUN_RESULT_ID |

## PAY_COST_ALLOCATION_KEYFLEX

Payroll cost allocation segments

**Primary key:** `COST_ALLOCATION_KEYFLEX_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `COST_ALLOCATION_KEYFLEX_ID` | NUMBER |  | Cost allocation key flexfield |
| `SEGMENT1` | VARCHAR2 |  | First segment |
| `SEGMENT2` | VARCHAR2 |  | Second segment |
| `SEGMENT3` | VARCHAR2 |  | Third segment |
| `SEGMENT4` | VARCHAR2 |  | Fourth segment |

## PER_TIME_PERIODS

Payroll periods

**Primary key:** `TIME_PERIOD_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `TIME_PERIOD_ID` | NUMBER |  | Time period |
| `PERIOD_NAME` | VARCHAR2 |  | Period name |
| `END_DATE` | DATE |  | End date |
| `START_DATE` | DATE |  | Start date |
| `PAYROLL_ID` | NUMBER |  | Payroll * |
| `PERIOD_NUM` | NUMBER |  | Period number * |
| `PERIOD_TYPE` | VARCHAR2 |  | Period type * |
| `REGULAR_PAYMENT_DATE` | DATE |  | Regular payment date * |
| `CUT_OFF_DATE` | DATE |  | Cut off date * |
