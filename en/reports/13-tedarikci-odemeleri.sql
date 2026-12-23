-- Payments and the invoices they were applied to (voided payments excluded)
WITH p AS (
    SELECT 204 AS org_id, DATE '2026-01-01' AS date_from, DATE '2026-12-31' AS date_to FROM dual
)
SELECT c.check_date AS payment_date, c.check_number AS payment_no, c.vendor_name AS supplier, c.payment_method_code AS method,
       i.invoice_num AS invoice_no, ip.amount AS amount, c.currency_code AS currency, c.status_lookup_code AS payment_status
FROM p
JOIN ap_checks_all c ON c.org_id = p.org_id AND c.check_date >= p.date_from AND c.check_date < p.date_to + 1
JOIN ap_invoice_payments_all ip ON ip.check_id = c.check_id
JOIN ap_invoices_all i ON i.invoice_id = ip.invoice_id
WHERE c.void_date IS NULL
ORDER BY payment_date, payment_no, invoice_no;
