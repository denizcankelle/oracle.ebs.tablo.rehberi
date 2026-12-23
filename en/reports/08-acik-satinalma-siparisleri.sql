-- Quantities not yet received on approved orders
-- Quantities are read from the shipment schedule (po_line_locations_all).
WITH p AS (
    SELECT 204 AS org_id FROM dual
)
SELECT h.segment1 AS order_no, s.vendor_name AS supplier, l.line_num AS line, ll.shipment_num AS shipment,
       i.segment1 AS item, l.item_description AS line_description,
       ll.quantity - NVL(ll.quantity_cancelled, 0) AS ordered, NVL(ll.quantity_received, 0) AS received,
       ll.quantity - NVL(ll.quantity_cancelled, 0) - NVL(ll.quantity_received, 0) AS remaining,
       (ll.quantity - NVL(ll.quantity_cancelled, 0) - NVL(ll.quantity_received, 0)) * ll.price_override AS remaining_amount, h.currency_code AS currency,
       NVL(ll.promised_date, ll.need_by_date) AS expected_date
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
ORDER BY expected_date, order_no, line;
