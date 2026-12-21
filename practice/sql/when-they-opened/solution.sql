SELECT
    EXTRACT(MONTH FROM sent_at) AS month,
    COUNT(*) AS opened_count
FROM push_notifs
WHERE opened = TRUE
GROUP BY EXTRACT(MONTH FROM sent_at)
ORDER BY opened_count DESC;
