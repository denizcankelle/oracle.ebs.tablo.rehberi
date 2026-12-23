-- Satınalma performansı: satıcı bazında zamanında teslim ve karşılama oranı
-- Teslim tarihi seçilen aralıkta olan sipariş satırları alınır. Miktarın tamamı tarihinde veya önce geldiyse satır zamanında sayılır.
-- Söz verilen tarih yoksa ihtiyaç tarihi alınır. İptal edilen miktar düşülür. Teslim, RECEIVE hareketleridir; satıcıya iadeler düşülmez.
WITH P AS (
    SELECT 204 AS ORG_ID, DATE '2026-01-01' AS BAS, TRUNC(SYSDATE) AS BIT FROM dual
), SIPARIS AS (
    SELECT h.vendor_id AS SATICI, l.line_location_id AS ID, TRUNC(COALESCE(l.promised_date, l.need_by_date)) AS VADE,
           l.quantity - COALESCE(l.quantity_cancelled, 0) AS MIKTAR
    FROM P
    JOIN po_line_locations_all l ON l.org_id = P.ORG_ID AND TRUNC(COALESCE(l.promised_date, l.need_by_date)) BETWEEN P.BAS AND P.BIT
    JOIN po_headers_all h ON h.po_header_id = l.po_header_id AND h.authorization_status = 'APPROVED'
    WHERE l.shipment_type IN ('STANDARD', 'BLANKET') AND l.quantity > COALESCE(l.quantity_cancelled, 0)
), GIRIS AS (
    SELECT r.po_line_location_id AS ID, TRUNC(r.transaction_date) AS TARIH, r.quantity AS MIKTAR
    FROM rcv_transactions r
    WHERE r.transaction_type = 'RECEIVE' AND r.source_document_code = 'PO'
), OZET AS (
    SELECT s.SATICI, s.ID, s.VADE, s.MIKTAR,
           COALESCE(SUM(t.MIKTAR), 0) AS TESLIM,
           COALESCE(SUM(CASE WHEN t.TARIH <= s.VADE THEN t.MIKTAR END), 0) AS ZAMANINDA,
           MAX(t.TARIH) AS SON
    FROM SIPARIS s
    LEFT JOIN GIRIS t ON t.ID = s.ID
    GROUP BY s.SATICI, s.ID, s.VADE, s.MIKTAR
)
SELECT c.segment1 AS SATICI_KODU, c.vendor_name AS SATICI_ADI,
       COUNT(*) AS SIPARIS_SATIRI,
       ROUND(100.0 * SUM(CASE WHEN o.ZAMANINDA >= o.MIKTAR THEN 1 ELSE 0 END) / COUNT(*), 1) AS ZAMANINDA_YUZDE,
       SUM(CASE WHEN o.ZAMANINDA < o.MIKTAR THEN 1 ELSE 0 END) AS GECIKEN_SATIR,
       ROUND(AVG(CASE WHEN o.ZAMANINDA < o.MIKTAR AND o.SON > o.VADE THEN 1.0 * (o.SON - o.VADE) END), 1) AS ORT_GECIKME_GUN,
       SUM(o.MIKTAR) AS SIPARIS_MIKTARI, SUM(o.TESLIM) AS TESLIM_MIKTARI,
       ROUND(100.0 * SUM(o.TESLIM) / NULLIF(SUM(o.MIKTAR), 0), 1) AS KARSILAMA_YUZDE
FROM OZET o
JOIN ap_suppliers c ON c.vendor_id = o.SATICI
GROUP BY c.segment1, c.vendor_name
ORDER BY ZAMANINDA_YUZDE, SATICI_KODU;
