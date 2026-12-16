select
 event_type,
 count(event_id) as event_count
from
  event_data
WHERE tags LIKE '%mobile%'
GROUP BY event_type;
