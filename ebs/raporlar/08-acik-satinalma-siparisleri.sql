-- Onaylı siparişlerde teslim alınmamış miktarlar
-- Miktarlar teslimat planından (po_line_locations_all) okunur.
WITH p AS (
    SELECT 204 AS org_id FROM dual
)
SELECT h.segment1 AS siparis_no, s.vendor_name AS tedarikci, l.line_num AS satir, ll.shipment_num AS plan_no,
       i.segment1 AS stok, l.item_description AS aciklama,
       ll.quantity - NVL(ll.quantity_cancelled, 0) AS siparis_miktari, NVL(ll.quantity_received, 0) AS gelen,
       ll.quantity - NVL(ll.quantity_cancelled, 0) - NVL(ll.quantity_received, 0) AS kalan,
       (ll.quantity - NVL(ll.quantity_cancelled, 0) - NVL(ll.quantity_received, 0)) * ll.price_override AS kalan_tutar, h.currency_code AS para_birimi,
       NVL(ll.promised_date, ll.need_by_date) AS beklenen_tarih
FROM p
JOIN po_headers_all h ON h.org_id = p.org_id
JOIN po_lines_all l ON l.po_header_id = h.po_header_id
JOIN po_line_locations_all ll ON ll.po_line_id = l.po_line_id
LEFT JOIN ap_suppliers s ON s.vendor_id = h.vendor_id
LEFT JOIN mtl_system_items_b i ON i.inventory_item_id = l.item_id AND i.organization_id = ll.ship_to_organization_id
WHERE h.authorization_status = 'APPROVED'
  AND NVL(ll.cancel_flag, 'N') = 'N'
  AND NVL(ll.closed_code, 'OPEN') NOT IN ('CLOSED', 'FINALLY CLOSED', 'CLOSED FOR RECEIVING')
  AND ll.shipment_type IN ('STANDARD', 'BLANKET', 'SCHEDULED')
  AND ll.quantity - NVL(ll.quantity_cancelled, 0) - NVL(ll.quantity_received, 0) > 0
ORDER BY beklenen_tarih, siparis_no, satir;
