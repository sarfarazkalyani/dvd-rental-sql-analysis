-- 01. Which customers spent at least 110 with staff member 2?
SELECT customer_id, SUM(amount) AS total_spend
FROM payment
WHERE staff_id = 2
GROUP BY customer_id
HAVING SUM(amount) >= 110
ORDER BY total_spend DESC, customer_id;