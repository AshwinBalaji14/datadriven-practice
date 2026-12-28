SELECT
    lower(team_name),
    SUM(amount) AS total_spend
FROM cost_allocs
GROUP BY lower(team_name)
HAVING
    SUM(CASE WHEN category = 'network' THEN amount ELSE 0 END) >
    SUM(CASE WHEN category = 'ml' THEN amount ELSE 0 END)
ORDER BY total_spend;
