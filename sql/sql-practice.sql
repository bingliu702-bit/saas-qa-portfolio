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