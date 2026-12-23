-- Items in stock with no issue for the given number of days
-- Subinventory transfers (2) and cost updates (24) do not count as issues.
WITH p AS (
    SELECT 'M1' AS organization, 180 AS days FROM dual
), s AS (
    SELECT q.organization_id, q.inventory_item_id, SUM(q.primary_transaction_quantity) AS quantity
    FROM mtl_onhand_quantities_detail q
    GROUP BY q.organization_id, q.inventory_item_id
), h AS (
    SELECT t.organization_id, t.inventory_item_id, MAX(t.transaction_date) AS last_issue
    FROM mtl_material_transactions t
    WHERE t.primary_quantity < 0
      AND t.transaction_action_id NOT IN (2, 24)
    GROUP BY t.organization_id, t.inventory_item_id
)
SELECT i.segment1 AS item, i.description AS item_name, s.quantity, i.primary_uom_code AS unit, h.last_issue
FROM p
JOIN mtl_parameters mp ON mp.organization_code = p.organization
JOIN s ON s.organization_id = mp.organization_id
JOIN mtl_system_items_b i ON i.inventory_item_id = s.inventory_item_id AND i.organization_id = s.organization_id
LEFT JOIN h ON h.inventory_item_id = s.inventory_item_id AND h.organization_id = s.organization_id
WHERE s.quantity > 0
  AND (h.last_issue IS NULL OR h.last_issue < TRUNC(SYSDATE) - p.days)
ORDER BY h.last_issue NULLS FIRST, item;
