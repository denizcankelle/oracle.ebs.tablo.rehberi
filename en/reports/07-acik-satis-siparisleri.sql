-- Booked order lines not fully shipped yet (returns excluded)
WITH p AS (
    SELECT 204 AS org_id FROM dual
)
SELECT h.order_number AS order_no, h.ordered_date AS order_date, hp.party_name AS customer, l.line_number AS line,
       l.ordered_item AS item, l.ordered_quantity AS ordered, NVL(l.shipped_quantity, 0) AS shipped,
       l.ordered_quantity - NVL(l.shipped_quantity, 0) AS remaining, l.order_quantity_uom AS unit,
       (l.ordered_quantity - NVL(l.shipped_quantity, 0)) * l.unit_selling_price AS remaining_amount, h.transactional_curr_code AS currency,
       l.schedule_ship_date AS scheduled_ship, l.flow_status_code AS line_status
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
ORDER BY l.schedule_ship_date, order_no, line;
