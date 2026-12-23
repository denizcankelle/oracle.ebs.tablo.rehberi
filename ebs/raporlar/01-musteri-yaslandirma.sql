-- Müşteri açık kalemleri ve yaşlandırma (vadeye göre)
-- Tutarlar defter para birimindedir; uygulanmamış tahsilat ve alacak dekontları eksidir.
WITH p AS (
    SELECT 204 AS org_id, TRUNC(SYSDATE) AS tarih FROM dual
), k AS (
    SELECT ps.customer_id, p.tarih - TRUNC(ps.due_date) AS gun, ps.acctd_amount_due_remaining AS tutar
    FROM p
    JOIN ar_payment_schedules_all ps ON ps.org_id = p.org_id
    WHERE ps.status = 'OP'
)
SELECT ca.account_number AS musteri_no, hp.party_name AS musteri,
       SUM(k.tutar) AS acik_toplam,
       SUM(CASE WHEN k.gun <= 0 THEN k.tutar ELSE 0 END) AS vadesi_gelmeyen,
       SUM(CASE WHEN k.gun BETWEEN 1 AND 30 THEN k.tutar ELSE 0 END) AS gun_1_30,
       SUM(CASE WHEN k.gun BETWEEN 31 AND 60 THEN k.tutar ELSE 0 END) AS gun_31_60,
       SUM(CASE WHEN k.gun BETWEEN 61 AND 90 THEN k.tutar ELSE 0 END) AS gun_61_90,
       SUM(CASE WHEN k.gun > 90 THEN k.tutar ELSE 0 END) AS gun_90_ustu
FROM k
LEFT JOIN hz_cust_accounts ca ON ca.cust_account_id = k.customer_id
LEFT JOIN hz_parties hp ON hp.party_id = ca.party_id
GROUP BY ca.account_number, hp.party_name
HAVING SUM(k.tutar) <> 0
ORDER BY acik_toplam DESC, musteri_no;
