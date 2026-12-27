/*
620. Not Boring Movies
    Write a solution to report the movies with an odd-numbered ID
    and a description that is not "boring".
    Return the result table ordered by rating in descending order.
*/

SELECT *
FROM Cinema
WHERE id % 2 = 1
AND description <> 'boring'
ORDER BY rating DESC;

/*
1251. Average Selling Price
    Write a solution to find the average selling price for each product.
    average_price should be rounded to 2 decimal places.
    If a product does not have any sold units, its average selling price is assumed to be 0.
    Return the result table in any order.
*/

-- COALSESCE(a, b) returns b if a is NULL; otherwise, returns a
-- NULLIF(a, b) returns NULL if a = b; otherwise, returns a

SELECT
    p.product_id,
    COALESCE(
        ROUND(
            SUM(u.units*p.price*1.0) / NULLIF(SUM(u.units), 0)
        ,2)
    ,0) AS average_price
FROM Prices p
LEFT JOIN UnitsSold u
ON p.product_id = u.product_id
AND u.purchase_date BETWEEN p.start_date AND p.end_date
GROUP BY p.product_id;


/*
1075. Project Employees I
    Write an SQL query that reports the average experience years of all the employees
    for each project, rounded to 2 digits.
    Return the result table in any order.
*/

SELECT
    p.project_id,
    Round(
        AVG(e.experience_years)
    , 2) AS average_years
FROM Project p
JOIN Employee e
ON p.employee_id = e.employee_id
GROUP BY p.project_id;


/*
1633. Percentage of Users Attended a Contest

Write a solution to find the percentage of the users registered in each contest
rounded to two decimals.
Return the result table ordered by percentage in descending order.
In case of a tie, order it by contest_id in ascending order.
*/

-- Multiply by 1.0 to get decimal results.

SELECT
    r.contest_id,
    ROUND(
        COUNT(r.user_id) / (
            SELECT COUNT(*) * 1.0 FROM Users
        ) * 100
    , 2)
    AS percentage
FROM Register r
GROUP BY r.contest_id
ORDER BY percentage DESC, r.contest_id;


/*
1211. Queries Quality and Percentage

Write a solution to find each query_name, the quality and poor_query_percentage.
Both quality and poor_query_percentage should be rounded to 2 decimal places.
When rounding to two decimal places, values exactly halfway between two possible results
are rounded away from zero. For example, 0.125 is rounded to 0.13.
Return the result table in any order.
*/

-- Use AVG() instead of SUM() / COUNT() for simplicity.
-- Multiply by 100.0 before dividing by COUNT() to avoid integer division.

SELECT
    query_name,
    Round(
        AVG(rating * 1.0 / position)
    , 2) AS quality,
    ROUND(
        SUM(CASE
            WHEN rating < 3 THEN 1
            ELSE 0
        END) * 100.0 / COUNT(query_name)
    , 2) AS poor_query_percentage
FROM Queries
GROUP BY query_name;


/*
1193. Monthly Transactions I

Write an SQL query to find for each month and country,
the number of transactions and their total amount,
the number of approved transactions and their total amount.
Return the result table in any order.
*/

-- Use LEFT(value, number) to extract a specified number of characters from the left.
-- The value must be a string. For dates, use CAST(date AS TEXT) or TO_CHAR(date, format).

SELECT
    LEFT(CAST(trans_date AS TEXT), 7) AS month,
    country,
    COUNT(*) AS trans_count,
    SUM(
        CASE
            WHEN state = 'approved' THEN 1
            ELSE 0
        END
    ) AS approved_count,
    SUM(amount) AS trans_total_amount,
    SUM(
        CASE
            WHEN state = 'approved' THEN amount
            ELSE 0
        END
    ) AS approved_total_amount
FROM Transactions
GROUP BY country, LEFT(CAST(trans_date AS TEXT), 7);


