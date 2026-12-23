-- Eldeki stok ve değeri
-- Birim maliyet, organizasyonun birincil maliyet yöntemine ait satırdan alınır. Değeri izlenmeyen (gider) alt depoların değeri 0 gösterilir.
WITH p AS (
    SELECT 'M1' AS organizasyon FROM dual
), s AS (
    SELECT q.organization_id, q.inventory_item_id, q.subinventory_code, SUM(q.primary_transaction_quantity) AS miktar
    FROM mtl_onhand_quantities_detail q
    GROUP BY q.organization_id, q.inventory_item_id, q.subinventory_code
)
SELECT mp.organization_code AS org, s.subinventory_code AS alt_depo, i.segment1 AS stok, i.description AS stok_adi,
       s.miktar, i.primary_uom_code AS birim, c.item_cost AS birim_maliyet,
       CASE WHEN a.asset_inventory = 1 THEN s.miktar * NVL(c.item_cost, 0) ELSE 0 END AS deger
FROM p
JOIN mtl_parameters mp ON mp.organization_code = p.organizasyon
JOIN s ON s.organization_id = mp.organization_id
JOIN mtl_system_items_b i ON i.inventory_item_id = s.inventory_item_id AND i.organization_id = s.organization_id
LEFT JOIN mtl_secondary_inventories a ON a.secondary_inventory_name = s.subinventory_code AND a.organization_id = s.organization_id
LEFT JOIN cst_item_costs c ON c.inventory_item_id = s.inventory_item_id AND c.organization_id = mp.cost_organization_id AND c.cost_type_id = mp.primary_cost_method
WHERE s.miktar <> 0
ORDER BY alt_depo, stok;
