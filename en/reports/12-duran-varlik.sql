-- Current cost and latest depreciation of assets
WITH p AS (
    SELECT 'CORP' AS book FROM dual
), d AS (
    SELECT s.asset_id, s.book_type_code, s.deprn_reserve, s.ytd_deprn,
           ROW_NUMBER() OVER (PARTITION BY s.asset_id, s.book_type_code ORDER BY s.period_counter DESC) AS rn
    FROM fa_deprn_summary s
)
SELECT a.asset_number AS asset_no, t.description AS asset, b.date_placed_in_service AS in_service, b.deprn_method_code AS method,
       b.life_in_months AS life_months, b.cost AS asset_cost, NVL(d.deprn_reserve, 0) AS accumulated_depreciation,
       b.cost - NVL(d.deprn_reserve, 0) AS net_book_value, NVL(d.ytd_deprn, 0) AS ytd_depreciation
FROM p
JOIN fa_books b ON b.book_type_code = p.book AND b.date_ineffective IS NULL
JOIN fa_additions_b a ON a.asset_id = b.asset_id
LEFT JOIN fa_additions_tl t ON t.asset_id = a.asset_id AND t.language = USERENV('LANG')
LEFT JOIN d ON d.asset_id = b.asset_id AND d.book_type_code = b.book_type_code AND d.rn = 1
WHERE b.period_counter_fully_retired IS NULL
ORDER BY asset_no;
