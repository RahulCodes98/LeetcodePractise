# Write your MySQL query statement below
with cte as (
Select player_id,event_date as'first_login',Row_Number() over (partition by player_id order by event_date)as rn,LEAD(event_date, 1) OVER (
    PARTITION BY player_id
    ORDER BY event_date
) as next_login  from Activity)

select Round((SUM(CASE WHEN DATEDIFF(next_login,first_login)=1 then 1 else 0 END)/COUNT(DISTINCT(player_id))),2)AS fraction from cte where rn=1