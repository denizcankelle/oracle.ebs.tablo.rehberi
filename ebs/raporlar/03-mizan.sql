-- Hesap mizanı (gerçekleşen, defter para birimi)
-- Özet hesaplar alınmaz; alınırsa tutarlar iki kez toplanır.
WITH p AS (
    SELECT 1 AS ledger_id, 'DEC-26' AS donem FROM dual
)
SELECT gcc.concatenated_segments AS hesap,
       b.begin_balance_dr - b.begin_balance_cr AS acilis,
       b.period_net_dr AS borc, b.period_net_cr AS alacak,
       b.begin_balance_dr - b.begin_balance_cr + b.period_net_dr - b.period_net_cr AS kapanis
FROM p
JOIN gl_ledgers l ON l.ledger_id = p.ledger_id
JOIN gl_balances b ON b.ledger_id = l.ledger_id AND b.period_name = p.donem AND b.currency_code = l.currency_code
JOIN gl_code_combinations_kfv gcc ON gcc.code_combination_id = b.code_combination_id
WHERE b.actual_flag = 'A'
  AND b.template_id IS NULL
  AND b.translated_flag IS NULL
  AND (b.begin_balance_dr <> 0 OR b.begin_balance_cr <> 0 OR b.period_net_dr <> 0 OR b.period_net_cr <> 0)
ORDER BY hesap;
