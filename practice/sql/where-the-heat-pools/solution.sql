SELECT
    region,
    ROUND(AVG(cpu_pct), 3) AS avg_cpu
FROM infra_nodes
GROUP BY region
ORDER BY region ASC;
