SELECT
    session_count,
    COUNT(*) AS user_count
FROM (
    SELECT
        u.user_id,
        COUNT(us.session_id) AS session_count
    FROM users u
    JOIN user_sessions us
        ON u.user_id = us.user_id
    WHERE u.signup_date >= '2024-01-01'
      AND u.signup_date < '2026-01-01'
      AND us.session_start >= '2026-01-01'
      AND us.session_start < '2027-01-01'
    GROUP BY u.user_id
) t
GROUP BY session_count
ORDER BY session_count;
