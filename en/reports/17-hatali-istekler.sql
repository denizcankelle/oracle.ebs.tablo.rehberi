-- Concurrent requests that ended with an error, a warning or were terminated
WITH p AS (
    SELECT 7 AS days FROM dual
)
SELECT r.request_id AS request, t.user_concurrent_program_name AS program, u.user_name AS user_name,
       CASE r.status_code WHEN 'E' THEN 'error' WHEN 'G' THEN 'warning' ELSE 'terminated' END AS outcome,
       r.actual_start_date AS started, ROUND((r.actual_completion_date - r.actual_start_date) * 24 * 60, 1) AS minutes, r.completion_text AS message
FROM p
JOIN fnd_concurrent_requests r ON r.actual_completion_date >= TRUNC(SYSDATE) - p.days
JOIN fnd_concurrent_programs_tl t ON t.concurrent_program_id = r.concurrent_program_id AND t.application_id = r.program_application_id AND t.language = USERENV('LANG')
LEFT JOIN fnd_user u ON u.user_id = r.requested_by
WHERE r.phase_code = 'C'
  AND r.status_code IN ('E', 'G', 'X')
ORDER BY r.actual_completion_date DESC, r.request_id DESC;
