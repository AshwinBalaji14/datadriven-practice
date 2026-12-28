WITH revenue AS (
    SELECT
        u.age_bucket,
        t.product_id,
        SUM(t.total_amount) AS total_revenue
    FROM transactions t
    JOIN users u
        ON t.user_id = u.user_id
    WHERE u.account_status = 'active'
    GROUP BY
        u.age_bucket,
        t.product_id
),
ranked AS (
    SELECT
        *,
        DENSE_RANK() OVER (
            PARTITION BY age_bucket
            ORDER BY total_revenue DESC
        ) AS rnk
    FROM revenue
)

SELECT
    age_bucket,
    product_id,
    total_revenue
FROM ranked
WHERE rnk <= 3
ORDER BY
    age_bucket,
    total_revenue DESC;
