-- Jobs with remaining production
WITH p AS (
    SELECT 'M1' AS organization FROM dual
)
SELECT e.wip_entity_name AS job, i.segment1 AS item, i.description AS item_name,
       CASE j.status_type WHEN 1 THEN 'unreleased' WHEN 3 THEN 'released' WHEN 6 THEN 'on hold' ELSE TO_CHAR(j.status_type) END AS job_status,
       j.start_quantity AS started, j.quantity_completed AS completed, j.quantity_scrapped AS scrapped,
       j.start_quantity - j.quantity_completed - j.quantity_scrapped AS remaining,
       j.scheduled_completion_date AS due, GREATEST(TRUNC(SYSDATE) - TRUNC(j.scheduled_completion_date), 0) AS days_late
FROM p
JOIN mtl_parameters mp ON mp.organization_code = p.organization
JOIN wip_discrete_jobs j ON j.organization_id = mp.organization_id
JOIN wip_entities e ON e.wip_entity_id = j.wip_entity_id AND e.organization_id = j.organization_id
LEFT JOIN mtl_system_items_b i ON i.inventory_item_id = j.primary_item_id AND i.organization_id = j.organization_id
WHERE j.status_type IN (1, 3, 6)
  AND j.start_quantity > j.quantity_completed + j.quantity_scrapped
ORDER BY j.scheduled_completion_date, job;
