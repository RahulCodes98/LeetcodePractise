# Write your MySQL query statement below
with cte as(
    Select sale_id,product_id,year,Dense_Rank() over( partition by product_id order by year) as rn,quantity, price from Sales

)

Select product_id,year as first_year,quantity,price from cte where rn=1