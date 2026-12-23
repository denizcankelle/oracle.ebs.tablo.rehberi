# Sık Yapılan Hatalar

[← Ana sayfa](../README.md)

## 1. `ORG_ID` süzgecini unutmak

`_ALL` tabloları bütün faaliyet birimlerini birlikte tutar. Tek şirketin raporunda `ORG_ID` yazın.

## 2. `ORG_ID` ile `ORGANIZATION_ID` sütunlarını karıştırmak

`ORG_ID` faaliyet birimi, `ORGANIZATION_ID` çoğunlukla depo organizasyonudur. İkisi birbirine bağlanmaz.

## 3. Stok kartını yalnızca `INVENTORY_ITEM_ID` ile bağlamak

[`MTL_SYSTEM_ITEMS_B`](../moduller/13-stok-tanim.md#mtl_system_items_b) her organizasyon için ayrı satır tutar. `ORGANIZATION_ID` yazılmazsa satırlar çoğalır.

## 4. Dil süzgecini unutmak

`_TL` tablolarında her dil için bir satır vardır. `LANGUAGE = USERENV('LANG')` yazın.

## 5. `_ALL` olmayan addan boş sonuç almak

`PO_HEADERS`, `OE_ORDER_HEADERS` gibi adlar oturumdaki faaliyet birimine göre süzülür. `_ALL` ile biten tabloyu kullanın.

## 6. Çalışan geçmişini saymak

[`PER_ALL_PEOPLE_F`](../moduller/20-insan-kaynaklari.md#per_all_people_f) ve [`PER_ALL_ASSIGNMENTS_F`](../moduller/20-insan-kaynaklari.md#per_all_assignments_f) her değişiklik için yeni satır tutar. Bugünün tarihini geçerlilik aralığıyla süzün; atamalarda ayrıca `PRIMARY_FLAG = 'Y'` yazın.

## 7. Fatura toplamını dağıtımlardan almak

Fatura tutarı [`AP_INVOICES_ALL`](../moduller/03-borclar.md#ap_invoices_all) tablosundadır. [`AP_INVOICE_DISTRIBUTIONS_ALL`](../moduller/03-borclar.md#ap_invoice_distributions_all) vergi, navlun ve ters kayıt satırlarını da içerir.

## 8. Kalan alacağı faturadan aramak

[`RA_CUSTOMER_TRX_ALL`](../moduller/05-alacaklar.md#ra_customer_trx_all) kalan tutarı tutmaz. Kalan [`AR_PAYMENT_SCHEDULES_ALL`](../moduller/05-alacaklar.md#ar_payment_schedules_all) tablosundaki `AMOUNT_DUE_REMAINING` alanındadır.

## 9. Bugünkü bakiyeyi geçmiş tarih için kullanmak

`AMOUNT_DUE_REMAINING` bugünkü durumdur. Geçmiş bir tarihteki bakiye için uygulamaları ve düzeltmeleri `GL_DATE` ile geri alın.

## 10. Mizanda özet hesapları toplamak

[`GL_BALANCES`](../moduller/01-genel-muhasebe.md#gl_balances) özet hesapları da içerir. `TEMPLATE_ID IS NULL` ve `ACTUAL_FLAG = 'A'` yazın.

## 11. Dövizli bakiyeyi iki kez saymak

[`GL_BALANCES`](../moduller/01-genel-muhasebe.md#gl_balances) döviz satırlarını ayrı tutar. Defter para birimi için `CURRENCY_CODE` değerini [`GL_LEDGERS`](../moduller/01-genel-muhasebe.md#gl_ledgers) kaydındaki ile eşitleyin.

## 12. Stok miktarında yanlış birim

`TRANSACTION_QUANTITY` hareketin birimindedir. Toplam alırken `PRIMARY_QUANTITY` veya `PRIMARY_TRANSACTION_QUANTITY` kullanın.

## 13. Sipariş miktarını yalnızca satırdan okumak

Teslim ve faturalama [`PO_LINE_LOCATIONS_ALL`](../moduller/10-satinalma.md#po_line_locations_all) düzeyinde izlenir. Çerçeve siparişlerde çekişler [`PO_RELEASES_ALL`](../moduller/10-satinalma.md#po_releases_all) tablosundadır.

## 14. `XLA_TRANSACTION_ENTITIES` tablosundan boş sonuç almak

`APPS` üzerinden okurken güvenlik kuralı satırları gizleyebilir. Yetkiniz varsa `XLA.XLA_TRANSACTION_ENTITIES` yazın. *

## 15. Tablolara doğrudan yazmak

Oracle, doğrudan `INSERT` ve `UPDATE` yapılan sistemi desteklemez. Aktarım tablolarını (`_INTERFACE`) veya Oracle'ın API paketlerini kullanın.
