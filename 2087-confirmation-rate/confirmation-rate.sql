# Write your MySQL query statement below
with cte as(
    Select user_id,Row_number() over(partition by user_id order by time_stamp),time_stamp,action from Confirmations
)

Select a.user_id,Round(Avg(Case when b.action="confirmed" then 1 else 0 end ),2)as 'confirmation_rate' from Signups a left join cte b On a.user_id=b.user_id group by a.user_id