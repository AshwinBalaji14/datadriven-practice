select 
  repo_name,
  count(build_id)
from
  ci_builds
where
  status = 'success'
group by
  repo_name
order by
  count(build_id) desc
