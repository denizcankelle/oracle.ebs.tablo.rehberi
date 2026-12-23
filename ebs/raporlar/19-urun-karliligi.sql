-- Ürün kârlılığı: net satış, maliyet, kâr ve kâr yüzdesi
-- Sevk edilen ve iade alınan sipariş satırlarından. Maliyet, stok hareketinin gerçek maliyetidir; satışın birimi ana birimle aynı varsayılır.
-- Tutar sipariş kuruyla defter para birimine çevrilir. Fatura indirimleri ve dekontları dahil değildir.
WITH P AS (
    SELECT 204 AS ORG_ID, DATE '2026-01-01' AS BAS, DATE '2026-12-31' AS BIT FROM dual
), HAREKET AS (
    SELECT t.trx_source_line_id AS LINE_ID, t.inventory_item_id, t.organization_id,
           -SUM(t.primary_quantity) AS MIKTAR, -SUM(t.primary_quantity * t.actual_cost) AS MALIYET
    FROM P
    JOIN mtl_material_transactions t ON t.transaction_date >= P.BAS AND t.transaction_date < P.BIT + 1
    WHERE (t.transaction_source_type_id = 2 AND t.transaction_action_id = 1)
       OR (t.transaction_source_type_id = 12 AND t.transaction_action_id = 27)
    GROUP BY t.trx_source_line_id, t.inventory_item_id, t.organization_id
), KARLILIK AS (
    SELECT i.segment1 AS STOK, MAX(i.description) AS AD, SUM(h.MIKTAR) AS MIKTAR,
           SUM(h.MIKTAR * l.unit_selling_price * COALESCE(b.conversion_rate, 1)) AS SATIS, SUM(h.MALIYET) AS MALIYET
    FROM P
    JOIN oe_order_headers_all b ON b.org_id = P.ORG_ID
    JOIN oe_order_lines_all l ON l.header_id = b.header_id
    JOIN HAREKET h ON h.LINE_ID = l.line_id
    JOIN mtl_system_items_b i ON i.inventory_item_id = h.inventory_item_id AND i.organization_id = h.organization_id
    GROUP BY i.segment1
)
SELECT k.STOK AS STOK_KODU, k.AD AS STOK_ADI,
       k.MIKTAR AS NET_MIKTAR, k.SATIS AS NET_SATIS, k.MALIYET AS MALIYET,
       k.SATIS - k.MALIYET AS KAR,
       ROUND(100.0 * (k.SATIS - k.MALIYET) / NULLIF(k.SATIS, 0), 1) AS KAR_YUZDESI
FROM KARLILIK k
ORDER BY KAR DESC, STOK_KODU;
