-- Kalan üretimi olan iş emirleri
WITH p AS (
    SELECT 'M1' AS organizasyon FROM dual
)
SELECT e.wip_entity_name AS is_emri, i.segment1 AS stok, i.description AS stok_adi,
       CASE j.status_type WHEN 1 THEN 'serbest değil' WHEN 3 THEN 'serbest' WHEN 6 THEN 'beklemede' ELSE TO_CHAR(j.status_type) END AS durum,
       j.start_quantity AS baslanan, j.quantity_completed AS tamamlanan, j.quantity_scrapped AS hurda,
       j.start_quantity - j.quantity_completed - j.quantity_scrapped AS kalan,
       j.scheduled_completion_date AS planlanan_bitis, GREATEST(TRUNC(SYSDATE) - TRUNC(j.scheduled_completion_date), 0) AS gecikme_gun
FROM p
JOIN mtl_parameters mp ON mp.organization_code = p.organizasyon
JOIN wip_discrete_jobs j ON j.organization_id = mp.organization_id
JOIN wip_entities e ON e.wip_entity_id = j.wip_entity_id AND e.organization_id = j.organization_id
LEFT JOIN mtl_system_items_b i ON i.inventory_item_id = j.primary_item_id AND i.organization_id = j.organization_id
WHERE j.status_type IN (1, 3, 6)
  AND j.start_quantity > j.quantity_completed + j.quantity_scrapped
ORDER BY j.scheduled_completion_date, is_emri;
