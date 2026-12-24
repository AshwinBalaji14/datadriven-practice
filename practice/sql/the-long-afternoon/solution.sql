select
  extract(HOUR from call_time) as hour,
  round(avg(latency),3) as avg_latency
from
  api_calls
where Extract(HOUR from call_time) between 15 and 17
 group by
    Extract(HOUR from call_time)
 order by hour
