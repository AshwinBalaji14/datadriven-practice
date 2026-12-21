select
  user_id,
  sum(pages_viewed) as total_pages
from
  user_sessions
group by
  user_id
order by
  total_pages desc,
  user_id asc
limit 5
