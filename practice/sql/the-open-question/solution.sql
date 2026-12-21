SELECT
    DATE(sent_at) AS send_date,
    CASE
        WHEN COUNT(opened) = 0 THEN NULL
        ELSE ROUND(
            COUNT(*) FILTER (WHERE opened = TRUE)::numeric
            / COUNT(*),
            1
        )
    END AS open_rate
FROM push_notifs
GROUP BY DATE(sent_at)
ORDER BY send_date;
