-- 1. Retrieve all active customers belonging to store 1.

SELECT *
FROM customer
WHERE store_id = 1
    AND active = 1;


-- 2. Retrieve films with a duration between 90 and 120 minutes and a rental rate below $3.

SELECT *
FROM film
WHERE length BETWEEN 90 AND 120
    AND rental_rate < 3;


-- 3. Retrieve films having a rating of PG, PG-13 or R.

SELECT *
FROM film
WHERE rating IN ('PG', 'PG-13', 'R');


-- 4. Find customers whose first name starts with A or whose last name contains SON, irrespective of letter case.

SELECT *
FROM customer
WHERE first_name ILIKE 'A%'
    OR last_name ILIKE '%SON%';


-- 5. Retrieve all distinct film ratings in ascending order.

SELECT DISTINCT rating
FROM film
ORDER BY rating ASC;


-- 6. Calculate the total, average, minimum and maximum payment amounts.

SELECT
    SUM(amount) AS tot_pmt,
    AVG(amount) AS avg_pmt,
    MIN(amount) AS min_pmt,
    MAX(amount) AS max_pmt
FROM payment;