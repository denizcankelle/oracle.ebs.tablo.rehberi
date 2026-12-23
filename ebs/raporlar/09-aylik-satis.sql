-- Aylık satış: tamamlanmış fatura ve dekont satırları, vergi ve navlun hariç
-- Tutarlar defter para birimine belge kuruyla çevrilir. Alacak dekontları eksidir.
WITH p AS (
    SELECT 204 AS org_id, DATE '2026-01-01' AS baslangic, DATE '2026-12-31' AS bitis FROM dual
)
SELECT TO_CHAR(t.trx_date, 'YYYY-MM') AS ay, hp.party_name AS musteri,
       COUNT(DISTINCT t.customer_trx_id) AS belge_sayisi,
       SUM(l.extended_amount * NVL(t.exchange_rate, 1)) AS net_tutar
FROM p
JOIN ra_customer_trx_all t ON t.org_id = p.org_id AND t.trx_date >= p.baslangic AND t.trx_date < p.bitis + 1
JOIN ra_customer_trx_lines_all l ON l.customer_trx_id = t.customer_trx_id
LEFT JOIN hz_cust_accounts ca ON ca.cust_account_id = t.bill_to_customer_id
LEFT JOIN hz_parties hp ON hp.party_id = ca.party_id
WHERE t.complete_flag = 'Y'
  AND l.line_type = 'LINE'
GROUP BY TO_CHAR(t.trx_date, 'YYYY-MM'), hp.party_name
ORDER BY ay, net_tutar DESC;
