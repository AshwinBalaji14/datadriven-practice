select
  svc_name,
  count(err_id) as error_count
from
  err_tracks
where
  extract(month from first_at) = 8
GROUP BY svc_name
order by
  error_count desc
