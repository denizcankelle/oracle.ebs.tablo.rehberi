-- Tax summary from E-Business Tax lines (release 12 and later)
-- Application: 200 payables (purchases), 222 receivables (sales). The date is the document date.
WITH p AS (
    SELECT 204 AS org_id, DATE '2026-01-01' AS date_from, DATE '2026-12-31' AS date_to FROM dual
)
SELECT CASE z.application_id WHEN 200 THEN 'purchases' ELSE 'sales' END AS kind, z.tax AS tax_name, z.tax_rate_code AS rate_code, z.tax_rate AS rate,
       SUM(NVL(z.taxable_amt_funcl_curr, z.taxable_amt)) AS taxable, SUM(NVL(z.tax_amt_funcl_curr, z.tax_amt)) AS tax_amount
FROM p
JOIN zx_lines z ON z.internal_organization_id = p.org_id AND z.trx_date >= p.date_from AND z.trx_date < p.date_to + 1
WHERE z.application_id IN (200, 222)
  AND NVL(z.cancel_flag, 'N') = 'N'
GROUP BY z.application_id, z.tax, z.tax_rate_code, z.tax_rate
ORDER BY z.application_id, tax_name, rate;
