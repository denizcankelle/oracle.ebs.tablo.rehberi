-- Unpaid supplier invoices and their installments
-- Amounts are in the invoice currency. Cancelled invoices are left out.
WITH p AS (
    SELECT 204 AS org_id, TRUNC(SYSDATE) AS as_of FROM dual
)
SELECT s.segment1 AS supplier_no, s.vendor_name AS supplier, i.invoice_num AS invoice_no,
       i.invoice_date AS invoice_date, ps.payment_num AS installment, ps.due_date AS due_date,
       p.as_of - TRUNC(ps.due_date) AS days_overdue,
       ps.amount_remaining AS remaining, i.invoice_currency_code AS currency, ps.hold_flag AS payment_hold
FROM p
JOIN ap_invoices_all i ON i.org_id = p.org_id
JOIN ap_payment_schedules_all ps ON ps.invoice_id = i.invoice_id
LEFT JOIN ap_suppliers s ON s.vendor_id = i.vendor_id
WHERE ps.amount_remaining <> 0
  AND i.cancelled_date IS NULL
ORDER BY ps.due_date, supplier, invoice_no;
