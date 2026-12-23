-- Drill down from GL lines to the subledger and the source document
-- Returns rows only for journals that came through Subledger Accounting (release 12 and later).
WITH p AS (
    SELECT 1 AS ledger_id, 'DEC-26' AS period FROM dual
)
SELECT h.je_source AS source, h.name AS journal, l.je_line_num AS line, gcc.concatenated_segments AS account,
       te.entity_code AS document_kind, te.transaction_number AS document_no, xl.accounting_class_code AS accounting_class,
       NVL(xl.accounted_dr, 0) AS debit, NVL(xl.accounted_cr, 0) AS credit
FROM p
JOIN gl_je_headers h ON h.ledger_id = p.ledger_id AND h.period_name = p.period AND h.status = 'P'
JOIN gl_je_lines l ON l.je_header_id = h.je_header_id
JOIN gl_import_references r ON r.je_header_id = l.je_header_id AND r.je_line_num = l.je_line_num
JOIN xla_ae_lines xl ON xl.gl_sl_link_id = r.gl_sl_link_id AND xl.gl_sl_link_table = r.gl_sl_link_table
JOIN xla_ae_headers xh ON xh.ae_header_id = xl.ae_header_id AND xh.application_id = xl.application_id
JOIN xla_transaction_entities te ON te.entity_id = xh.entity_id AND te.application_id = xh.application_id
JOIN gl_code_combinations_kfv gcc ON gcc.code_combination_id = l.code_combination_id
ORDER BY source, h.je_header_id, l.je_line_num, xl.ae_header_id, xl.ae_line_num;
