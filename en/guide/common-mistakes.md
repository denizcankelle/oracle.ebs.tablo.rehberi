# Common Mistakes

[← Home](../README.md)

## 1. Forgetting the `ORG_ID` filter

`_ALL` tables hold all operating units together. Write `ORG_ID` in a report for one company.

## 2. Mixing up `ORG_ID` and `ORGANIZATION_ID`

`ORG_ID` is the operating unit and `ORGANIZATION_ID` is mostly the inventory organization. Do not join them to each other.

## 3. Joining items on `INVENTORY_ITEM_ID` only

[`MTL_SYSTEM_ITEMS_B`](../modules/13-stok-tanim.md#mtl_system_items_b) has a row per organization. Without `ORGANIZATION_ID` the rows multiply.

## 4. Forgetting the language filter

`_TL` tables have one row per language. Write `LANGUAGE = USERENV('LANG')`.

## 5. Getting no rows from names without `_ALL`

Names such as `PO_HEADERS` and `OE_ORDER_HEADERS` are filtered by the operating unit of the session. Use the table ending in `_ALL`.

## 6. Counting employee history

[`PER_ALL_PEOPLE_F`](../modules/20-insan-kaynaklari.md#per_all_people_f) and [`PER_ALL_ASSIGNMENTS_F`](../modules/20-insan-kaynaklari.md#per_all_assignments_f) keep a new row for each change. Filter by today within the effective dates, and for assignments also write `PRIMARY_FLAG = 'Y'`.

## 7. Taking the invoice total from distributions

The invoice amount is in [`AP_INVOICES_ALL`](../modules/03-borclar.md#ap_invoices_all). [`AP_INVOICE_DISTRIBUTIONS_ALL`](../modules/03-borclar.md#ap_invoice_distributions_all) also contains tax, freight and reversal rows.

## 8. Looking for the open amount on the invoice

[`RA_CUSTOMER_TRX_ALL`](../modules/05-alacaklar.md#ra_customer_trx_all) does not hold the open amount. It is `AMOUNT_DUE_REMAINING` in [`AR_PAYMENT_SCHEDULES_ALL`](../modules/05-alacaklar.md#ar_payment_schedules_all).

## 9. Using today's balance for a past date

`AMOUNT_DUE_REMAINING` is the current state. For a balance on a past date, roll back applications and adjustments by `GL_DATE`.

## 10. Adding summary accounts to a trial balance

[`GL_BALANCES`](../modules/01-genel-muhasebe.md#gl_balances) also contains summary accounts. Write `TEMPLATE_ID IS NULL` and `ACTUAL_FLAG = 'A'`.

## 11. Counting currency balances twice

[`GL_BALANCES`](../modules/01-genel-muhasebe.md#gl_balances) keeps separate rows for foreign currencies. For ledger currency, match `CURRENCY_CODE` with the one in [`GL_LEDGERS`](../modules/01-genel-muhasebe.md#gl_ledgers).

## 12. Using the wrong quantity unit

`TRANSACTION_QUANTITY` is in the unit of the transaction. Use `PRIMARY_QUANTITY` or `PRIMARY_TRANSACTION_QUANTITY` for totals.

## 13. Reading order quantities only from the line

Receiving and billing are tracked in [`PO_LINE_LOCATIONS_ALL`](../modules/10-satinalma.md#po_line_locations_all). For blanket agreements the releases are in [`PO_RELEASES_ALL`](../modules/10-satinalma.md#po_releases_all).

## 14. Getting no rows from `XLA_TRANSACTION_ENTITIES`

A security policy can hide rows when you read it through `APPS`. If you have access, use `XLA.XLA_TRANSACTION_ENTITIES`. *

## 15. Writing directly to the tables

Oracle does not support systems changed by direct `INSERT` or `UPDATE`. Use the interface tables (`_INTERFACE`) or Oracle's API packages.
