-- On-hand stock and its value
-- The unit cost comes from the row of the organization's primary costing method. Expense subinventories are shown with a value of 0.
WITH p AS (
    SELECT 'M1' AS organization FROM dual
), s AS (
    SELECT q.organization_id, q.inventory_item_id, q.subinventory_code, SUM(q.primary_transaction_quantity) AS quantity
    FROM mtl_onhand_quantities_detail q
    GROUP BY q.organization_id, q.inventory_item_id, q.subinventory_code
)
SELECT mp.organization_code AS org, s.subinventory_code AS subinventory, i.segment1 AS item, i.description AS item_name,
       s.quantity, i.primary_uom_code AS unit, c.item_cost AS unit_cost,
       CASE WHEN a.asset_inventory = 1 THEN s.quantity * NVL(c.item_cost, 0) ELSE 0 END AS stock_value
FROM p
JOIN mtl_parameters mp ON mp.organization_code = p.organization
JOIN s ON s.organization_id = mp.organization_id
JOIN mtl_system_items_b i ON i.inventory_item_id = s.inventory_item_id AND i.organization_id = s.organization_id
LEFT JOIN mtl_secondary_inventories a ON a.secondary_inventory_name = s.subinventory_code AND a.organization_id = s.organization_id
LEFT JOIN cst_item_costs c ON c.inventory_item_id = s.inventory_item_id AND c.organization_id = mp.cost_organization_id AND c.cost_type_id = mp.primary_cost_method
WHERE s.quantity <> 0
ORDER BY subinventory, item;
