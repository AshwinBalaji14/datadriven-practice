select
  category,
  count(product_id) as unpriced_products,
  avg(rating)
from
  products
where
  price is null
group by
  category
