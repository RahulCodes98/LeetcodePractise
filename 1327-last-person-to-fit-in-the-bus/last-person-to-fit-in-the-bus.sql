# Write your MySQL query statement below
with cte as(
    select turn,person_name,Sum(weight) over(order by turn asc Rows between unbounded preceding and current row )as cumulative_weight from queue
)
 
Select person_name from cte where cumulative_weight <= 1000 order by turn desc Limit 1;