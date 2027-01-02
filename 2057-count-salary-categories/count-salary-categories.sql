# Write your MySQL query statement below
WITH cte AS (
    SELECT account_id, income,
        CASE
            WHEN income < 20000 THEN 'Low Salary'
            WHEN income >= 20000 AND income <= 50000 THEN 'Average Salary'
            ELSE 'High Salary'
        END AS category
    FROM Accounts
),
categories AS (
    SELECT 'Low Salary' AS category
    UNION ALL
    SELECT 'Average Salary'
    UNION ALL
    SELECT 'High Salary'
)

Select b.category,count(a.account_id) as accounts_count from categories b left join cte a on a.category=b.category group by b.category  