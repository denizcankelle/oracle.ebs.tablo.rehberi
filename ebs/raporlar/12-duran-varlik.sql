-- Varlıkların güncel maliyeti ve son amortisman bilgisi
WITH p AS (
    SELECT 'CORP' AS defter FROM dual
), d AS (
    SELECT s.asset_id, s.book_type_code, s.deprn_reserve, s.ytd_deprn,
           ROW_NUMBER() OVER (PARTITION BY s.asset_id, s.book_type_code ORDER BY s.period_counter DESC) AS sira
    FROM fa_deprn_summary s
)
SELECT a.asset_number AS varlik_no, t.description AS varlik, b.date_placed_in_service AS hizmete_alma, b.deprn_method_code AS yontem,
       b.life_in_months AS omur_ay, b.cost AS maliyet, NVL(d.deprn_reserve, 0) AS birikmis_amortisman,
       b.cost - NVL(d.deprn_reserve, 0) AS net_deger, NVL(d.ytd_deprn, 0) AS yil_amortismani
FROM p
JOIN fa_books b ON b.book_type_code = p.defter AND b.date_ineffective IS NULL
JOIN fa_additions_b a ON a.asset_id = b.asset_id
LEFT JOIN fa_additions_tl t ON t.asset_id = a.asset_id AND t.language = USERENV('LANG')
LEFT JOIN d ON d.asset_id = b.asset_id AND d.book_type_code = b.book_type_code AND d.sira = 1
WHERE b.period_counter_fully_retired IS NULL
ORDER BY varlik_no;
