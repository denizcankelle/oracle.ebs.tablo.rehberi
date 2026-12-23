-- Seçilen gün sayısından beri çıkışı olmayan, elde bulunan stoklar
-- Alt depo transferleri (2) ve maliyet güncellemeleri (24) çıkış sayılmaz.
WITH p AS (
    SELECT 'M1' AS organizasyon, 180 AS gun FROM dual
), s AS (
    SELECT q.organization_id, q.inventory_item_id, SUM(q.primary_transaction_quantity) AS miktar
    FROM mtl_onhand_quantities_detail q
    GROUP BY q.organization_id, q.inventory_item_id
), h AS (
    SELECT t.organization_id, t.inventory_item_id, MAX(t.transaction_date) AS son_cikis
    FROM mtl_material_transactions t
    WHERE t.primary_quantity < 0
      AND t.transaction_action_id NOT IN (2, 24)
    GROUP BY t.organization_id, t.inventory_item_id
)
SELECT i.segment1 AS stok, i.description AS stok_adi, s.miktar, i.primary_uom_code AS birim, h.son_cikis
FROM p
JOIN mtl_parameters mp ON mp.organization_code = p.organizasyon
JOIN s ON s.organization_id = mp.organization_id
JOIN mtl_system_items_b i ON i.inventory_item_id = s.inventory_item_id AND i.organization_id = s.organization_id
LEFT JOIN h ON h.inventory_item_id = s.inventory_item_id AND h.organization_id = s.organization_id
WHERE s.miktar > 0
  AND (h.son_cikis IS NULL OR h.son_cikis < TRUNC(SYSDATE) - p.gun)
ORDER BY h.son_cikis NULLS FIRST, stok;
