SELECT current_database() AS database_name, current_user AS user_name;

SELECT account_id, account_type, customer_id, customer_name, branch_id, branch_name
FROM w15_input.account_export
ORDER BY account_id ASC;

CREATE SCHEMA w15_homework;

CREATE TABLE w15_homework.branches (
    branch_id VARCHAR(10) PRIMARY KEY,
    branch_name VARCHAR(100) NOT NULL
);

CREATE TABLE w15_homework.customers (
    customer_id VARCHAR(10) PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    branch_id VARCHAR(10) NOT NULL REFERENCES w15_homework.branches (branch_id)
);

CREATE TABLE w15_homework.accounts (
    account_id VARCHAR(10) PRIMARY KEY,
    account_type VARCHAR(50) NOT NULL,
    customer_id VARCHAR(10) NOT NULL REFERENCES w15_homework.customers (customer_id)
);

INSERT INTO w15_homework.branches (branch_id, branch_name)
SELECT DISTINCT branch_id, branch_name
FROM w15_input.account_export
ORDER BY branch_id ASC;

INSERT INTO w15_homework.customers (customer_id, customer_name, branch_id)
SELECT DISTINCT customer_id, customer_name, branch_id
FROM w15_input.account_export
ORDER BY customer_id ASC;

INSERT INTO w15_homework.accounts (account_id, account_type, customer_id)
SELECT account_id, account_type, customer_id
FROM w15_input.account_export
ORDER BY account_id ASC;

SELECT branch_id, branch_name
FROM w15_homework.branches
ORDER BY branch_id ASC;

SELECT customer_id, customer_name, branch_id
FROM w15_homework.customers
ORDER BY customer_id ASC;

SELECT account_id, account_type, customer_id
FROM w15_homework.accounts
ORDER BY account_id ASC;

-- Q1
SELECT
    c.customer_id,
    c.customer_name,
    b.branch_name
FROM w15_homework.customers AS c
INNER JOIN w15_homework.branches AS b
    ON c.branch_id = b.branch_id
ORDER BY c.customer_id ASC;

-- Q2
SELECT
    a.account_id,
    a.account_type,
    c.customer_name
FROM w15_homework.accounts AS a
INNER JOIN w15_homework.customers AS c
    ON a.customer_id = c.customer_id
ORDER BY a.account_id ASC;

-- Q3
SELECT
    a.account_id,
    a.account_type,
    c.customer_id,
    c.customer_name,
    b.branch_id,
    b.branch_name
FROM w15_homework.accounts AS a
INNER JOIN w15_homework.customers AS c
    ON a.customer_id = c.customer_id
INNER JOIN w15_homework.branches AS b
    ON c.branch_id = b.branch_id
ORDER BY a.account_id ASC;

-- Q4
INSERT INTO w15_homework.customers (customer_id, customer_name, branch_id)
VALUES ('C04', 'Dung', 'B02');

SELECT
    c.customer_id,
    c.customer_name,
    a.account_id,
    a.account_type
FROM w15_homework.customers AS c
LEFT JOIN w15_homework.accounts AS a
    ON c.customer_id = a.customer_id
ORDER BY c.customer_id ASC, a.account_id ASC;
