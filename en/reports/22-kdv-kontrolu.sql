-- VAT check: recorded VAT against the VAT calculated from base and rate
-- Lists only rows whose difference is above TOLERANCE. An empty result means no differences.
-- From E-Business Tax lines (release 12 and later). DOCUMENT_NO is the internal ID of the document (invoice_id for payables, customer_trx_id for receivables).
WITH P AS (
    SELECT 204 AS ORG_ID, DATE '2026-01-01' AS PERIOD_START, DATE '2026-12-31' AS PERIOD_END, 0.05 AS TOLERANCE FROM dual
), TAX_LINES AS (
    SELECT z.trx_id AS DOC_NO, z.trx_date AS DOC_DATE, z.tax_rate_code AS PARTNER, z.tax_rate AS RATE, z.taxable_amt AS TAX_BASE_AMT, z.tax_amt AS VAT_AMT
    FROM P
    JOIN zx_lines z ON z.internal_organization_id = P.ORG_ID AND z.trx_date >= P.PERIOD_START AND z.trx_date < P.PERIOD_END + 1
    WHERE z.application_id IN (200, 222) AND COALESCE(z.cancel_flag, 'N') = 'N'
)
SELECT v.DOC_NO AS DOCUMENT_NO, v.DOC_DATE AS DOCUMENT_DATE, v.PARTNER AS TAX_CODE,
       v.RATE AS VAT_RATE, v.TAX_BASE_AMT AS TAX_BASE, v.VAT_AMT AS RECORDED_VAT,
       ROUND(v.TAX_BASE_AMT * v.RATE / 100, 2) AS CALCULATED_VAT,
       ROUND(v.VAT_AMT - v.TAX_BASE_AMT * v.RATE / 100, 2) AS DIFFERENCE
FROM TAX_LINES v
CROSS JOIN P
WHERE ABS(v.VAT_AMT - v.TAX_BASE_AMT * v.RATE / 100) > P.TOLERANCE
ORDER BY DOCUMENT_DATE, DOCUMENT_NO;
