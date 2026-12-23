-- Hata, uyarı veya sonlandırma ile biten eşzamanlı istekler
WITH p AS (
    SELECT 7 AS gun FROM dual
)
SELECT r.request_id AS istek, t.user_concurrent_program_name AS program, u.user_name AS kullanici,
       CASE r.status_code WHEN 'E' THEN 'hata' WHEN 'G' THEN 'uyarı' ELSE 'sonlandırıldı' END AS sonuc,
       r.actual_start_date AS baslama, ROUND((r.actual_completion_date - r.actual_start_date) * 24 * 60, 1) AS sure_dk, r.completion_text AS mesaj
FROM p
JOIN fnd_concurrent_requests r ON r.actual_completion_date >= TRUNC(SYSDATE) - p.gun
JOIN fnd_concurrent_programs_tl t ON t.concurrent_program_id = r.concurrent_program_id AND t.application_id = r.program_application_id AND t.language = USERENV('LANG')
LEFT JOIN fnd_user u ON u.user_id = r.requested_by
WHERE r.phase_code = 'C'
  AND r.status_code IN ('E', 'G', 'X')
ORDER BY r.actual_completion_date DESC, r.request_id DESC;
