WITH ranked_jobs AS (
    SELECT
        job_name,
        DENSE_RANK() OVER (
            ORDER BY rows_done DESC
        ) AS rnk
    FROM batch_jobs
)

SELECT
    job_name,
    rnk
FROM ranked_jobs
WHERE rnk BETWEEN 8 AND 10
ORDER BY rnk;
