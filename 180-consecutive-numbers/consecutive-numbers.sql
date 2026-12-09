# Write your MySQL query statement below
WITH cte AS (
    SELECT id,
           num,
           LEAD(num, 1) OVER (ORDER BY id) AS next_num,
           LEAD(num, 2) OVER (ORDER BY id) AS second_next_num
    FROM Logs
)

SELECT num as 'ConsecutiveNums'
FROM cte
WHERE num=next_num and next_num=second_next_num group by num