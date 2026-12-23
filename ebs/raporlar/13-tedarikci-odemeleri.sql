-- Ödemeler ve uygulandıkları faturalar (iptal edilen ödemeler hariç)
WITH p AS (
    SELECT 204 AS org_id, DATE '2026-01-01' AS baslangic, DATE '2026-12-31' AS bitis FROM dual
)
SELECT c.check_date AS odeme_tarihi, c.check_number AS odeme_no, c.vendor_name AS tedarikci, c.payment_method_code AS yontem,
       i.invoice_num AS fatura_no, ip.amount AS tutar, c.currency_code AS para_birimi, c.status_lookup_code AS durum
FROM p
JOIN ap_checks_all c ON c.org_id = p.org_id AND c.check_date >= p.baslangic AND c.check_date < p.bitis + 1
JOIN ap_invoice_payments_all ip ON ip.check_id = c.check_id
JOIN ap_invoices_all i ON i.invoice_id = ip.invoice_id
WHERE c.void_date IS NULL
ORDER BY odeme_tarihi, odeme_no, fatura_no;
