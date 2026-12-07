# Write your MySQL query statement below
With cte as(
    Select customer_id,Row_number() over (PARTITION by customer_id order by order_date)as orderrank,CASE when order_date = customer_pref_delivery_date THEN 1 ELSE 0 END AS isimmediate FROM Delivery
)

Select Round(Avg(isimmediate)*100,2) as immediate_percentage from cte where orderrank=1 