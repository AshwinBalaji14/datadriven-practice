select 
  ack_by,
    COUNT(alert_id) AS resolved_count
from
  alert_events
WHERE resolved IS NOT NULL
  AND ack_by IS NOT NULL
GROUP BY ack_by
ORDER BY resolved_count DESC, ack_by ASC
LIMIT 3;
