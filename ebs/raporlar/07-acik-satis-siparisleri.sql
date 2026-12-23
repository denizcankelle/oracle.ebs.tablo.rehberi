-- Kesinleşmiş, henüz tamamı sevk edilmemiş sipariş satırları (iadeler hariç)
WITH p AS (
    SELECT 204 AS org_id FROM dual
)
SELECT h.order_number AS siparis_no, h.ordered_date AS siparis_tarihi, hp.party_name AS musteri, l.line_number AS satir,
       l.ordered_item AS stok, l.ordered_quantity AS siparis_miktari, NVL(l.shipped_quantity, 0) AS sevk_edilen,
       l.ordered_quantity - NVL(l.shipped_quantity, 0) AS kalan, l.order_quantity_uom AS birim,
       (l.ordered_quantity - NVL(l.shipped_quantity, 0)) * l.unit_selling_price AS kalan_tutar, h.transactional_curr_code AS para_birimi,
       l.schedule_ship_date AS planlanan_sevk, l.flow_status_code AS durum
FROM p
JOIN oe_order_headers_all h ON h.org_id = p.org_id
JOIN oe_order_lines_all l ON l.header_id = h.header_id
LEFT JOIN hz_cust_accounts ca ON ca.cust_account_id = h.sold_to_org_id
LEFT JOIN hz_parties hp ON hp.party_id = ca.party_id
WHERE l.open_flag = 'Y'
  AND NVL(l.cancelled_flag, 'N') = 'N'
  AND l.line_category_code = 'ORDER'
  AND l.flow_status_code NOT IN ('ENTERED', 'CLOSED', 'CANCELLED')
  AND l.ordered_quantity > NVL(l.shipped_quantity, 0)
ORDER BY l.schedule_ship_date, siparis_no, satir;
