select
  category,
  avg(rating) as avg_rating
from
  products
group by
  category
order by 
  avg(rating) desc
