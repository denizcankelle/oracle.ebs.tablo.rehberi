-- KDV kontrolü: matrah ve orandan hesaplanan KDV ile kayıtlı KDV'nin farkı
-- Yalnızca farkı TOLERANS değerini aşan satırlar gelir. Sonuç boşsa fark yoktur.
-- E-Business Tax satırlarından (12 ve sonrası). BELGE_NO, belgenin iç numarasıdır (alışta invoice_id, satışta customer_trx_id).
WITH P AS (
    SELECT 204 AS ORG_ID, DATE '2026-01-01' AS BAS, DATE '2026-12-31' AS BIT, 0.05 AS TOLERANS FROM dual
), VERGI AS (
    SELECT z.trx_id AS BELGE, z.trx_date AS TARIH, z.tax_rate_code AS CARI, z.tax_rate AS ORAN, z.taxable_amt AS MATRAH, z.tax_amt AS KDV
    FROM P
    JOIN zx_lines z ON z.internal_organization_id = P.ORG_ID AND z.trx_date >= P.BAS AND z.trx_date < P.BIT + 1
    WHERE z.application_id IN (200, 222) AND COALESCE(z.cancel_flag, 'N') = 'N'
)
SELECT v.BELGE AS BELGE_NO, v.TARIH AS BELGE_TARIHI, v.CARI AS VERGI_KODU,
       v.ORAN AS KDV_ORANI, v.MATRAH AS MATRAH, v.KDV AS KAYITLI_KDV,
       ROUND(v.MATRAH * v.ORAN / 100, 2) AS HESAPLANAN_KDV,
       ROUND(v.KDV - v.MATRAH * v.ORAN / 100, 2) AS FARK
FROM VERGI v
CROSS JOIN P
WHERE ABS(v.KDV - v.MATRAH * v.ORAN / 100) > P.TOLERANS
ORDER BY BELGE_TARIHI, BELGE_NO;
