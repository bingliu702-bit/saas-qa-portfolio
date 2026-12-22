-- Create users table
CREATE TABLE users (
    user_id INTEGER PRIMARY KEY,
    username TEXT,
    email TEXT,
    status TEXT
);

-- Create orders table
CREATE TABLE orders (
    order_id INTEGER PRIMARY KEY,
    user_id INTEGER,
    price REAL,
    status TEXT,
    created_at TEXT
);

-- Insert test users
INSERT INTO users VALUES
(101, 'Tom', 'tom@example.com', 'Active'),
(102, 'Amy', 'amy@example.com', 'Active'),
(103, 'Jack', 'jack@example.com', 'Inactive'),
(104, 'Lucy', 'lucy@example.com', 'Active'),
(105, 'David', 'david@example.com', 'Inactive');

-- Insert test orders
INSERT INTO orders VALUES
(1001, 101, 150, 'Paid', '2026-12-10'),
(1002, 102, 250, 'Failed', '2026-12-13'),
(1003, 103, 80, 'Paid', '2026-12-11'),
(1004, 104, 350, 'Pending', '2026-12-15'),
(1005, 105, 200, 'Failed', '2026-12-12'),
(1006, 101, 100, 'Paid', '2026-12-09'),
(1007, 102, 300, 'Refunded', '2026-12-14'),
(1008, 104, 301, 'Paid', '2026-12-16'),
(1009, 105, 99, 'Failed', '2026-12-08'),
(1010, 101, 180, 'Pending', '2026-12-07');

-- Verify test data
-- SQL-001: Retrieve a specific user
SELECT *
FROM users
WHERE user_id = 102;


-- SQL-002: Retrieve failed orders
SELECT order_id, user_id, price, status, created_at
FROM orders
WHERE status = 'Failed';


-- SQL-003: Retrieve failed or pending orders
SELECT order_id, price, status
FROM orders
WHERE status = 'Failed' OR status = 'Pending';


-- SQL-004: Retrieve orders within a price range
SELECT order_id, price, status
FROM orders
WHERE price BETWEEN 100 AND 300;


-- SQL-005: Sort orders by creation date
SELECT order_id, status, created_at
FROM orders
ORDER BY created_at DESC;

-- ========================================
-- Day 44: SQL Aggregation and Grouping
-- ========================================

-- SQL-006: Count total users
SELECT COUNT(*) AS total_users
FROM users;

-- SQL-007: Count orders by status
SELECT status, COUNT(*) AS order_count
FROM orders
GROUP BY status;

-- SQL-008: Find duplicate email addresses
SELECT email, COUNT(*) AS duplicate_count
FROM users
GROUP BY email
HAVING COUNT(*) > 1;

-- SQL-009: Count orders per user
SELECT user_id, COUNT(*) AS order_count
FROM orders
GROUP BY user_id;

-- SQL-010: Identify users with unusually high order counts
SELECT user_id, COUNT(*) AS order_count
FROM orders
GROUP BY user_id
HAVING COUNT(*) > 2;

-- ==================================================
-- Day 45: JOIN, NULL and Data Integrity Testing
-- ==================================================

-- SQL-011: Verify user and order relationships

SELECT
    orders.order_id,
    users.user_id,
    users.username,
    orders.price,
    orders.status
FROM users
INNER JOIN orders
ON users.user_id = orders.user_id
ORDER BY orders.order_id ASC;


-- SQL-012: Identify users without orders

SELECT
    users.user_id,
    users.username
FROM users
LEFT JOIN orders
ON users.user_id = orders.user_id
WHERE orders.order_id IS NULL;


-- SQL-012: Controlled test data validation
-- Expected: user 106

SELECT
    test_users.user_id,
    test_users.username
FROM (
    SELECT user_id, username
    FROM users

    UNION ALL

    SELECT 106, 'Test_No_Order'
) AS test_users
LEFT JOIN orders
ON test_users.user_id = orders.user_id
WHERE orders.order_id IS NULL;


-- Role test data setup
-- Create and populate this table only once per database.

CREATE TABLE roles (
    role_id INTEGER PRIMARY KEY,
    role_name TEXT NOT NULL
);

INSERT INTO roles (role_id, role_name)
VALUES
    (1, 'Admin'),
    (2, 'Customer'),
    (3, 'Support');


-- SQL-013: Detect users without valid roles
-- Simulated role assignments.
-- Expected: users 104 and 105.

SELECT
    test_users.user_id,
    test_users.username,
    test_users.role_id
FROM (
    SELECT
        user_id,
        username,
        CASE
            WHEN user_id = 101 THEN 1
            WHEN user_id = 102 THEN 2
            WHEN user_id = 103 THEN 2
            WHEN user_id = 104 THEN NULL
            WHEN user_id = 105 THEN 999
            ELSE NULL
        END AS role_id
    FROM users
) AS test_users
LEFT JOIN roles
ON test_users.role_id = roles.role_id
WHERE roles.role_id IS NULL;


-- SQL-014: Detect orphan orders

SELECT
    orders.order_id,
    orders.user_id,
    orders.status
FROM orders
LEFT JOIN users
ON orders.user_id = users.user_id
WHERE users.user_id IS NULL;


-- SQL-014: Controlled test data validation
-- Expected: order 1011

SELECT
    test_orders.order_id,
    test_orders.user_id,
    test_orders.status
FROM (
    SELECT order_id, user_id, status
    FROM orders

    UNION ALL

    SELECT 1011, 999, 'Paid'
) AS test_orders
LEFT JOIN users
ON test_orders.user_id = users.user_id
WHERE users.user_id IS NULL;


-- SQL-015: Detect missing required fields

SELECT
    user_id,
    username,
    email
FROM users
WHERE username IS NULL
   OR TRIM(username) = ''
   OR email IS NULL
   OR TRIM(email) = '';


-- SQL-015: Controlled test data validation
-- Expected: users 106, 107, 108 and 109

SELECT
    test_users.user_id,
    test_users.username,
    test_users.email
FROM (
    SELECT user_id, username, email
    FROM users

    UNION ALL

    SELECT 106, 'Test_Null', NULL

    UNION ALL

    SELECT 107, 'Test_Empty', ''

    UNION ALL

    SELECT 108, 'Test_Space', '   '

    UNION ALL

    SELECT 109, '', 'test109@example.com'
) AS test_users
WHERE test_users.username IS NULL
   OR TRIM(test_users.username) = ''
   OR test_users.email IS NULL
   OR TRIM(test_users.email) = '';

-- End of Day 45

-- ========================================
-- Day 46: Cross-layer Data Validation
-- Environment: SQLite / Boot.dev
-- ========================================


-- SQL-016: Verify user information
-- Expected: 1 row, 4 columns
-- Actual: 1 row, 4 columns
-- Result: PASS

SELECT username, user_id, email, status
FROM users
WHERE user_id = 102;


-- SQL-017: Verify order information
-- Expected: 1 row, 4 columns
-- Actual: 1 row, 4 columns
-- Order ID: 1002
-- User ID: 102
-- Price: 250
-- Status: Failed
-- Result: PASS

SELECT order_id, user_id, price, status
FROM orders
WHERE order_id = 1002;


-- SQL-018: Verify simulated user role mapping
-- Expected: 1 row, 4 columns
-- Actual: 1 row, 4 columns
-- Expected role: Customer
-- Result: PASS
-- Note: Role assignment is simulated.

SELECT
    u.user_id,
    u.username,
    u.role_id,
    r.role_name
FROM (
    SELECT
        user_id,
        username,
        CASE
            WHEN user_id = 102 THEN 2
            ELSE NULL
        END AS role_id
    FROM users
) AS u
LEFT JOIN roles AS r
ON u.role_id = r.role_id
WHERE u.user_id = 102;


-- SQL-019: Detect duplicate email values
-- Expected: 0 rows, 2 columns
-- Actual: 0 rows, 2 columns
-- Result: PASS

SELECT
    email,
    COUNT(*) AS duplicate_count
FROM users
GROUP BY email
HAVING COUNT(*) > 1;


-- SQL-019: Controlled abnormal data validation
-- Expected duplicate: amy@example.com
-- Expected count: 2
-- Actual count: 2
-- Result: PASS

SELECT
    email,
    COUNT(*) AS duplicate_count
FROM (
    SELECT email
    FROM users

    UNION ALL

    SELECT email
    FROM users
    WHERE user_id = 102
) AS simulated_users
GROUP BY email
HAVING COUNT(*) > 1;


-- SQL-020: Detect missing expected orders
-- Expected: 0 rows, 2 columns
-- Actual: 0 rows, 2 columns
-- Result: PASS

SELECT
    e.order_id AS expected_order_id,
    o.order_id AS actual_order_id
FROM (
    SELECT 1001 AS order_id
    UNION ALL
    SELECT 1002
) AS e
LEFT JOIN orders AS o
ON e.order_id = o.order_id
WHERE o.order_id IS NULL;


-- SQL-020: Controlled missing record validation
-- Expected: 1 missing record
-- Actual: Order 1011, NULL
-- Result: PASS

SELECT
    e.order_id AS expected_order_id,
    o.order_id AS actual_order_id
FROM (
    SELECT 1001 AS order_id
    UNION ALL
    SELECT 1002
    UNION ALL
    SELECT 1011
) AS e
LEFT JOIN orders AS o
ON e.order_id = o.order_id
WHERE o.order_id IS NULL;


-- Day 46 Summary:
-- Completed SQL-016 through SQL-020.
-- UI and API responses were simulated.
-- Original database records were not modified.
-- Final sample rerun validation is pending.