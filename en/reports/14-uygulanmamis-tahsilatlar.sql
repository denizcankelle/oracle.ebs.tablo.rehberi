-- Receipt amounts that are unapplied or on account
WITH p AS (
    SELECT 204 AS org_id FROM dual
)
SELECT cr.receipt_number AS receipt_no, cr.receipt_date AS receipt_date, hp.party_name AS customer, cr.amount AS receipt_amount,
       SUM(CASE WHEN ra.status = 'UNAPP' THEN ra.amount_applied ELSE 0 END) AS unapplied,
       SUM(CASE WHEN ra.status = 'ACC' THEN ra.amount_applied ELSE 0 END) AS on_account,
       SUM(CASE WHEN ra.status = 'UNID' THEN ra.amount_applied ELSE 0 END) AS unidentified, cr.currency_code AS currency
FROM p
JOIN ar_cash_receipts_all cr ON cr.org_id = p.org_id
JOIN ar_receivable_applications_all ra ON ra.cash_receipt_id = cr.cash_receipt_id
LEFT JOIN hz_cust_accounts ca ON ca.cust_account_id = cr.pay_from_customer
LEFT JOIN hz_parties hp ON hp.party_id = ca.party_id
WHERE ra.status IN ('UNAPP', 'ACC', 'UNID')
GROUP BY cr.receipt_number, cr.receipt_date, hp.party_name, cr.amount, cr.currency_code
HAVING SUM(ra.amount_applied) <> 0
ORDER BY receipt_date, receipt_no;
