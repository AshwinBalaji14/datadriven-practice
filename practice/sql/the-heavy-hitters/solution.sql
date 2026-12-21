WITH product_sales AS (
    SELECT
        p.product_name,
        SUM(t.total_amount) AS total_total_amount
    FROM products p
    JOIN transactions t
        ON p.product_id = t.product_id
    GROUP BY p.product_id, p.product_name
),
ranked_products AS (
    SELECT
        product_name,
        total_total_amount,
        DENSE_RANK() OVER (
            ORDER BY total_total_amount DESC
        ) AS rnk
    FROM product_sales
)

SELECT
    product_name,
    total_total_amount,
    rnk
FROM ranked_products
WHERE rnk <= 10
ORDER BY rnk;
