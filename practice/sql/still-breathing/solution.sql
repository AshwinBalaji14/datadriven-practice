SELECT DISTINCT
    owner_id
FROM api_tokens
WHERE issued < DATE '2025-07-01'
  AND (expires >= DATE '2025-07-01' OR expires IS NULL)
ORDER BY owner_id;
