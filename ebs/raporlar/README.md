# Hazır Raporlar

[← Ana sayfa](../../README.md)

| Rapor | Ne gösterir |
|---|---|
| [Müşteri yaşlandırma](01-musteri-yaslandirma.sql) | Açık alacağın vadeye göre 30/60/90 gün dağılımı |
| [Tedarikçi açık faturaları](02-tedarikci-acik-faturalar.sql) | Ödenecek faturalar, vade ve gecikme |
| [Mizan](03-mizan.sql) | Seçilen dönemde hesapların açılış, hareket ve kapanış bakiyesi |
| [Hesap hareketleri (muavin)](04-hesap-hareketleri.sql) | Bir hesabın dönem içindeki yevmiye satırları |
| [Eldeki stok ve değeri](05-stok-durumu.sql) | Organizasyon ve alt depo bazında miktar ve değer |
| [Hareketsiz stok](06-hareketsiz-stok.sql) | Uzun süredir çıkışı olmayan stoklar |
| [Açık satış siparişleri](07-acik-satis-siparisleri.sql) | Sevk edilmeyi bekleyen sipariş satırları |
| [Açık satınalma siparişleri](08-acik-satinalma-siparisleri.sql) | Teslim alınmayı bekleyen sipariş satırları |
| [Aylık satış](09-aylik-satis.sql) | Müşteri ve ay bazında faturalanan net tutar |
| [Açık iş emirleri](10-acik-is-emirleri.sql) | Serbest bırakılmış iş emirleri, kalan miktar ve gecikme |
| [Vergi özeti](11-vergi-ozeti.sql) | Alış ve satış faturalarında orana göre matrah ve vergi |
| [Duran varlık listesi](12-duran-varlik.sql) | Maliyet, birikmiş amortisman ve net defter değeri |
| [Tedarikçi ödemeleri](13-tedarikci-odemeleri.sql) | Dönemdeki ödemeler ve kapattığı faturalar |
| [Uygulanmamış tahsilatlar](14-uygulanmamis-tahsilatlar.sql) | Faturaya bağlanmamış müşteri tahsilatları |
| [Yevmiyeden kaynak belgeye](15-yevmiyeden-belgeye.sql) | Muhasebe satırının hangi fatura, ödeme veya tahsilattan geldiği |
| [Kullanıcı sorumlulukları](16-kullanici-yetkileri.sql) | Etkin kullanıcılar ve geçerli sorumlulukları |
| [Hatalı ve uyarılı istekler](17-hatali-istekler.sql) | Son günlerde hata, uyarı veya sonlandırma ile biten programlar |
| [Muhasebe dönemlerinin durumu](18-donem-durumu.sql) | Modüllerde hangi dönemlerin açık olduğu |
| [Ürün kârlılığı](19-urun-karliligi.sql) | Ürün bazında net satış, maliyet, kâr ve kâr yüzdesi |
| [Stok devir hızı](20-stok-devir-hizi.sql) | Dönem çıkışının ortalama stoka oranı ve stokta kalma günü |
| [Satınalma performansı](21-satinalma-performansi.sql) | Satıcı bazında zamanında teslim, gecikme ve karşılama oranı |
| [KDV kontrolü](22-kdv-kontrolu.sql) | Kayıtlı KDV ile orandan hesaplanan KDV arasındaki farklar |

## Çalıştırmadan önce

- Sorgular **Oracle Database** ve sürüm 12 içindir. `APPS` veya aynı eş adları olan salt okunur bir kullanıcıyla çalıştırın.
- `204` yerine kendi faaliyet biriminizi yazın: `SELECT organization_id, name FROM hr_operating_units`.
- `M1` depo organizasyonu kodudur: `SELECT organization_code FROM mtl_parameters`. Defter numarası: `SELECT ledger_id, name FROM gl_ledgers`.
- Dönem adı kurulumunuzdaki yazımla verilmelidir (`DEC-26`, `12-26` gibi).
- Tarih, dönem ve gün sayılarını her sorgunun başındaki `p` bölümünden değiştirin.
- Stok kodu `SEGMENT1` kabul edildi. Kodunuz birden çok segmentliyse `mtl_system_items_b_kfv` görünümündeki `concatenated_segments` sütununu kullanın.
- Büyük tablolarda önce kısa bir tarih aralığıyla deneyin. Sorgular yalnızca okuma yapar.
- Sorgular gerçek bir EBS üzerinde değil, uydurma veriyle sınandı.
