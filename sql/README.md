# SQL Practice for QA

## 1. Project Overview

This project demonstrates basic SQL querying skills for software quality assurance using a simulated e-commerce database.

The objective is to retrieve, filter, sort, and validate business data independently.

## 2. Test Environment

- Database engine: SQLite
- SQL execution tool: Boot.dev SQL Playground
- Code editor: Visual Studio Code
- Test data: Simulated e-commerce data
- Execution date: December 16, 2026

## 3. Database Structure

| Table | Description | Records |
|---|---|---:|
| users | User account information | 5 |
| orders | Order information | 10 |

Both tables contain fictional test data.

## 4. SQL Test Execution Results

| Test ID | Business Objective | Expected Result | Actual Result | Status |
|---|---|---|---|---|
| SQL-001 | Retrieve user ID 102 | 1 row, 4 columns | Amy, Active; 1 row, 4 columns | PASS |
| SQL-002 | Retrieve failed orders | 3 rows, 5 columns | Orders 1002, 1005, 1009 | PASS |
| SQL-003 | Retrieve failed or pending orders | 5 rows, 3 columns | Query executed; full result verification pending | PENDING REVIEW |
| SQL-004 | Retrieve orders priced between 100 and 300, inclusive | 6 rows, 3 columns | 6 matching orders, including both boundary values | PASS |
| SQL-005 | Sort orders by creation date in descending order | 10 rows, 3 columns | All 10 orders sorted from newest to oldest | PASS |

The SQL statements and database initialization script are available in [sql-practice.sql](./sql-practice.sql).

## 5. Boundary Value Validation

The price range query was validated using the following boundary values:

| Price | Expected Result | Actual Result | Status |
|---:|---|---|---|
| 99 | Excluded | Excluded | PASS |
| 100 | Included | Included | PASS |
| 300 | Included | Included | PASS |
| 301 | Excluded | Excluded | PASS |

## 6. Skills Demonstrated

- Retrieving data using SELECT and FROM
- Filtering records using WHERE
- Applying comparison and logical operators
- Using BETWEEN for range validation
- Sorting records using ORDER BY
- Validating expected and actual query results
- Applying boundary value analysis to database testing

## 7. How to Run

1. Open Boot.dev SQL Playground or another SQLite environment.
2. Open a fresh database environment.
3. Copy the database initialization statements from sql-practice.sql.
4. Add the SQL query to be tested.
5. Execute the script and compare the result with the expected result.

## 8. QA Findings and Limitations

- An active user account does not prove that the login process works correctly.
- Failed order records do not automatically indicate software defects.
- Successful SQL execution does not guarantee that the query satisfies business requirements.
- These queries were executed against simulated data, not a production database.
- No live application or API integration was tested in this exercise.

## 9. Execution Summary

- Queries executed: 5
- Results verified and passed: 4
- Pending full result review: 1

This exercise establishes foundational SQL skills for database validation and future API and automated testing activities.