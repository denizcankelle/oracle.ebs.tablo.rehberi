-- Modül şemalarındaki tablo ve görünümlerin sütunlarını listeler (yalnızca okuma).
-- Yalnızca tablo adı, sütun adı ve tip okur; belge, müşteri veya çalışan kaydı OKUMAZ.
-- Sonucu başlıklarıyla CSV olarak kaydedin. 12.2'de "#" ile biten görünümler alınmaz.
SELECT c.table_name AS "tablo", c.column_name AS "alan", MIN(c.data_type) AS "tip",
       MAX(c.data_length) AS "uzunluk", MIN(c.column_id) AS "sira"
FROM all_tab_columns c
WHERE REGEXP_LIKE(c.table_name, '^(AD|AP|AR|BOM|CE|CSI|CST|EAM|ENG|FA|FINANCIALS|FM|FND|GL|GMD|GME|GMF|HR|HZ|IBY|JTF|MRP|MSC|MTL|OE|ORG|PA|PAY|PER|PO|QA|QP|RA|RCV|WF|WIP|WMS|WSH|XDO|XLA|XLE|ZX)_')
  AND c.table_name NOT LIKE '%#'
  AND c.owner NOT IN ('SYS', 'SYSTEM')
GROUP BY c.table_name, c.column_name
ORDER BY c.table_name, MIN(c.column_id);
