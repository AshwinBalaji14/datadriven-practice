WITH payroll AS (
    SELECT
        department,
        SUM(salary) AS total_payroll
    FROM employees
    GROUP BY department
),
q1_metrics AS (
    SELECT
        department,
        SUM(metric_value) AS q1_metric_total
    FROM employee_metrics
    WHERE fiscal_quarter = 'Q1'
    GROUP BY department
)

SELECT
    p.department,
    p.total_payroll,
    COALESCE(q.q1_metric_total, 0) AS q1_metric_total
FROM payroll p
LEFT JOIN q1_metrics q
    ON p.department = q.department
ORDER BY p.department;
