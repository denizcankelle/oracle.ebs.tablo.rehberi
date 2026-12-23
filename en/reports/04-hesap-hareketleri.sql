-- Account transactions: posted journal lines
WITH p AS (
    SELECT 1 AS ledger_id, 'DEC-26' AS period, '%' AS account FROM dual
)
SELECT gcc.concatenated_segments AS account_code, h.default_effective_date AS entry_date,
       h.je_source AS source, h.je_category AS category, h.name AS journal, l.je_line_num AS line,
       l.description AS line_description, NVL(l.accounted_dr, 0) AS debit, NVL(l.accounted_cr, 0) AS credit
FROM p
JOIN gl_je_headers h ON h.ledger_id = p.ledger_id AND h.period_name = p.period
JOIN gl_je_lines l ON l.je_header_id = h.je_header_id
JOIN gl_code_combinations_kfv gcc ON gcc.code_combination_id = l.code_combination_id
WHERE h.status = 'P'
  AND h.actual_flag = 'A'
  AND gcc.concatenated_segments LIKE p.account
ORDER BY account_code, entry_date, h.je_header_id, l.je_line_num;
