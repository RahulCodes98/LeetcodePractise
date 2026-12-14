with cte as(
    select product_id,new_price,Row_number() over(partition by product_id order by change_date desc)as rn from Products
      WHERE change_date <= '2019-08-16'
)
Select product_id,new_price as 'price' from cte where rn=1
Union all

Select product_id,10 as price 
from products
group by  product_id
HAVING MIN(change_date) > '2019-08-16';


