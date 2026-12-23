-- Inventory turnover: issues divided by average stock, and days on hand
-- Average stock = (opening + closing) / 2, in quantity. DAYS is the number of days in the period.
-- Issues: sales shipments (source 2) and issues to jobs (source 5) minus their returns (12, 5). Cost updates (24) are left out.
WITH P AS (
    SELECT 'M1' AS ORGANIZATION, DATE '2026-01-01' AS PERIOD_START, DATE '2026-12-31' AS PERIOD_END, 365 AS DAYS FROM dual
), STOCK_SUMMARY AS (
    SELECT i.segment1 AS ITEM, MAX(i.description) AS ITEM_NAME,
           SUM(CASE WHEN t.transaction_date < P.PERIOD_START THEN t.primary_quantity ELSE 0 END) AS OPENING_QTY,
           SUM(t.primary_quantity) AS CLOSING_QTY,
           SUM(CASE WHEN t.transaction_date >= P.PERIOD_START
                     AND ((t.transaction_source_type_id = 2 AND t.transaction_action_id = 1)
                       OR (t.transaction_source_type_id = 12 AND t.transaction_action_id = 27)
                       OR (t.transaction_source_type_id = 5 AND t.transaction_action_id IN (1, 27)))
                    THEN -t.primary_quantity ELSE 0 END) AS ISSUED_QTY
    FROM P
    JOIN mtl_parameters m ON m.organization_code = P.ORGANIZATION
    JOIN mtl_material_transactions t ON t.organization_id = m.organization_id AND t.transaction_date < P.PERIOD_END + 1
    JOIN mtl_system_items_b i ON i.inventory_item_id = t.inventory_item_id AND i.organization_id = t.organization_id
    WHERE t.transaction_action_id <> 24
    GROUP BY i.segment1
)
SELECT k.ITEM AS ITEM_CODE, k.ITEM_NAME AS ITEM_NAME,
       k.OPENING_QTY AS OPENING, k.CLOSING_QTY AS CLOSING, k.ISSUED_QTY AS ISSUED,
       ROUND(k.ISSUED_QTY / NULLIF((k.OPENING_QTY + k.CLOSING_QTY) / 2.0, 0), 2) AS TURNOVER,
       ROUND(P.DAYS * (k.OPENING_QTY + k.CLOSING_QTY) / 2.0 / NULLIF(k.ISSUED_QTY, 0), 0) AS DAYS_ON_HAND
FROM STOCK_SUMMARY k
CROSS JOIN P
WHERE k.ISSUED_QTY <> 0 OR k.OPENING_QTY <> 0 OR k.CLOSING_QTY <> 0
ORDER BY TURNOVER DESC NULLS LAST, ITEM_CODE;
