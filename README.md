# DVD Rental SQL Analysis

A hands-on PostgreSQL portfolio project demonstrating SQL fundamentals, business analysis, database validation and database administration using the DVD Rental sample database.

The project contains **30 practical requirements across four SQL scripts**, progressing from basic data retrieval to analytical queries, data quality checks and database operations.

## Project objectives

- Analyse customer activity, film inventory, rentals, payments and revenue.
- Apply SQL joins, aggregations, subqueries, CTEs and window functions to business requirements.
- Identify potential data quality and referential integrity issues.
- Practise database constraints, permissions, transactions, indexes and views in a separate schema.

## Technologies

- PostgreSQL
- pgAdmin 4
- SQL
- Git and GitHub

## Repository structure

```text
dvd-rental-sql-analysis/
├── sql/
│   ├── 01_fundamentals.sql
│   ├── 02_intermediate.sql
│   ├── 03_database_validation.sql
│   └── 04_database_operations.sql
└── README.md
```

## Project coverage

| Script | Requirements | Focus |
| --- | --- | --- |
| [01_fundamentals.sql](sql/01_fundamentals.sql) | 1–6 | Filtering, sorting, distinct values and aggregate functions |
| [02_intermediate.sql](sql/02_intermediate.sql) | 7–15 | Business analysis, joins, CTEs, subqueries and window functions |
| [03_database_validation.sql](sql/03_database_validation.sql) | 16–20 | Data quality and integrity checks |
| [04_database_operations.sql](sql/04_database_operations.sql) | 21–30 | DDL, DML, DCL, TCL and DQL |

### 1. SQL fundamentals

- Retrieve active customers by store.
- Filter films by duration, rental rate and rating.
- Perform case-insensitive customer name searches using `ILIKE`.
- Retrieve distinct film ratings in sorted order.
- Calculate total, average, minimum and maximum payments.

### 2. Intermediate SQL and business analysis

- Calculate rental counts per customer and identify frequent renters.
- Identify the top ten customers by spending.
- Find customers without rentals using a `LEFT JOIN`.
- Calculate monthly revenue using `TO_CHAR` and aggregate functions.
- Categorise films by duration using `CASE`.
- Identify above-average payments using a subquery.
- Identify above-average customer spending using a common table expression (CTE).
- Rank customers within each store using `RANK()` and `PARTITION BY`.

### 3. Database validation

This section demonstrates SQL-based data quality checks relevant to software testing.

| Validation | Purpose |
| --- | --- |
| Duplicate email addresses | Identify potential duplicate customer contact details |
| NULL or blank email addresses | Check completeness of customer data |
| Non-positive payments | Identify payments with zero or negative amounts for investigation |
| Orphan rental records | Check whether rentals reference existing customers |
| Customer ID mismatch | Compare customer IDs across corresponding rental and payment records |

These queries identify potential anomalies for investigation. An empty result can be expected when the relevant data quality rule is satisfied; the scripts do not constitute an automated assertion framework.

### 4. Database operations

| SQL category | Concepts demonstrated |
| --- | --- |
| DDL — Data Definition Language | Schema and table creation, constraints, ALTER, TRUNCATE, DROP, indexes, execution plans and views |
| DML — Data Manipulation Language | Single and multiple inserts, conditional updates and deletes |
| DCL — Data Control Language | Role creation, schema usage, GRANT and REVOKE |
| TCL — Transaction Control Language | BEGIN, SAVEPOINT, ROLLBACK TO SAVEPOINT and COMMIT |
| DQL — Data Query Language | CROSS JOIN, COALESCE and ROUND |

Database operations use the separate `dvd_practice` schema for practice tables and reference the original `public` schema for read-only analysis. The permissions exercise grants SELECT and INSERT to `report_user`, then revokes INSERT while retaining SELECT.

The index exercise demonstrates `EXPLAIN ANALYZE`; the email UNIQUE constraint already provides an index, so the additional index is illustrative rather than a production optimisation.

## Database setup and execution

### Prerequisites

- PostgreSQL installed and running.
- pgAdmin 4 or another PostgreSQL client.
- The PostgreSQL DVD Rental sample database restored as `dvdrental`.
- A database account with read access to the sample tables and, for script 04, permission to create schemas and roles and manage the practice objects.

The scripts assume the standard DVD Rental schema and data are available. Obtain the sample database backup separately if needed.

### Run the project

1. Clone or download this repository.
2. Connect to the `dvdrental` database in pgAdmin 4.
3. Open the Query Tool.
4. Execute the four SQL files in numerical order, or run individual requirements in their intended sequence.
5. Review query results, validation findings and execution plans.

**Important:** Script 04 creates database objects and a role, inserts sample data, and changes practice data. Run it in a disposable learning environment. It is designed for initial execution and is not idempotent; existing practice objects or the `report_user` role can cause errors on subsequent runs. Do not run it against a production database.

## Skills demonstrated

- SQL query development and relational database concepts
- Business reporting and customer spending analysis
- Data quality and referential integrity validation
- Joins, aggregations, conditional expressions, CTEs and window functions
- Database constraints, access control and transaction management
- Index and query execution plan fundamentals

## Project scope

This is an independent hands-on SQL portfolio project using a sample database. It demonstrates query writing and database validation techniques.
