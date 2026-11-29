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
