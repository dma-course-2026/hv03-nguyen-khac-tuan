-- File: homework.sql
-- Điều kiện bắt đầu: đã kết nối database dma_course bằng user dma và đã chạy 03-homework-input.sql
-- để có bảng nguồn w15_input.account_export (5 dòng từ A101 đến A105).

-- ===== 1. KIỂM TRA KẾT NỐI VÀ DỮ LIỆU ĐẦU VÀO =====
SELECT current_database() AS database_name, current_user AS user_name;

SELECT account_id, account_type, customer_id, customer_name, branch_id, branch_name
FROM w15_input.account_export
ORDER BY account_id ASC;

-- ===== 2. TẠO SCHEMA VÀ 3 BẢNG THEO THIẾT KẾ =====
CREATE SCHEMA w15_homework;

-- Bảng chi nhánh: mỗi dòng đại diện cho một chi nhánh
CREATE TABLE w15_homework.branches (
    branch_id VARCHAR(10) PRIMARY KEY,
    branch_name VARCHAR(100) NOT NULL
);

-- Bảng khách hàng: mỗi dòng đại diện cho một khách hàng, thuộc đúng một chi nhánh
CREATE TABLE w15_homework.customers (
    customer_id VARCHAR(10) PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    branch_id VARCHAR(10) NOT NULL REFERENCES w15_homework.branches (branch_id)
);

-- Bảng tài khoản: mỗi dòng đại diện cho một tài khoản, thuộc đúng một khách hàng
CREATE TABLE w15_homework.accounts (
    account_id VARCHAR(10) PRIMARY KEY,
    account_type VARCHAR(50) NOT NULL,
    customer_id VARCHAR(10) NOT NULL REFERENCES w15_homework.customers (customer_id)
);

-- ===== 3. NẠP DỮ LIỆU BAN ĐẦU TỪ w15_input.account_export =====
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

-- Kiểm tra lại từng bảng sau khi nạp
SELECT branch_id, branch_name
FROM w15_homework.branches
ORDER BY branch_id ASC;

SELECT customer_id, customer_name, branch_id
FROM w15_homework.customers
ORDER BY customer_id ASC;

SELECT account_id, account_type, customer_id
FROM w15_homework.accounts
ORDER BY account_id ASC;

-- ===== 4. KIỂM CHỨNG BẰNG JOIN (Q1 - Q4) =====

-- Q1: Liệt kê mã khách, tên khách và tên chi nhánh quản lý (mỗi khách hàng 1 lần)
SELECT
    c.customer_id,
    c.customer_name,
    b.branch_name
FROM w15_homework.customers AS c
INNER JOIN w15_homework.branches AS b
    ON c.branch_id = b.branch_id
ORDER BY c.customer_id ASC;

-- Q2: Liệt kê mã tài khoản, loại tài khoản và tên chủ tài khoản
SELECT
    a.account_id,
    a.account_type,
    c.customer_name
FROM w15_homework.accounts AS a
INNER JOIN w15_homework.customers AS c
    ON a.customer_id = c.customer_id
ORDER BY a.account_id ASC;

-- Q3: Khôi phục đủ 6 cột theo đúng thứ tự bảng Excel ban đầu, sắp xếp theo mã tài khoản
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

-- Q4: Thêm khách hàng C04 tên Dung (chi nhánh B02, chưa mở tài khoản) ngay trước truy vấn Q4
INSERT INTO w15_homework.customers (customer_id, customer_name, branch_id)
VALUES ('C04', 'Dung', 'B02');

-- Liệt kê tất cả khách hàng cùng mã tài khoản và loại tài khoản nếu có
SELECT
    c.customer_id,
    c.customer_name,
    a.account_id,
    a.account_type
FROM w15_homework.customers AS c
LEFT JOIN w15_homework.accounts AS a
    ON c.customer_id = a.customer_id
ORDER BY c.customer_id ASC, a.account_id ASC;
