SELECT
    DATE(session_start) AS day,
    COUNT(DISTINCT user_id) AS dau
FROM user_sessions
GROUP BY DATE(session_start)
ORDER BY day;
