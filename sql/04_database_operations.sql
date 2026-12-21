-- ============================================================
-- DDL — Data Definition Language
-- ============================================================

-- 21. Create a practice schema and tables using appropriate
-- data types and constraints, including PRIMARY KEY,
-- FOREIGN KEY, UNIQUE, NOT NULL, CHECK and DEFAULT.

CREATE SCHEMA dvd_practice;

CREATE TABLE dvd_practice.customer (
    customer_id INTEGER PRIMARY KEY,
    email VARCHAR(100) NOT NULL UNIQUE,
    active BOOLEAN DEFAULT TRUE,
    age INTEGER CHECK (age >= 18)
);

CREATE TABLE dvd_practice.orders (
    order_id INTEGER PRIMARY KEY,
    customer_id INTEGER NOT NULL
        REFERENCES dvd_practice.customer(customer_id)
);


-- 22. Modify an existing table by adding, altering,
-- renaming and dropping columns, and renaming the table.

ALTER TABLE dvd_practice.customer
ADD COLUMN phone VARCHAR(20);

ALTER TABLE dvd_practice.orders
ADD COLUMN amount NUMERIC(10, 2);

ALTER TABLE dvd_practice.customer
ALTER COLUMN phone TYPE VARCHAR(30);

ALTER TABLE dvd_practice.customer
RENAME COLUMN phone TO customer_phone;

ALTER TABLE dvd_practice.customer
DROP COLUMN customer_phone;

ALTER TABLE dvd_practice.customer
RENAME TO customer_practice;


-- 23. Demonstrate the use of TRUNCATE and DROP
-- on a disposable table.

CREATE TABLE dvd_practice.temporary (
    id INTEGER,
    name TEXT
);

INSERT INTO dvd_practice.temporary
VALUES (1, 'a'),
       (2, 'b');

-- Removes all rows but retains the table.
TRUNCATE TABLE dvd_practice.temporary;

-- Removes the table itself.
DROP TABLE dvd_practice.temporary;


-- 24. Create an index on a table and examine
-- its query execution plan.

CREATE INDEX idx_customer_email
ON dvd_practice.customer_practice(email);

INSERT INTO dvd_practice.customer_practice
    (customer_id, email, active, age)
VALUES
    (1, 'userone@example.com', TRUE, 30),
    (2, 'usertwo@example.com', TRUE, 32),
    (3, 'userthree@example.com', TRUE, 35);

EXPLAIN ANALYZE
SELECT *
FROM dvd_practice.customer_practice
WHERE email = 'usertwo@example.com';

DROP INDEX dvd_practice.idx_customer_email;


-- 25. Create, replace and drop a view displaying
-- customer spending details.

CREATE VIEW dvd_practice.customer_spending AS
SELECT c.customer_id,
       c.first_name,
       c.last_name,
       c.email,
       SUM(p.amount) AS total_spending
FROM public.customer AS c
INNER JOIN public.payment AS p
    ON c.customer_id = p.customer_id
GROUP BY c.customer_id,
         c.first_name,
         c.last_name,
         c.email;

SELECT *
FROM dvd_practice.customer_spending
LIMIT 10;

CREATE OR REPLACE VIEW dvd_practice.customer_spending AS
SELECT c.customer_id,
       c.first_name,
       c.last_name,
       c.email,
       SUM(p.amount) AS total_spending
FROM public.customer AS c
INNER JOIN public.payment AS p
    ON c.customer_id = p.customer_id
WHERE c.active = 1
GROUP BY c.customer_id,
         c.first_name,
         c.last_name,
         c.email;

DROP VIEW dvd_practice.customer_spending;


-- ============================================================
-- DML — Data Manipulation Language
-- ============================================================

-- 26. Insert single and multiple records into a table.

-- Insert a single record.
INSERT INTO dvd_practice.customer_practice
    (customer_id, email, active, age)
VALUES
    (4, 'userfour@example.com', TRUE, 25);

-- Insert multiple records.
INSERT INTO dvd_practice.customer_practice
    (customer_id, email, active, age)
VALUES
    (5, 'userfive@example.com', TRUE, 38),
    (6, 'usersix@example.com', FALSE, 28);


-- 27. Update and delete specific records
-- based on given conditions.

UPDATE dvd_practice.customer_practice
SET active = TRUE
WHERE customer_id = 6;

DELETE FROM dvd_practice.customer_practice
WHERE customer_id = 6
  AND active = TRUE;


-- ============================================================
-- DCL — Data Control Language
-- ============================================================

-- 28. Grant and revoke table-level permissions
-- for a database role.

CREATE ROLE report_user;

GRANT USAGE ON SCHEMA dvd_practice
TO report_user;

GRANT SELECT, INSERT
ON dvd_practice.customer_practice
TO report_user;

-- Revoke INSERT while retaining SELECT permission.
REVOKE INSERT
ON dvd_practice.customer_practice
FROM report_user;


-- ============================================================
-- TCL — Transaction Control Language
-- ============================================================

-- 29. Demonstrate transaction management using
-- BEGIN, COMMIT, ROLLBACK and SAVEPOINT.

BEGIN;

UPDATE dvd_practice.customer_practice
SET age = 30
WHERE customer_id = 5;

SAVEPOINT age_changed;

UPDATE dvd_practice.customer_practice
SET age = 40
WHERE customer_id = 5;

-- Undo all changes made after the savepoint.
ROLLBACK TO SAVEPOINT age_changed;

-- Verify the age after rollback.
SELECT age
FROM dvd_practice.customer_practice
WHERE customer_id = 5;

-- Permanently save the transaction changes.
COMMIT;

-- Alternatively, use ROLLBACK instead of COMMIT
-- to undo the entire transaction.


-- ============================================================
-- DQL — Data Query Language
-- ============================================================

-- 30. Demonstrate the use of CROSS JOIN,
-- COALESCE and ROUND.

-- CROSS JOIN: Returns every possible combination of rows.
SELECT *
FROM public.store
CROSS JOIN public.category;

-- Set an age to NULL to demonstrate COALESCE.
UPDATE dvd_practice.customer_practice
SET age = NULL
WHERE customer_id = 3;

-- COALESCE: Replace NULL ages with zero in the output.
SELECT customer_id,
       COALESCE(age, 0) AS age_display
FROM dvd_practice.customer_practice;

-- ROUND: Round the average age to two decimal places.
SELECT ROUND(AVG(age), 2)
FROM dvd_practice.customer_practice;