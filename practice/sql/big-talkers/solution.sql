WITH msg_counts AS (
    SELECT
        channel,
        sender_id,
        COUNT(*) AS msg_count
    FROM chat_msgs
    WHERE sent_at >= '2026-07-01'
    GROUP BY channel, sender_id
),
ranked AS (
    SELECT
        *,
        DENSE_RANK() OVER (
            PARTITION BY channel
            ORDER BY msg_count DESC
        ) AS rnk
    FROM msg_counts
)

SELECT
    channel,
    sender_id,
    msg_count
FROM ranked
WHERE rnk = 1
ORDER BY channel, sender_id;
