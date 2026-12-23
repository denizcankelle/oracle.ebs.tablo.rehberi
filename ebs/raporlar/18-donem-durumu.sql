-- Uygulama bazında açık, kapalı ve ileri dönemler
-- 101 genel muhasebe, 200 borçlar, 201 satınalma, 222 alacaklar. Stok dönemleri org_acct_periods tablosundadır.
WITH p AS (
    SELECT 1 AS ledger_id, 2026 AS yil FROM dual
)
SELECT a.application_name AS uygulama, s.period_name AS donem, s.start_date AS baslangic, s.end_date AS bitis,
       CASE s.closing_status WHEN 'O' THEN 'açık' WHEN 'C' THEN 'kapalı' WHEN 'F' THEN 'ileri dönem' WHEN 'N' THEN 'hiç açılmadı' WHEN 'P' THEN 'kalıcı kapalı' ELSE s.closing_status END AS durum
FROM p
JOIN gl_period_statuses s ON s.ledger_id = p.ledger_id AND s.period_year = p.yil
JOIN fnd_application_tl a ON a.application_id = s.application_id AND a.language = USERENV('LANG')
WHERE s.application_id IN (101, 200, 201, 222)
ORDER BY s.application_id, s.effective_period_num;
