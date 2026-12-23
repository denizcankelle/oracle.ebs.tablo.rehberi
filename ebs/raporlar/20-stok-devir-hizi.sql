-- Stok devir hızı: dönem çıkışının ortalama stoka oranı ve stokta kalma günü
-- Ortalama stok = (dönem başı + dönem sonu) / 2. Miktar bazındadır. GUN, seçilen dönemin gün sayısıdır.
-- Çıkış: satış sevkiyatı (kaynak 2) ve iş emrine çıkış (kaynak 5) eksi iadeleri (12, 5). Maliyet güncellemeleri (24) alınmaz.
WITH P AS (
    SELECT 'M1' AS ORGANIZASYON, DATE '2026-01-01' AS BAS, DATE '2026-12-31' AS BIT, 365 AS GUN FROM dual
), STOK_OZET AS (
    SELECT i.segment1 AS STOK, MAX(i.description) AS AD,
           SUM(CASE WHEN t.transaction_date < P.BAS THEN t.primary_quantity ELSE 0 END) AS DONEM_BASI,
           SUM(t.primary_quantity) AS DONEM_SONU,
           SUM(CASE WHEN t.transaction_date >= P.BAS
                     AND ((t.transaction_source_type_id = 2 AND t.transaction_action_id = 1)
                       OR (t.transaction_source_type_id = 12 AND t.transaction_action_id = 27)
                       OR (t.transaction_source_type_id = 5 AND t.transaction_action_id IN (1, 27)))
                    THEN -t.primary_quantity ELSE 0 END) AS CIKIS
    FROM P
    JOIN mtl_parameters m ON m.organization_code = P.ORGANIZASYON
    JOIN mtl_material_transactions t ON t.organization_id = m.organization_id AND t.transaction_date < P.BIT + 1
    JOIN mtl_system_items_b i ON i.inventory_item_id = t.inventory_item_id AND i.organization_id = t.organization_id
    WHERE t.transaction_action_id <> 24
    GROUP BY i.segment1
)
SELECT k.STOK AS STOK_KODU, k.AD AS STOK_ADI,
       k.DONEM_BASI AS DONEM_BASI, k.DONEM_SONU AS DONEM_SONU, k.CIKIS AS CIKIS,
       ROUND(k.CIKIS / NULLIF((k.DONEM_BASI + k.DONEM_SONU) / 2.0, 0), 2) AS DEVIR_HIZI,
       ROUND(P.GUN * (k.DONEM_BASI + k.DONEM_SONU) / 2.0 / NULLIF(k.CIKIS, 0), 0) AS STOKTA_KALMA_GUNU
FROM STOK_OZET k
CROSS JOIN P
WHERE k.CIKIS <> 0 OR k.DONEM_BASI <> 0 OR k.DONEM_SONU <> 0
ORDER BY DEVIR_HIZI DESC NULLS LAST, STOK_KODU;
