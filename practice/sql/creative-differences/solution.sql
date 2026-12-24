SELECT
    creator_id,
    SUM(
        CASE
            WHEN EXTRACT(YEAR FROM publish_date)=2026 THEN 1
            WHEN EXTRACT(YEAR FROM publish_date)=2025 THEN -1
            ELSE 0
        END
    ) AS net_difference
FROM content_items
WHERE content_type IN ('video','short','livestream')
  AND EXTRACT(YEAR FROM publish_date) IN (2025,2026)
GROUP BY creator_id
ORDER BY creator_id;
