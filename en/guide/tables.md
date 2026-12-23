# Most Used Tables and Codes

[← Home](../README.md)

## Where to start

| Looking for | Table |
|---|---|
| Customer | [`HZ_CUST_ACCOUNTS`](../modules/06-musteri.md#hz_cust_accounts), [`HZ_PARTIES`](../modules/06-musteri.md#hz_parties), [`HZ_CUST_SITE_USES_ALL`](../modules/06-musteri.md#hz_cust_site_uses_all) |
| Supplier | [`AP_SUPPLIERS`](../modules/04-tedarikci.md#ap_suppliers), [`AP_SUPPLIER_SITES_ALL`](../modules/04-tedarikci.md#ap_supplier_sites_all) |
| Item | [`MTL_SYSTEM_ITEMS_B`](../modules/13-stok-tanim.md#mtl_system_items_b), [`MTL_ITEM_CATEGORIES`](../modules/13-stok-tanim.md#mtl_item_categories) |
| On-hand quantity | [`MTL_ONHAND_QUANTITIES_DETAIL`](../modules/14-stok-hareket.md#mtl_onhand_quantities_detail) |
| Material transactions | [`MTL_MATERIAL_TRANSACTIONS`](../modules/14-stok-hareket.md#mtl_material_transactions), [`MTL_TRANSACTION_TYPES`](../modules/14-stok-hareket.md#mtl_transaction_types) |
| Sales order | [`OE_ORDER_HEADERS_ALL`](../modules/11-siparis.md#oe_order_headers_all), [`OE_ORDER_LINES_ALL`](../modules/11-siparis.md#oe_order_lines_all) |
| Shipping | [`WSH_DELIVERY_DETAILS`](../modules/12-sevkiyat.md#wsh_delivery_details), [`WSH_NEW_DELIVERIES`](../modules/12-sevkiyat.md#wsh_new_deliveries) |
| Customer invoice | [`RA_CUSTOMER_TRX_ALL`](../modules/05-alacaklar.md#ra_customer_trx_all), [`RA_CUSTOMER_TRX_LINES_ALL`](../modules/05-alacaklar.md#ra_customer_trx_lines_all) |
| Open receivables, due dates | [`AR_PAYMENT_SCHEDULES_ALL`](../modules/05-alacaklar.md#ar_payment_schedules_all) |
| Receipts | [`AR_CASH_RECEIPTS_ALL`](../modules/05-alacaklar.md#ar_cash_receipts_all), [`AR_RECEIVABLE_APPLICATIONS_ALL`](../modules/05-alacaklar.md#ar_receivable_applications_all) |
| Requisition | [`PO_REQUISITION_HEADERS_ALL`](../modules/10-satinalma.md#po_requisition_headers_all), [`PO_REQUISITION_LINES_ALL`](../modules/10-satinalma.md#po_requisition_lines_all) |
| Purchase order | [`PO_HEADERS_ALL`](../modules/10-satinalma.md#po_headers_all), [`PO_LINES_ALL`](../modules/10-satinalma.md#po_lines_all), [`PO_LINE_LOCATIONS_ALL`](../modules/10-satinalma.md#po_line_locations_all) |
| Goods receipt | [`RCV_SHIPMENT_HEADERS`](../modules/10-satinalma.md#rcv_shipment_headers), [`RCV_TRANSACTIONS`](../modules/10-satinalma.md#rcv_transactions) |
| Supplier invoice, open payables | [`AP_INVOICES_ALL`](../modules/03-borclar.md#ap_invoices_all), [`AP_PAYMENT_SCHEDULES_ALL`](../modules/03-borclar.md#ap_payment_schedules_all) |
| Supplier payment | [`AP_CHECKS_ALL`](../modules/03-borclar.md#ap_checks_all), [`AP_INVOICE_PAYMENTS_ALL`](../modules/03-borclar.md#ap_invoice_payments_all) |
| Journal entry, balances | [`GL_JE_HEADERS`](../modules/01-genel-muhasebe.md#gl_je_headers), [`GL_JE_LINES`](../modules/01-genel-muhasebe.md#gl_je_lines), [`GL_BALANCES`](../modules/01-genel-muhasebe.md#gl_balances) |
| Chart of accounts | [`GL_CODE_COMBINATIONS`](../modules/01-genel-muhasebe.md#gl_code_combinations), [`FND_FLEX_VALUES_TL`](../modules/22-sistem.md#fnd_flex_values_tl) |
| Source of an accounting line | [`XLA_AE_LINES`](../modules/02-alt-defter.md#xla_ae_lines), [`XLA_AE_HEADERS`](../modules/02-alt-defter.md#xla_ae_headers), [`XLA_TRANSACTION_ENTITIES`](../modules/02-alt-defter.md#xla_transaction_entities) |
| Tax | [`ZX_LINES`](../modules/08-vergi.md#zx_lines), [`ZX_RATES_B`](../modules/08-vergi.md#zx_rates_b) |
| Bank | [`CE_BANK_ACCOUNTS`](../modules/07-banka.md#ce_bank_accounts), [`CE_STATEMENT_LINES`](../modules/07-banka.md#ce_statement_lines) |
| Fixed assets | [`FA_ADDITIONS_B`](../modules/09-duran-varlik.md#fa_additions_b), [`FA_BOOKS`](../modules/09-duran-varlik.md#fa_books), [`FA_DEPRN_SUMMARY`](../modules/09-duran-varlik.md#fa_deprn_summary) |
| Job, bill of materials | [`WIP_DISCRETE_JOBS`](../modules/16-uretim.md#wip_discrete_jobs), [`BOM_STRUCTURES_B`](../modules/16-uretim.md#bom_structures_b), [`BOM_COMPONENTS_B`](../modules/16-uretim.md#bom_components_b) |
| Item cost | [`CST_ITEM_COSTS`](../modules/15-maliyet.md#cst_item_costs), [`CST_ITEM_COST_DETAILS`](../modules/15-maliyet.md#cst_item_cost_details) |
| Projects | [`PA_PROJECTS_ALL`](../modules/19-proje.md#pa_projects_all), [`PA_TASKS`](../modules/19-proje.md#pa_tasks), [`PA_EXPENDITURE_ITEMS_ALL`](../modules/19-proje.md#pa_expenditure_items_all) |
| Employees | [`PER_ALL_PEOPLE_F`](../modules/20-insan-kaynaklari.md#per_all_people_f), [`PER_ALL_ASSIGNMENTS_F`](../modules/20-insan-kaynaklari.md#per_all_assignments_f) |
| Users, access, report requests | [`FND_USER`](../modules/22-sistem.md#fnd_user), [`FND_USER_RESP_GROUPS_DIRECT`](../modules/22-sistem.md#fnd_user_resp_groups_direct), [`FND_CONCURRENT_REQUESTS`](../modules/22-sistem.md#fnd_concurrent_requests) |

## How to connect

- Tables live in module schemas (`AR`, `AP`, `GL`, `INV`, `ONT`, `PO`). The `APPS` schema has synonyms for all of them; the queries here are for `APPS` or a read-only user with the same synonyms.
- Do not ask for the `APPS` password for reporting; ask your administrator for a read-only user.
- In release 12.2 tables also have views ending in `#`. The `APPS` synonyms point to the right version, so do not go to the table directly.

## Basic concepts

### Operating unit: `ORG_ID`

Tables ending in `_ALL` hold all operating units together. The unit is in `ORG_ID`; [`HR_OPERATING_UNITS`](../modules/21-kurulus.md#hr_operating_units) lists them. The same name without `_ALL` (for example `PO_HEADERS`) is filtered by the session and returns nothing until you set the context:

```sql
BEGIN
  mo_global.set_policy_context('S', 204);
END;
```

### Inventory organization: `ORGANIZATION_ID`

`ORGANIZATION_ID` in inventory, manufacturing and shipping tables is the inventory organization ([`MTL_PARAMETERS`](../modules/13-stok-tanim.md#mtl_parameters)), not the operating unit. The same item has a row in each organization, so join on both columns.

### Name suffixes

| Suffix | Meaning |
|---|---|
| `_ALL` | All operating units |
| `_B`, `_TL` | Base record and its names by language |
| `_VL` | Base record joined to the name in the session language (view) |
| `_F` | Date-tracked |
| `_V` | View |
| `_KFV` | View with concatenated segments |
| `_INTERFACE`, `_IFACE` | Table for importing data |

### Segments: `SEGMENT1` … `SEGMENT30`

Account codes, item numbers, categories and asset locations are split into segments. What each segment means depends on the setup, which is in [`FND_ID_FLEX_SEGMENTS`](../modules/22-sistem.md#fnd_id_flex_segments). For readable codes use `CONCATENATED_SEGMENTS` in the `_KFV` view.

### Extra fields: `ATTRIBUTE1` … `ATTRIBUTE15`

Fields added by your company are kept in these columns. Their use is described in [`FND_DESCR_FLEX_COLUMN_USAGES`](../modules/22-sistem.md#fnd_descr_flex_column_usages). They are not listed in this guide.

### The accounting chain

In release 12, invoices, payments and receipts are first accounted in the subledger ([`XLA_AE_HEADERS`](../modules/02-alt-defter.md#xla_ae_headers), [`XLA_AE_LINES`](../modules/02-alt-defter.md#xla_ae_lines)) and then transferred to the general ledger. [`GL_IMPORT_REFERENCES`](../modules/01-genel-muhasebe.md#gl_import_references) leads from a GL line back to the document.

### Common columns

`CREATED_BY`, `CREATION_DATE`, `LAST_UPDATED_BY`, `LAST_UPDATE_DATE` and `LAST_UPDATE_LOGIN` are in almost every table. The user numbers link to [`FND_USER`](../modules/22-sistem.md#fnd_user).

## Differences between release 11i and 12

| Topic | 11i | 12 |
|---|---|---|
| Ledger | [`GL_SETS_OF_BOOKS`](../modules/01-genel-muhasebe.md#gl_sets_of_books), `SET_OF_BOOKS_ID` | [`GL_LEDGERS`](../modules/01-genel-muhasebe.md#gl_ledgers), `LEDGER_ID` |
| Supplier | [`PO_VENDORS`](../modules/04-tedarikci.md#po_vendors), [`PO_VENDOR_SITES_ALL`](../modules/04-tedarikci.md#po_vendor_sites_all) | [`AP_SUPPLIERS`](../modules/04-tedarikci.md#ap_suppliers), [`AP_SUPPLIER_SITES_ALL`](../modules/04-tedarikci.md#ap_supplier_sites_all) |
| Supplier invoice line | None, distributions only | [`AP_INVOICE_LINES_ALL`](../modules/03-borclar.md#ap_invoice_lines_all) |
| Bank account | `AP_BANK_ACCOUNTS_ALL` | [`CE_BANK_ACCOUNTS`](../modules/07-banka.md#ce_bank_accounts), [`IBY_EXT_BANK_ACCOUNTS`](../modules/04-tedarikci.md#iby_ext_bank_accounts) |
| Tax | [`AP_TAX_CODES_ALL`](../modules/03-borclar.md#ap_tax_codes_all), `AR_VAT_TAX_ALL` | [`ZX_LINES`](../modules/08-vergi.md#zx_lines), [`ZX_RATES_B`](../modules/08-vergi.md#zx_rates_b) |
| Subledger accounting | `AP_AE_LINES_ALL` | [`XLA_AE_LINES`](../modules/02-alt-defter.md#xla_ae_lines) |
| Bill of materials | [`BOM_BILL_OF_MATERIALS`](../modules/16-uretim.md#bom_bill_of_materials), [`BOM_INVENTORY_COMPONENTS`](../modules/16-uretim.md#bom_inventory_components) | [`BOM_STRUCTURES_B`](../modules/16-uretim.md#bom_structures_b), [`BOM_COMPONENTS_B`](../modules/16-uretim.md#bom_components_b) |

Most of the old names remain as views in release 12, so old queries usually still work.

## Code lists

### `GL_JE_HEADERS.STATUS`: journal status

| Code | Meaning |
|---|---|
| `P` | Posted |
| `U` | Unposted |
| Other letters | An error found while posting |

### `ACTUAL_FLAG`: entry type (journals and balances)

| Code | Meaning |
|---|---|
| `A` | Actual |
| `B` | Budget |
| `E` | Encumbrance |

### `GL_PERIOD_STATUSES.CLOSING_STATUS`: period status

| Code | Meaning |
|---|---|
| `O` | Open |
| `C` | Closed |
| `F` | Future |
| `N` | Never opened |
| `P` | Permanently closed |
| `W` | Close pending |

### `APPLICATION_ID`: common applications

| Number | Application |
|---|---|
| 101 | General Ledger (GL) |
| 140 | Assets (FA) |
| 200 | Payables (AP) |
| 201 | Purchasing (PO) |
| 222 | Receivables (AR) |
| 260 | Cash Management (CE) |
| 275 | Projects (PA) |
| 401 | Inventory (INV) |
| 660 | Order Management (OM) |
| 707 | Cost Management (CST) |

### `AR_PAYMENT_SCHEDULES_ALL.CLASS`: class of receivable

| Code | Meaning |
|---|---|
| `INV` | Invoice |
| `CM` | Credit memo |
| `DM` | Debit memo |
| `PMT` | Receipt |
| `CB` | Chargeback |
| `DEP`, `GUAR` | Deposit, guarantee |

### `AR_RECEIVABLE_APPLICATIONS_ALL.STATUS`: receipt application

| Code | Meaning |
|---|---|
| `APP` | Applied to an invoice |
| `UNAPP` | Unapplied |
| `ACC` | On account |
| `UNID` | Unidentified |

### `AP_INVOICES_ALL.PAYMENT_STATUS_FLAG`: payment status

| Code | Meaning |
|---|---|
| `N` | Not paid |
| `P` | Partially paid |
| `Y` | Paid |

### `AP_INVOICE_DISTRIBUTIONS_ALL.MATCH_STATUS_FLAG`: invoice validation

| Code | Meaning |
|---|---|
| `A` | Validated |
| `T` | Tested, has a hold |
| `N` or null | Never validated |
| `S` | Stopped |

### `WIP_DISCRETE_JOBS.STATUS_TYPE`: job status

| Code | Meaning |
|---|---|
| 1 | Unreleased |
| 3 | Released |
| 4 | Complete |
| 5 | Complete, no charges |
| 6 | On hold |
| 7 | Cancelled |
| 12 | Closed |
| 14, 15 | Pending close, failed close |

### `WSH_DELIVERY_DETAILS.RELEASED_STATUS`: delivery line status

| Code | Meaning |
|---|---|
| `N` | Not ready to release |
| `R` | Ready to release |
| `S` | Released to warehouse |
| `Y` | Staged |
| `C` | Shipped |
| `B` | Backordered |
| `D` | Cancelled |

### `MTL_MATERIAL_TRANSACTIONS.TRANSACTION_ACTION_ID`: action of a material transaction

| Code | Meaning |
|---|---|
| 1 | Issue from stores |
| 2 | Subinventory transfer |
| 3 | Direct organization transfer |
| 12 | Intransit receipt |
| 21 | Intransit shipment |
| 24 | Cost update |
| 27 | Receipt into stores |
| 31 | Assembly completion |
| 32 | Assembly return |

### `MTL_PARAMETERS.PRIMARY_COST_METHOD`: costing method

| Code | Meaning |
|---|---|
| 1 | Standard |
| 2 | Average |
| 5 | FIFO |
| 6 | LIFO |

### `FND_CONCURRENT_REQUESTS`: phase and status

| `PHASE_CODE`, `STATUS_CODE` | Meaning |
|---|---|
| `P` | Pending |
| `R` | Running |
| `C`, `C` | Completed, normal |
| `C`, `G` | Completed, warning |
| `C`, `E` | Completed, error |
| `C`, `X` | Terminated |
| `C`, `D` | Cancelled |
| `I` | Inactive |

### `FND_PROFILE_OPTION_VALUES.LEVEL_ID`: profile level

| Code | Meaning |
|---|---|
| 10001 | Site |
| 10002 | Application |
| 10003 | Responsibility |
| 10004 | User |
| 10005 | Server |
| 10006 | Organization |

You can find the meaning of other codes in the lookup lists. The list depends on the column, so search by code and name:

```sql
SELECT lookup_type, lookup_code, meaning
FROM fnd_lookup_values
WHERE lookup_type = 'WIP_JOB_STATUS'
  AND language = USERENV('LANG')
ORDER BY lookup_code;
```

Inventory, manufacturing and costing read their numeric codes from the `MFG_LOOKUPS` view.
