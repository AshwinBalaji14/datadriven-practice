WITH branches AS (
    SELECT 'main' AS branch
    UNION ALL
    SELECT 'develop'
    UNION ALL
    SELECT 'release'
)

SELECT
    b.branch,
    COUNT(c.build_id) AS build_count,
    COUNT(c.build_id) * 1.0 AS build_count_decimal,
    AVG(c.dur_secs) AS avg_duration
FROM branches b
LEFT JOIN ci_builds c
    ON b.branch = c.branch
   AND c.built_at >= '2026-01-01'
   AND c.built_at < '2027-01-01'
   AND c.trigger <> 'manual'
GROUP BY b.branch
ORDER BY b.branch;
