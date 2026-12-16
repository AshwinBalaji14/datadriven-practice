SELECT
    tbl_name,
    COUNT(*) AS failed_checks,
    COUNT(DISTINCT LOWER(rule)) AS distinct_rules,
    ROUND(AVG(fail_pct), 3) AS avg_fail_pct
FROM dq_checks
WHERE passed = FALSE
GROUP BY tbl_name
HAVING AVG(fail_pct) > 30
ORDER BY avg_fail_pct DESC;
