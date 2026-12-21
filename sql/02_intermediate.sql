-- 7. Display the total number of rentals made by each customer.
SELECT customer_id, COUNT(*) AS total_rentals
FROM rental
GROUP BY customer_id
ORDER BY customer_id;

-- 8. Retrieve the top 10 customers based on their total spending.
SELECT customer_id, SUM(amount) AS total_spend
FROM payment
GROUP BY customer_id
ORDER BY total_spend DESC
LIMIT 10;

-- 9. Identify customers who have made more than 30 rentals.
SELECT customer_id, COUNT(*) AS rentals
FROM rental
GROUP BY customer_id
HAVING COUNT(*) > 30;

-- 10. Identify customers who have never rented a film.
SELECT c.customer_id
FROM customer AS c
LEFT JOIN rental AS r
    ON c.customer_id = r.customer_id
WHERE r.customer_id IS NULL;

-- 11. Calculate the total monthly revenue.
SELECT
    TO_CHAR(payment_date, 'FMMonth YYYY') AS pmt_mnt,
    SUM(amount) AS monthly_rev
FROM payment
GROUP BY TO_CHAR(payment_date, 'FMMonth YYYY')
ORDER BY MIN(payment_date) ASC;

-- 12. Categorise films as Short (less than 90 min),
-- Medium (90 to 120 min, inclusive) or Long (more than 120 min)
-- based on their duration.
SELECT title, length,
    CASE
        WHEN length < 90 THEN 'short'
        WHEN length BETWEEN 90 AND 120 THEN 'medium'
        WHEN length > 120 THEN 'long'
    END AS duration
FROM film;

-- 13. Identify payments greater than the average payment amount
-- using a subquery.
SELECT *
FROM payment
WHERE amount > (
    SELECT AVG(amount)
    FROM payment
);

-- 14. Identify customers whose total spending exceeds
-- the average customer spending using a CTE.
WITH customer_total AS (
    SELECT customer_id,
        SUM(amount) AS total_spending
    FROM payment
    GROUP BY customer_id
)
SELECT *
FROM customer_total
WHERE total_spending > (
    SELECT AVG(total_spending)
    FROM customer_total
);

-- 15. Rank customers by total spending within their
-- respective stores using a window function.
WITH customer_total AS (
    SELECT c.store_id, p.customer_id,
        SUM(p.amount) AS total_spending
    FROM payment AS p
    INNER JOIN customer AS c
        ON p.customer_id = c.customer_id
    GROUP BY c.store_id, p.customer_id
)
SELECT store_id, customer_id, total_spending,
    RANK() OVER (
        PARTITION BY store_id
        ORDER BY total_spending DESC
    ) AS customer_rank
FROM customer_total;
