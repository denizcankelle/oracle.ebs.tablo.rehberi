-- Faturalara uygulanmamış veya avans duran tahsilat tutarları
WITH p AS (
    SELECT 204 AS org_id FROM dual
)
SELECT cr.receipt_number AS tahsilat_no, cr.receipt_date AS tarih, hp.party_name AS musteri, cr.amount AS tahsilat_tutari,
       SUM(CASE WHEN ra.status = 'UNAPP' THEN ra.amount_applied ELSE 0 END) AS uygulanmamis,
       SUM(CASE WHEN ra.status = 'ACC' THEN ra.amount_applied ELSE 0 END) AS avans,
       SUM(CASE WHEN ra.status = 'UNID' THEN ra.amount_applied ELSE 0 END) AS sahibi_belirsiz, cr.currency_code AS para_birimi
FROM p
JOIN ar_cash_receipts_all cr ON cr.org_id = p.org_id
JOIN ar_receivable_applications_all ra ON ra.cash_receipt_id = cr.cash_receipt_id
LEFT JOIN hz_cust_accounts ca ON ca.cust_account_id = cr.pay_from_customer
LEFT JOIN hz_parties hp ON hp.party_id = ca.party_id
WHERE ra.status IN ('UNAPP', 'ACC', 'UNID')
GROUP BY cr.receipt_number, cr.receipt_date, hp.party_name, cr.amount, cr.currency_code
HAVING SUM(ra.amount_applied) <> 0
ORDER BY tarih, tahsilat_no;
