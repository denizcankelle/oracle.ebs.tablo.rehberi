-- Vergi özeti: E-Business Tax satırlarından (12 ve sonrası)
-- Uygulama: 200 borçlar (alış), 222 alacaklar (satış). Tarih belge tarihidir.
WITH p AS (
    SELECT 204 AS org_id, DATE '2026-01-01' AS baslangic, DATE '2026-12-31' AS bitis FROM dual
)
SELECT CASE z.application_id WHEN 200 THEN 'alış' ELSE 'satış' END AS tur, z.tax AS vergi, z.tax_rate_code AS oran_kodu, z.tax_rate AS oran,
       SUM(NVL(z.taxable_amt_funcl_curr, z.taxable_amt)) AS matrah, SUM(NVL(z.tax_amt_funcl_curr, z.tax_amt)) AS vergi_tutari
FROM p
JOIN zx_lines z ON z.internal_organization_id = p.org_id AND z.trx_date >= p.baslangic AND z.trx_date < p.bitis + 1
WHERE z.application_id IN (200, 222)
  AND NVL(z.cancel_flag, 'N') = 'N'
GROUP BY z.application_id, z.tax, z.tax_rate_code, z.tax_rate
ORDER BY z.application_id, vergi, oran;
