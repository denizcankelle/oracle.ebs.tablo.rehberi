-- Open customer items and aging (by due date)
-- Amounts are in the ledger currency; unapplied receipts and credit memos are negative.
WITH p AS (
    SELECT 204 AS org_id, TRUNC(SYSDATE) AS as_of FROM dual
), k AS (
    SELECT ps.customer_id, p.as_of - TRUNC(ps.due_date) AS days, ps.acctd_amount_due_remaining AS amount
    FROM p
    JOIN ar_payment_schedules_all ps ON ps.org_id = p.org_id
    WHERE ps.status = 'OP'
)
SELECT ca.account_number AS customer_no, hp.party_name AS customer,
       SUM(k.amount) AS total_open,
       SUM(CASE WHEN k.days <= 0 THEN k.amount ELSE 0 END) AS not_due,
       SUM(CASE WHEN k.days BETWEEN 1 AND 30 THEN k.amount ELSE 0 END) AS days_1_30,
       SUM(CASE WHEN k.days BETWEEN 31 AND 60 THEN k.amount ELSE 0 END) AS days_31_60,
       SUM(CASE WHEN k.days BETWEEN 61 AND 90 THEN k.amount ELSE 0 END) AS days_61_90,
       SUM(CASE WHEN k.days > 90 THEN k.amount ELSE 0 END) AS over_90_days
FROM k
LEFT JOIN hz_cust_accounts ca ON ca.cust_account_id = k.customer_id
LEFT JOIN hz_parties hp ON hp.party_id = ca.party_id
GROUP BY ca.account_number, hp.party_name
HAVING SUM(k.amount) <> 0
ORDER BY total_open DESC, customer_no;
