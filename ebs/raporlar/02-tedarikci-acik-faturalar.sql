-- Ödenmemiş tedarikçi faturaları ve taksitleri
-- Tutarlar fatura para birimindedir. İptal edilen faturalar alınmaz.
WITH p AS (
    SELECT 204 AS org_id, TRUNC(SYSDATE) AS tarih FROM dual
)
SELECT s.segment1 AS tedarikci_no, s.vendor_name AS tedarikci, i.invoice_num AS fatura_no,
       i.invoice_date AS fatura_tarihi, ps.payment_num AS taksit, ps.due_date AS vade,
       p.tarih - TRUNC(ps.due_date) AS gecikme_gun,
       ps.amount_remaining AS kalan, i.invoice_currency_code AS para_birimi, ps.hold_flag AS odeme_engeli
FROM p
JOIN ap_invoices_all i ON i.org_id = p.org_id
JOIN ap_payment_schedules_all ps ON ps.invoice_id = i.invoice_id
LEFT JOIN ap_suppliers s ON s.vendor_id = i.vendor_id
WHERE ps.amount_remaining <> 0
  AND i.cancelled_date IS NULL
ORDER BY ps.due_date, tedarikci, fatura_no;
