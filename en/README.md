[Türkçe](../README.md)

# Oracle E-Business Suite Table Guide

A reference for the Oracle E-Business Suite (EBS, Oracle Applications) database, organized by module. 491 tables and 5,434 fields with their descriptions, codes and relations. It is based on release 12, with the differences from 11i noted.

> **Note:** The descriptions were prepared with the help of AI. This project is not official Oracle documentation and may contain errors. Check your own system before relying on them.

**[Search tables, fields or ready-made queries](https://denizcankelle.github.io/oracle.ebs.tablo.rehberi/en/)** (works on phones too). Type your operating unit number and the queries will use it.

Oracle Fusion Cloud ERP is a different product. Some table names look alike, but this guide does not cover it.

## Modules

| Module | Tables |
|---|---|
| [General Ledger (GL)](modules/01-genel-muhasebe.md) | 32 |
| [Subledger Accounting (XLA)](modules/02-alt-defter.md) | 9 |
| [Payables (AP)](modules/03-borclar.md) | 30 |
| [Suppliers and Payment Setup](modules/04-tedarikci.md) | 14 |
| [Receivables (AR)](modules/05-alacaklar.md) | 35 |
| [Customers and Parties (TCA)](modules/06-musteri.md) | 19 |
| [Cash Management (CE)](modules/07-banka.md) | 11 |
| [Tax (E-Business Tax)](modules/08-vergi.md) | 11 |
| [Fixed Assets (FA)](modules/09-duran-varlik.md) | 20 |
| [Purchasing (PO)](modules/10-satinalma.md) | 30 |
| [Order Management (OM)](modules/11-siparis.md) | 21 |
| [Shipping (WSH)](modules/12-sevkiyat.md) | 9 |
| [Items and Setup (INV)](modules/13-stok-tanim.md) | 27 |
| [Inventory Transactions (INV)](modules/14-stok-hareket.md) | 30 |
| [Cost Management (CST)](modules/15-maliyet.md) | 14 |
| [Manufacturing (WIP and BOM)](modules/16-uretim.md) | 34 |
| [Process Manufacturing (OPM)](modules/17-proses-uretim.md) | 10 |
| [Planning (MRP and ASCP)](modules/18-planlama.md) | 14 |
| [Projects (PA)](modules/19-proje.md) | 28 |
| [Human Resources and Payroll (HR)](modules/20-insan-kaynaklari.md) | 27 |
| [Organizations and Company Structure](modules/21-kurulus.md) | 8 |
| [System Administration (FND)](modules/22-sistem.md) | 58 |

## Other pages

- [List of all tables](https://denizcankelle.github.io/oracle.ebs.tablo.rehberi/en/tablolar.html): a separate page for each table
- [Quick start: most used tables, connecting, basic concepts, 11i and 12 differences, code lists](guide/tables.md)
- [Reports](reports/README.md): aging, open invoices, trial balance, account transactions, stock, open orders, monthly sales, jobs, tax, fixed assets, payments, access, profitability, inventory turnover, purchasing performance, VAT check
- How to: [Oracle EBS: open purchase orders query](https://denizcankelle.github.io/erp.tablo.rehberi/en/nasil/oracle-ebs-acik-satinalma-siparisleri.html), [Oracle EBS: open customer invoices query](https://denizcankelle.github.io/erp.tablo.rehberi/en/nasil/oracle-ebs-musteri-acik-faturalari.html), [Oracle EBS: which table holds on-hand quantity?](https://denizcankelle.github.io/erp.tablo.rehberi/en/nasil/oracle-ebs-stok-miktari.html)
- [Table relations](guide/relations.md) ([view on the site](https://denizcankelle.github.io/erp.tablo.rehberi/en/sema/oracle-ebs.html))
- [Common mistakes](guide/common-mistakes.md)
- [Checking against your own system](../dogrulama/README.md) (Turkish)
- [Version and changes](CHANGELOG.md)

Search across all programs and table equivalents: [ERP Table Guide](https://denizcankelle.github.io/erp.tablo.rehberi/en/)

AI tools such as Claude can read table and field names straight from this guide: [AI connection (MCP)](https://github.com/denizcankelle/erp.tablo.rehberi/blob/main/mcp/README.md#english)

## Reading notes

- **`*` mark:** the field was seen in at most one of the queries examined or was written from general knowledge. Fields without the mark are used in at least two query files.
- **Types are estimates:** the sources had no type information, so types were derived from naming rules (`_ID` is a number, `_DATE` a date). Lengths are not given.
- **Field lists are not complete:** the fields used in queries were taken. `ATTRIBUTE`, `GLOBAL_ATTRIBUTE` and most `SEGMENT` columns are not listed.
- **Not included:** EBS has tens of thousands of tables; the most used ones were selected. Country-specific tables and modules such as CRM, training and benefits are missing.
- "Ledger currency" is Oracle's functional currency, "installment" is a payment schedule row, and "job" is a discrete WIP job unless the page is about human resources.
- The sample queries are for Oracle Database and only read data.

## How it was prepared

A script worked out which table has which field from public EBS queries: it resolved the table aliases and counted the `alias.field` uses. Well-known fields were added with `*` to tables with little evidence. Relations and primary keys follow field names and the known structure of EBS. The reports were not run on a real EBS system but with made-up data on DuckDB (translated from Oracle SQL), and the results were compared with values worked out by hand.

## Sources

- [petersun2019/222oracle-e-business-suite-sql-scripts](https://github.com/petersun2019/222oracle-e-business-suite-sql-scripts) (Apache 2.0)
- [abosrie13/ebs-mcp](https://github.com/abosrie13/ebs-mcp) (Apache 2.0)
- [Enginatics/ai-skills](https://github.com/Enginatics/ai-skills) (MIT)
- [jnandanavanam-byte/ebs-sql-assistant](https://github.com/jnandanavanam-byte/ebs-sql-assistant) (MIT)
- [pawoj95/oracle-sql-library](https://github.com/pawoj95/oracle-sql-library) (MIT)
- [iwanhe/EBS-PLSQL](https://github.com/iwanhe/EBS-PLSQL) (MIT)
- [hungtin3/SQL4OracleEBS](https://github.com/hungtin3/SQL4OracleEBS) (public domain)

Only table and field names were learned from these repositories; no query text or descriptions were taken. The names were also cross-checked with other public EBS queries. No text was copied from Oracle documentation.

## Contributing

If you see a missing or wrong description, fill in the [correction form](https://github.com/denizcankelle/oracle.ebs.tablo.rehberi/issues/new?template=fix-description.yml) or open a pull request. Do not share real company data, passwords or connection details, and do not copy text from Oracle documentation. The English texts are in `ceviri/en.json`; after a change, run `python arac/veri_uret.py`, `python arac/en_uret.py`, `python arac/sayfa_uret.py` and `python arac/denetle.py` in this order. GitHub runs the same check automatically.

## License

[Apache 2.0](../LICENSE). Source notices are in the [NOTICE](../NOTICE) file.

Oracle and E-Business Suite are trademarks of Oracle Corporation. This project is not affiliated with Oracle.
