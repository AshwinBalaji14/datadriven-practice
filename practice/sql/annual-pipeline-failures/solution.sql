select
  extract(Year from start_at) as run_year,
  count(pipe_id) as failed_runs
from
  data_pipes
where
  LOWER(status) = 'failed'
  AND dur_secs IS NOT NULL
group by
  extract(Year from start_at)
