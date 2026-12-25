[English](en/README.md)

# Oracle E-Business Suite Tablo Rehberi

Oracle E-Business Suite (EBS, Oracle Applications) veritabanı için modüllere ayrılmış Türkçe başvuru kaynağı. 491 tablo ve 5.434 alan; açıklamaları, kodları ve ilişkileriyle burada. Sürüm 12 esas alındı, 11i farkları ayrıca yazıldı.

> **Not:** Açıklamalar yapay zekâ yardımıyla hazırlanmıştır. Bu proje Oracle'ın resmî dokümanı değildir ve hata içerebilir. Kullanmadan önce kendi sisteminizde kontrol edin.

**[Tablo, alan veya hazır sorgu arayın](https://denizcankelle.github.io/oracle.ebs.tablo.rehberi/)** (telefonda da çalışır). Faaliyet biriminizin numarasını yazınca hazır sorgular ona göre değişir.

Oracle Fusion Cloud ERP ayrı bir programdır; bazı tablo adları benzese de bu rehber onu kapsamaz.

## Modüller

| Modül | Tablo sayısı |
|---|---|
| [Genel Muhasebe (GL)](moduller/01-genel-muhasebe.md) | 32 |
| [Alt Defter Muhasebesi (XLA)](moduller/02-alt-defter.md) | 9 |
| [Borçlar (AP)](moduller/03-borclar.md) | 30 |
| [Tedarikçi ve Ödeme Bilgileri](moduller/04-tedarikci.md) | 14 |
| [Alacaklar (AR)](moduller/05-alacaklar.md) | 35 |
| [Müşteri ve Taraflar (TCA)](moduller/06-musteri.md) | 19 |
| [Nakit Yönetimi (CE)](moduller/07-banka.md) | 11 |
| [Vergi (E-Business Tax)](moduller/08-vergi.md) | 11 |
| [Duran Varlık (FA)](moduller/09-duran-varlik.md) | 20 |
| [Satınalma (PO)](moduller/10-satinalma.md) | 30 |
| [Sipariş Yönetimi (OM)](moduller/11-siparis.md) | 21 |
| [Sevkiyat (WSH)](moduller/12-sevkiyat.md) | 9 |
| [Stok Kartı ve Tanımlar (INV)](moduller/13-stok-tanim.md) | 27 |
| [Stok Hareketleri (INV)](moduller/14-stok-hareket.md) | 30 |
| [Maliyet Yönetimi (CST)](moduller/15-maliyet.md) | 14 |
| [Üretim (WIP ve BOM)](moduller/16-uretim.md) | 34 |
| [Proses Üretim (OPM)](moduller/17-proses-uretim.md) | 10 |
| [Planlama (MRP ve ASCP)](moduller/18-planlama.md) | 14 |
| [Projeler (PA)](moduller/19-proje.md) | 28 |
| [İnsan Kaynakları ve Bordro (HR)](moduller/20-insan-kaynaklari.md) | 27 |
| [Kuruluş ve Şirket Yapısı](moduller/21-kurulus.md) | 8 |
| [Sistem Yönetimi (FND)](moduller/22-sistem.md) | 58 |

## Diğer dosyalar

- [Bütün tabloların listesi](https://denizcankelle.github.io/oracle.ebs.tablo.rehberi/tablolar.html): her tablo için ayrı sayfa
- [Hızlı başlangıç: en çok kullanılan tablolar, bağlanma, temel kavramlar, 11i ve 12 farkları, kod listeleri](ebs/tablolar.md)
- [Hazır raporlar](ebs/raporlar/README.md): yaşlandırma, açık faturalar, mizan, muavin, stok, açık siparişler, aylık satış, iş emirleri, vergi, duran varlık, ödemeler, yetkiler, kârlılık, stok devir hızı, satınalma performansı, KDV kontrolü
- Nasıl yapılır? [Oracle EBS açık satınalma siparişleri sorgusu](https://denizcankelle.github.io/erp.tablo.rehberi/nasil/oracle-ebs-acik-satinalma-siparisleri.html), [Oracle EBS müşteri açık faturaları sorgusu](https://denizcankelle.github.io/erp.tablo.rehberi/nasil/oracle-ebs-musteri-acik-faturalari.html), [Oracle EBS eldeki stok hangi tabloda?](https://denizcankelle.github.io/erp.tablo.rehberi/nasil/oracle-ebs-stok-miktari.html)
- [Tablo ilişki şeması](ebs/iliski-semasi.md) ([sitede görün](https://denizcankelle.github.io/erp.tablo.rehberi/sema/oracle-ebs.html))
- [Sık yapılan hatalar](ebs/sik-yapilan-hatalar.md)
- [Kendi sisteminizle doğrulama](dogrulama/README.md)
- [Sürüm ve değişiklikler](DEGISIKLIKLER.md)

Bütün programlarda birden arama ve tablo karşılıkları: [ERP Tablo Rehberi](https://denizcankelle.github.io/erp.tablo.rehberi/)

Claude gibi yapay zekâ araçları tablo ve alan adlarını doğrudan bu rehberden okuyabilir: [yapay zekâ bağlantısı (MCP)](https://github.com/denizcankelle/erp.tablo.rehberi/blob/main/mcp/README.md)

## Okuma notları

- **`*` işareti:** alan, incelenen sorguların en fazla birinde görüldü veya genel bilgiyle yazıldı. İşaretsiz alanlar en az iki sorgu dosyasında kullanılıyor.
- **Tipler tahminidir:** kaynaklarda tip bilgisi yoktu; tipler adlandırma kuralından çıkarıldı (`_ID` sayı, `_DATE` tarih gibi). Uzunluk yazılmadı.
- **Alan listeleri eksiksiz değildir:** sorgularda kullanılan alanlar alındı. `ATTRIBUTE`, `GLOBAL_ATTRIBUTE` ve çoğu `SEGMENT` sütunu listelenmedi.
- **Alınmayanlar:** EBS'de on binlerce tablo vardır; burada en çok kullanılanlar seçildi. Ülkelere özel tablolar ve CRM, eğitim, yan haklar gibi modüller yoktur.
- "Alt defter" `Subledger`, "dağıtım" `Distribution`, "engel" `Hold`, "taraf" `Party`, "eşzamanlı istek" `Concurrent request` karşılığıdır.
- Örnek sorgular Oracle Database içindir ve yalnızca okuma yapar.

## Nasıl hazırlandı?

Hangi tabloda hangi alanın bulunduğu, herkese açık EBS sorgularından bir betikle çıkarıldı: sorgudaki tablo kısaltmaları çözülüp `kısaltma.alan` kullanımları sayıldı. Az belgelenen tablolara yaygın bilinen alanlar `*` ile eklendi. İlişkiler ve birincil anahtarlar alan adlarına ve EBS'nin bilinen yapısına göre yazıldı. Hazır raporlar gerçek bir EBS üzerinde değil, uydurma veriyle DuckDB'de (Oracle SQL'den çevrilerek) çalıştırıldı ve sonuçlar elle hesaplanan değerlerle karşılaştırıldı.

## Kaynaklar

- [petersun2019/222oracle-e-business-suite-sql-scripts](https://github.com/petersun2019/222oracle-e-business-suite-sql-scripts) (Apache 2.0)
- [abosrie13/ebs-mcp](https://github.com/abosrie13/ebs-mcp) (Apache 2.0)
- [Enginatics/ai-skills](https://github.com/Enginatics/ai-skills) (MIT)
- [jnandanavanam-byte/ebs-sql-assistant](https://github.com/jnandanavanam-byte/ebs-sql-assistant) (MIT)
- [pawoj95/oracle-sql-library](https://github.com/pawoj95/oracle-sql-library) (MIT)
- [iwanhe/EBS-PLSQL](https://github.com/iwanhe/EBS-PLSQL) (MIT)
- [hungtin3/SQL4OracleEBS](https://github.com/hungtin3/SQL4OracleEBS) (kamu malı)

Bu depolardan yalnızca tablo ve alan adları öğrenildi; sorgu metni veya açıklama alınmadı. Adların varlığı ayrıca başka herkese açık EBS sorgularıyla karşılaştırıldı. Oracle dokümanından metin kopyalanmadı.

## Katkı

Eksik veya hatalı bir açıklama görürseniz [düzeltme formunu](https://github.com/denizcankelle/oracle.ebs.tablo.rehberi/issues/new?template=aciklama-duzeltme.yml) doldurun ya da Pull Request açın. Gerçek şirket verisi, şifre veya bağlantı bilgisi paylaşmayın; Oracle dokümanından metin kopyalamayın. Modül sayfalarını veya raporları değiştirdikten sonra `python arac/veri_uret.py`, `python arac/en_uret.py`, `python arac/sayfa_uret.py` ve `python arac/denetle.py` komutlarını sırayla çalıştırın; aynı denetim GitHub'da da kendiliğinden yapılır.

## Lisans

[Apache 2.0](LICENSE). Kaynak bildirimleri [NOTICE](NOTICE) dosyasındadır.

Oracle ve E-Business Suite, Oracle Corporation'ın markalarıdır. Bu proje Oracle ile bağlantılı değildir.
