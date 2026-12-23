-- Monthly sales: lines of completed invoices and memos, without tax and freight
-- Amounts are converted to the ledger currency at the document rate. Credit memos are negative.
WITH p AS (
    SELECT 204 AS org_id, DATE '2026-01-01' AS date_from, DATE '2026-12-31' AS date_to FROM dual
)
SELECT TO_CHAR(t.trx_date, 'YYYY-MM') AS month, hp.party_name AS customer,
       COUNT(DISTINCT t.customer_trx_id) AS documents,
       SUM(l.extended_amount * NVL(t.exchange_rate, 1)) AS net_amount
FROM p
JOIN ra_customer_trx_all t ON t.org_id = p.org_id AND t.trx_date >= p.date_from AND t.trx_date < p.date_to + 1
JOIN ra_customer_trx_lines_all l ON l.customer_trx_id = t.customer_trx_id
LEFT JOIN hz_cust_accounts ca ON ca.cust_account_id = t.bill_to_customer_id
LEFT JOIN hz_parties hp ON hp.party_id = ca.party_id
WHERE t.complete_flag = 'Y'
  AND l.line_type = 'LINE'
GROUP BY TO_CHAR(t.trx_date, 'YYYY-MM'), hp.party_name
ORDER BY month, net_amount DESC;
