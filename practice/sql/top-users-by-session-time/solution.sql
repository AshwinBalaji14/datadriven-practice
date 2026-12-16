select
  u.user_id,
  u.username,
  sum(s.session_duration_sec)
from
  users u
join
  user_sessions s
on
 u.user_id = s.user_id 
group by
  u.user_id

order by sum(s.session_duration_sec) desc

limit 10
