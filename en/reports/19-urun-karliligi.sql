-- Item profitability: net sales, cost, profit and margin
-- From shipped and returned order lines. Cost is the actual cost of the material transaction; the order unit is assumed to be the primary unit.
-- Amounts are converted with the order rate. Invoice-level discounts and credit memos are not included.
WITH P AS (
    SELECT 204 AS ORG_ID, DATE '2026-01-01' AS PERIOD_START, DATE '2026-12-31' AS PERIOD_END FROM dual
), MOVEMENTS AS (
    SELECT t.trx_source_line_id AS LINE_ID, t.inventory_item_id, t.organization_id,
           -SUM(t.primary_quantity) AS QTY, -SUM(t.primary_quantity * t.actual_cost) AS COST
    FROM P
    JOIN mtl_material_transactions t ON t.transaction_date >= P.PERIOD_START AND t.transaction_date < P.PERIOD_END + 1
    WHERE (t.transaction_source_type_id = 2 AND t.transaction_action_id = 1)
       OR (t.transaction_source_type_id = 12 AND t.transaction_action_id = 27)
    GROUP BY t.trx_source_line_id, t.inventory_item_id, t.organization_id
), PROFITABILITY AS (
    SELECT i.segment1 AS ITEM, MAX(i.description) AS ITEM_NAME, SUM(h.QTY) AS QTY,
           SUM(h.QTY * l.unit_selling_price * COALESCE(b.conversion_rate, 1)) AS SALES, SUM(h.COST) AS COST
    FROM P
    JOIN oe_order_headers_all b ON b.org_id = P.ORG_ID
    JOIN oe_order_lines_all l ON l.header_id = b.header_id
    JOIN MOVEMENTS h ON h.LINE_ID = l.line_id
    JOIN mtl_system_items_b i ON i.inventory_item_id = h.inventory_item_id AND i.organization_id = h.organization_id
    GROUP BY i.segment1
)
SELECT k.ITEM AS ITEM_CODE, k.ITEM_NAME AS ITEM_NAME,
       k.QTY AS NET_QUANTITY, k.SALES AS NET_SALES, k.COST AS COST,
       k.SALES - k.COST AS PROFIT,
       ROUND(100.0 * (k.SALES - k.COST) / NULLIF(k.SALES, 0), 1) AS MARGIN_PCT
FROM PROFITABILITY k
ORDER BY PROFIT DESC, ITEM_CODE;
