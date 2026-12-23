-- Open, closed and future periods by application
-- 101 general ledger, 200 payables, 201 purchasing, 222 receivables. Inventory periods are in org_acct_periods.
WITH p AS (
    SELECT 1 AS ledger_id, 2026 AS year FROM dual
)
SELECT a.application_name AS application, s.period_name AS period, s.start_date AS date_from, s.end_date AS date_to,
       CASE s.closing_status WHEN 'O' THEN 'open' WHEN 'C' THEN 'closed' WHEN 'F' THEN 'future' WHEN 'N' THEN 'never opened' WHEN 'P' THEN 'permanently closed' ELSE s.closing_status END AS period_status
FROM p
JOIN gl_period_statuses s ON s.ledger_id = p.ledger_id AND s.period_year = p.year
JOIN fnd_application_tl a ON a.application_id = s.application_id AND a.language = USERENV('LANG')
WHERE s.application_id IN (101, 200, 201, 222)
ORDER BY s.application_id, s.effective_period_num;
