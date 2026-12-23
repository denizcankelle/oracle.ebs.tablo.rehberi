# Reports

[← Home](../README.md)

| Report | What it shows |
|---|---|
| [Customer aging](01-musteri-yaslandirma.sql) | Open receivables by days overdue: 30/60/90 |
| [Open supplier invoices](02-tedarikci-acik-faturalar.sql) | Invoices to pay, due date and delay |
| [Trial balance](03-mizan.sql) | Opening, activity and closing balance of accounts in a period |
| [Account transactions](04-hesap-hareketleri.sql) | Journal lines of an account in a period |
| [On-hand stock and value](05-stok-durumu.sql) | Quantity and value by organization and subinventory |
| [Slow-moving stock](06-hareketsiz-stok.sql) | Items with no issue for a long time |
| [Open sales orders](07-acik-satis-siparisleri.sql) | Order lines waiting to be shipped |
| [Open purchase orders](08-acik-satinalma-siparisleri.sql) | Order lines waiting to be received |
| [Monthly sales](09-aylik-satis.sql) | Net invoiced amount by customer and month |
| [Open jobs](10-acik-is-emirleri.sql) | Released jobs, remaining quantity and delay |
| [Tax summary](11-vergi-ozeti.sql) | Taxable amount and tax by rate for purchases and sales |
| [Fixed asset register](12-duran-varlik.sql) | Cost, accumulated depreciation and net book value |
| [Supplier payments](13-tedarikci-odemeleri.sql) | Payments in a period and the invoices they paid |
| [Unapplied receipts](14-uygulanmamis-tahsilatlar.sql) | Customer receipts not matched to an invoice |
| [From journal to source document](15-yevmiyeden-belgeye.sql) | Which invoice, payment or receipt a journal line came from |
| [User responsibilities](16-kullanici-yetkileri.sql) | Active users and their current responsibilities |
| [Failed concurrent requests](17-hatali-istekler.sql) | Programs that recently ended with an error, warning or termination |
| [Status of accounting periods](18-donem-durumu.sql) | Which periods are open in each module |
| [Item profitability](19-urun-karliligi.sql) | Net sales, cost, profit and margin by item |
| [Inventory turnover](20-stok-devir-hizi.sql) | Issues divided by average stock, and days on hand |
| [Purchasing performance](21-satinalma-performansi.sql) | On-time delivery, delay and fill rate by vendor |
| [VAT check](22-kdv-kontrolu.sql) | Differences between recorded VAT and VAT calculated from the rate |

## Before you run them

- The queries are for **Oracle Database** and release 12. Run them as `APPS` or a read-only user with the same synonyms.
- Replace `204` with your operating unit: `SELECT organization_id, name FROM hr_operating_units`.
- `M1` is the inventory organization code: `SELECT organization_code FROM mtl_parameters`. Ledger number: `SELECT ledger_id, name FROM gl_ledgers`.
- Write the period name as it is in your setup (such as `DEC-26` or `12-26`).
- Change dates, periods and day counts in the `p` section at the top of each query.
- The item number is assumed to be `SEGMENT1`. If yours has several segments, use `concatenated_segments` from the `mtl_system_items_b_kfv` view.
- On large tables, try a short date range first. The queries only read data.
- The queries were tested with made-up data, not on a real EBS system.
