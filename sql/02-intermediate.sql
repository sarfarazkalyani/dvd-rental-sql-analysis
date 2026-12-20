-- 01. What is the average replacement cost per film rating?
SELECT rating, ROUND(AVG(replacement_cost), 2) AS average_cost
FROM film
GROUP BY rating
ORDER BY rating;