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
| SQL-003 | Retrieve failed or pending orders | 5 rows, 3 columns | Returned 5 orders: 3 Failed and 2 Pending. No unrelated order statuses were returned. | PASS |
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

## Day 44 - SQL Aggregation and Grouping

### Test Execution Summary

| Query ID | Expected Insight | Actual Result | Status |
| --- | --- | --- | --- |
| SQL-006 | Determine the total number of user records. | 5 user records were returned. | Pass |
| SQL-007 | Determine the number of orders in each status group. | Failed: 3; Paid: 4; Pending: 2; Refunded: 1. Total: 10 orders. | Pass |
| SQL-008 | Identify email addresses appearing more than once. | No duplicate email addresses were found in the original dataset. A controlled test successfully detected an email appearing twice. | Pass |
| SQL-009 | Determine the number of orders associated with each user ID. | User 101: 3; User 102: 2; User 103: 1; User 104: 2; User 105: 2. Total: 10 orders. | Pass |
| SQL-010 | Identify user IDs with more than two orders based on a simulated threshold. | User 101 was returned with 3 orders. | Pass |

### QA Notes

- A successful SQL execution does not guarantee that the query matches the business requirements.
- GROUP BY defines how records are grouped.
- COUNT(*) counts records within each group.
- HAVING filters aggregated groups.
- Duplicate detection was verified using controlled test data without modifying the original users table.
- An unusually high order count does not automatically indicate a defect or fraudulent activity.

## Day 45 - JOIN, NULL and Data Integrity Testing

### Objectives

- Practice INNER JOIN and LEFT JOIN.
- Validate relationships between database tables.
- Detect missing and invalid relationships.
- Identify orphan records.
- Distinguish NULL from empty strings.
- Validate SQL queries using controlled test data.

### SQL Test Scenarios

| ID | Test Scenario | SQL Technique |
|---|---|---|
| SQL-011 | Verify user and order relationships | INNER JOIN |
| SQL-012 | Identify users without orders | LEFT JOIN, IS NULL |
| SQL-013 | Detect users without valid roles | LEFT JOIN, CASE WHEN, IS NULL |
| SQL-014 | Identify orphan orders | LEFT JOIN, IS NULL |
| SQL-015 | Detect missing required fields | IS NULL, TRIM, OR |

### Execution Results

| ID | Baseline Result | Controlled Test Result |
|---|---|---|
| SQL-011 | 10 rows returned | Not applicable |
| SQL-012 | 0 records detected | User 106 detected |
| SQL-013 | Not applicable | Users 104 and 105 detected |
| SQL-014 | 0 records detected | Order 1011 detected |
| SQL-015 | 0 records detected | Users 106-109 detected |

### Testing Approach

Controlled test data was generated using derived tables,
UNION ALL, and CASE WHEN.

The original users and orders data was preserved.

The roles table was created for role relationship testing.

### Database Relationship Diagram

See [Database Relationship Diagram](database-relationship.md).

### Findings and Limitations

- NULL and empty strings require different detection conditions.
- Incorrect JOIN conditions may produce misleading results.
- A successful SQL execution does not guarantee correct
  business data.
- Role assignments were simulated rather than physically
  stored in the users table.
- Database write constraints and actual access control
  behavior were not tested.
- The amount for order 1002 in SQL-011 was not reconfirmed
  in the execution record.
- A full rerun of all 15 historical SQL queries has not
  yet been verified.