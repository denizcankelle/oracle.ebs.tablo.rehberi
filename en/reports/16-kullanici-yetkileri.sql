-- Active users and the responsibilities valid today
SELECT u.user_name AS user_name, u.description AS user_description, u.last_logon_date AS last_logon,
       a.application_name AS application, r.responsibility_name AS responsibility, g.start_date AS valid_from, g.end_date AS valid_to
FROM fnd_user u
JOIN fnd_user_resp_groups_direct g ON g.user_id = u.user_id
JOIN fnd_responsibility_tl r ON r.responsibility_id = g.responsibility_id AND r.application_id = g.responsibility_application_id AND r.language = USERENV('LANG')
JOIN fnd_application_tl a ON a.application_id = g.responsibility_application_id AND a.language = USERENV('LANG')
WHERE (u.end_date IS NULL OR u.end_date >= TRUNC(SYSDATE))
  AND (g.end_date IS NULL OR g.end_date >= TRUNC(SYSDATE))
ORDER BY user_name, application, responsibility;
