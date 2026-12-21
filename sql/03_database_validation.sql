-- 16. Identify duplicate customer email addresses.
SELECT email, COUNT(*)
FROM customer
GROUP BY email
HAVING COUNT(*) > 1;


-- 17. Identify customer records containing NULL or empty email addresses.
SELECT customer_id, first_name, last_name, email
FROM customer
WHERE email IS NULL OR TRIM(email) = '';


-- 18. Identify payment records containing negative or zero payment amounts.
SELECT *
FROM payment
WHERE amount <= 0;


-- 19. Identify rental records that reference nonexistent customers (orphan records).
SELECT *
FROM rental AS r
LEFT JOIN customer AS c
    ON r.customer_id = c.customer_id
WHERE c.customer_id IS NULL;


-- 20. Identify payment records where the customer ID does not match
-- the customer ID on the corresponding rental.
SELECT *
FROM rental AS r
INNER JOIN payment AS p
    ON r.rental_id = p.rental_id
WHERE p.customer_id != r.customer_id;
