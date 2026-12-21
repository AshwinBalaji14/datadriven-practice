select
  email,
  count(*) as  occurrence_count,
  min(signup_date) as earliest_signup,
  max(signup_date) as latest_signup
from
  users
where 
    email is not NULL
group by
  email
having 
  occurrence_count  >= 2
