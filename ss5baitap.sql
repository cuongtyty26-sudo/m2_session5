CREATE DATABASE ss5_baitap;

USE ss5_baitap;


-- session5_bai1  --

CREATE TABLE students (
    student_id VARCHAR(10) PRIMARY KEY,
    full_name VARCHAR(100),
    birth_year INT,
    gender VARCHAR(10),
    score DECIMAL(4,2)
);

INSERT INTO students
VALUES
('SV001','Nguyen Van An',2003,'Nam',8.25),
('SV002','Tran Thi Hoa',2004,'Nu',7.68),
('SV003','Le Minh Anh',2002,'Nam',9.15),
('SV004','Pham Ngoc Lan',2005,'Nu',6.89),
('SV005','Do Tuan Kiet',2003,'Nam',8.97);

-- 1. Họ tên viết hoa
SELECT
    student_id,
    UPPER(full_name) AS ten_da_viet_hoa
FROM students;

-- 2. Tính tuổi
SELECT
    full_name,
    YEAR(CURDATE()) - birth_year AS age
FROM students;

-- 3. Làm tròn điểm 1 chữ số thập phân
SELECT
    full_name,
    ROUND(score,1) AS lam_tron_diem
FROM students;

-- 4,5,6. Thống kê
SELECT
    COUNT(*) AS total_students,
    MAX(score) AS highest_score,
    MIN(score) AS lowest_score
FROM students;



-- session5_bai2  --

CREATE TABLE employees (
    emp_id VARCHAR(10) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    department VARCHAR(50),
    salary DECIMAL(12,2)
);

INSERT INTO employees (emp_id, full_name, department, salary)
VALUES
('E001', 'Nguyen Van A', 'IT', 15000000),
('E002', 'Tran Thi B', 'IT', 18000000),
('E003', 'Le Van C', 'IT', 12000000),
('E004', 'Pham Thi D', 'IT', 14000000),
('E005', 'Hoang Van E', 'HR', 10000000),
('E006', 'Vo Thi F', 'HR', 11000000),
('E007', 'Dang Van G', 'HR', 13000000),
('E008', 'Bui Thi H', 'Sales', 20000000),
('E009', 'Nguyen Van I', 'Sales', 18000000);

-- Thống kê số nhân viên theo phòng ban
SELECT department, COUNT(*) AS total_employees
FROM employees
GROUP BY department;

-- Lương trung bình theo phòng ban
SELECT department, AVG(salary) AS avg_salary
FROM employees
GROUP BY department;

-- Phòng ban có trên 3 nhân viên
SELECT department, COUNT(*) AS total_employees
FROM employees
GROUP BY department
HAVING COUNT(*) > 3;

-- Phòng ban có lương trung bình trên 12 triệu
SELECT department, AVG(salary) AS avg_salary
FROM employees
GROUP BY department
HAVING AVG(salary) > 12000000;


-- session5_bai3  --

CREATE TABLE products (
    product_id VARCHAR(10) PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50),
    price INT
);

INSERT INTO products
(product_id, product_name, category, price)
VALUES
('P001','Dell Inspiron','Laptop',15000000),
('P002','MacBook Air','Laptop',28000000),
('P003','HP Pavilion','Laptop',22000000),
('P004','Samsung Galaxy S24','Phone',18000000),
('P005','iPhone 15','Phone',25000000),
('P006','iPad Air','Tablet',16000000),
('P007','Samsung Tab S9','Tablet',21000000);

-- 1. Sản phẩm có giá lớn hơn giá trung bình
SELECT *
FROM products
WHERE price >
(
    SELECT AVG(price)
    FROM products
);

-- 2. Sản phẩm có giá cao nhất trong từng loại
SELECT *
FROM products p1
WHERE price =
(
    SELECT MAX(price)
    FROM products p2
    WHERE p1.category = p2.category
);

-- 3. Sản phẩm thuộc loại có ít nhất một SP giá > 20 triệu
SELECT *
FROM products
WHERE category IN
(
    SELECT DISTINCT category
    FROM products
    WHERE price > 20000000
);
-- distinct loại bỏ category trùng lặp (vd 2 latop mac và HP thì chỉ để lại 1 loại là laptop thôi)





-- session5_bai4  --
CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100)
);

CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    order_date DATE,
    customer_id INT,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

CREATE TABLE Order_items (
    order_id INT,
    product_name VARCHAR(100),
    quantity INT,
    price DECIMAL(15,2),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id)
);

INSERT INTO Customers
VALUES
(1,'Nguyen Van A'),
(2,'Tran Thi B');

INSERT INTO Orders
VALUES
(101,'2026-06-20',1),
(102,'2026-06-21',2);

INSERT INTO Order_items
VALUES
(101,'iPhone 16',1,25000000),
(101,'AirPods Pro',2,6000000),
(102,'Laptop Dell',1,18000000),
(102,'Mouse Logitech',1,500000);

-- hiển thị mã đơn, ngày đặt và tên khách
SELECT
    o.order_id,
    o.order_date,
    c.customer_name
FROM Orders o
JOIN Customers c
    ON o.customer_id = c.customer_id;

-- hiển thị danh sách sản phẩm trong mỗi đơn hàng
SELECT
    o.order_id,
    oi.product_name,
    oi.quantity,
    oi.price
FROM Orders o
JOIN Order_items oi
    ON o.order_id = oi.order_id;

-- tính tổng tiền mỗi đơn hàng
SELECT
    order_id,
    SUM(quantity * price) AS total_amount
FROM Order_items
GROUP BY order_id;

-- hiển thị các đơn hàng có tổng tiền lớn hơn 10tr
SELECT
    order_id,
    SUM(quantity * price) AS total_amount
FROM Order_items
GROUP BY order_id
HAVING SUM(quantity * price) > 10000000;



-- session5_bai5  --
CREATE TABLE scores (
    student_id VARCHAR(10),
    subject VARCHAR(50),
    score DECIMAL(4,2)
);

INSERT INTO scores
VALUES
('SV001','Math',8),
('SV001','English',7),
('SV001','Physics',9),

('SV002','Math',6),
('SV002','English',7),
('SV002','Physics',5),

('SV003','Math',9),
('SV003','English',8),
('SV003','Physics',10),

('SV004','Math',7),
('SV004','English',8),
('SV004','Physics',7);

-- tính điểm trung bình mỗi sv
SELECT
    student_id,
    AVG(score) AS avg_score
FROM scores
GROUP BY student_id;

-- chỉ hiện sinh viên có điểm trung bình >=7
SELECT
    student_id,
    AVG(score) AS avg_score
FROM scores
GROUP BY student_id
HAVING AVG(score) >= 7;

-- hiển thị sinh viên có điểm tb cao nhất

SELECT
    student_id,
    AVG(score) AS avg_score
FROM scores
GROUP BY student_id
HAVING AVG(score) =
(
    SELECT MAX(avg_score)
    FROM
    (
        SELECT
            student_id,
            AVG(score) avg_score
        FROM scores
        GROUP BY student_id
    ) t
);



-- session5_bai6  --
CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL
);

CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    order_date DATE NOT NULL,
    customer_id INT,
    FOREIGN KEY (customer_id)
        REFERENCES Customers(customer_id)
);

CREATE TABLE Order_items (
    order_id INT,
    product_name VARCHAR(100),
    quantity INT,
    price DECIMAL(15,2),

    FOREIGN KEY (order_id)
        REFERENCES Orders(order_id)
);

INSERT INTO Customers
(customer_id, customer_name)
VALUES
(1, 'Nguyen Van A'),
(2, 'Tran Thi B'),
(3, 'Le Van C');

INSERT INTO Orders
(order_id, order_date, customer_id)
VALUES
(101, '2026-06-01', 1),
(102, '2026-06-05', 1),
(103, '2026-06-10', 2),
(104, '2026-06-15', 3);

INSERT INTO Order_items
(order_id, product_name, quantity, price)
VALUES
(101, 'iPhone 16', 1, 25000000),
(101, 'AirPods Pro', 2, 5000000),
(102, 'Apple Watch', 1, 12000000),
(103, 'Laptop Dell', 1, 18000000),
(104, 'Keyboard Logitech', 2, 1000000);


-- hiển thị mã đơn, tên khách, tổng tiền
SELECT
    o.order_id,
    c.customer_name,
    SUM(oi.quantity * oi.price) AS total_amount
FROM Customers c
JOIN Orders o
    ON c.customer_id = o.customer_id
JOIN Order_items oi
    ON o.order_id = oi.order_id
GROUP BY
    o.order_id,
    c.customer_name;


-- tính tổng doanh thu mỗi khách hàng
SELECT
    c.customer_id,
    c.customer_name,
    SUM(oi.quantity * oi.price) AS revenue
FROM Customers c
JOIN Orders o
    ON c.customer_id = o.customer_id
JOIN Order_items oi
    ON o.order_id = oi.order_id
GROUP BY
    c.customer_id,
    c.customer_name;

-- chỉ hiện khách hàng có doanh thu > 20 triệu
SELECT
    c.customer_id,
    c.customer_name,
    SUM(oi.quantity * oi.price) AS revenue
FROM Customers c
JOIN Orders o
    ON c.customer_id = o.customer_id
JOIN Order_items oi
    ON o.order_id = oi.order_id
GROUP BY
    c.customer_id,
    c.customer_name
HAVING SUM(oi.quantity * oi.price) > 20000000;

-- hiên thị khách có doanh thu cao nhất
WITH customer_revenue AS
(
    SELECT
        c.customer_id,
        c.customer_name,
        SUM(oi.quantity * oi.price) AS revenue
    FROM Customers c
    JOIN Orders o
        ON c.customer_id = o.customer_id
    JOIN Order_items oi
        ON o.order_id = oi.order_id
    GROUP BY
        c.customer_id,
        c.customer_name
)

SELECT *
FROM customer_revenue
WHERE revenue =
(
    SELECT MAX(revenue)
    FROM customer_revenue
);
