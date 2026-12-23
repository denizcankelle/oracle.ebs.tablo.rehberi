-- Hesap hareketleri: deftere işlenmiş yevmiye satırları
WITH p AS (
    SELECT 1 AS ledger_id, 'DEC-26' AS donem, '%' AS hesap FROM dual
)
SELECT gcc.concatenated_segments AS hesap_kodu, h.default_effective_date AS tarih,
       h.je_source AS kaynak, h.je_category AS kategori, h.name AS fis, l.je_line_num AS satir,
       l.description AS aciklama, NVL(l.accounted_dr, 0) AS borc, NVL(l.accounted_cr, 0) AS alacak
FROM p
JOIN gl_je_headers h ON h.ledger_id = p.ledger_id AND h.period_name = p.donem
JOIN gl_je_lines l ON l.je_header_id = h.je_header_id
JOIN gl_code_combinations_kfv gcc ON gcc.code_combination_id = l.code_combination_id
WHERE h.status = 'P'
  AND h.actual_flag = 'A'
  AND gcc.concatenated_segments LIKE p.hesap
ORDER BY hesap_kodu, tarih, h.je_header_id, l.je_line_num;
