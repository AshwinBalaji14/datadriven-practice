SELECT
    content_id,
    title,
    content_type,
    duration_seconds,
    creator_id,
    publish_date
FROM content_items
WHERE title NOT LIKE '%[DRAFT]';
