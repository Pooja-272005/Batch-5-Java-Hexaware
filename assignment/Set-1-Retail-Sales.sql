# SET 1: RETAIL SALES REPORTING

CREATE DATABASE AssignmentDb;
USE AssignmentDb;

CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    city VARCHAR(50)
);

CREATE TABLE Categories (
    category_id INT PRIMARY KEY,
    category_name VARCHAR(50)
);

CREATE TABLE Products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category_id INT,
    FOREIGN KEY (category_id) REFERENCES Categories(category_id)
);

CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

CREATE TABLE Order_Items (
    item_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    unit_price DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);

CREATE TABLE Payments (
    payment_id INT PRIMARY KEY,
    order_id INT,
    amount DECIMAL(10,2),
    payment_status VARCHAR(20),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id)
);

SHOW TABLES;


INSERT INTO Customers VALUES
(1, 'Arun', 'Kumar', 'Chennai'),
(2, 'Priya', 'Sharma', 'Bangalore'),
(3, 'Rahul', 'Verma', 'Chennai'),
(4, 'Sneha', 'Reddy', 'Mumbai'),
(5, 'Vikram', 'Singh', 'Bangalore'),
(6, 'Divya', 'Nair', 'Mumbai'),
(7, 'Karthik', 'Rajan', 'Chennai'),
(8, 'Meera', 'Iyer', 'Hyderabad');

INSERT INTO Categories VALUES
(1, 'Electronics'),
(2, 'Clothing'),
(3, 'Books');

INSERT INTO Products VALUES
(101, 'Laptop', 1),
(102, 'Mobile', 1),
(103, 'Headphones', 1),
(104, 'T-Shirt', 2),
(105, 'Jeans', 2),
(106, 'SQL Book', 3),
(107, 'Python Book', 3);

INSERT INTO Orders VALUES
(1001, 1, '2026-01-05'),
(1002, 1, '2026-01-10'),
(1003, 1, '2026-02-15'),
(1004, 1, '2026-02-20'),
(1005, 2, '2026-01-12'),
(1006, 2, '2026-03-05'),
(1007, 3, '2026-02-10'),
(1008, 3, '2026-03-15'),
(1009, 4, '2026-03-20'),
(1010, 5, '2026-04-05'),
(1011, 6, '2026-04-10'),
(1012, 7, '2026-04-15');

INSERT INTO Order_Items VALUES
(1, 1001, 101, 1, 50000),
(2, 1001, 103, 2, 2000),
(3, 1002, 102, 1, 20000),
(4, 1002, 104, 3, 800),
(5, 1003, 101, 1, 50000),
(6, 1003, 106, 2, 500),
(7, 1004, 105, 2, 1500),
(8, 1005, 102, 2, 20000),
(9, 1005, 107, 1, 600),
(10, 1006, 103, 1, 2000),
(11, 1007, 104, 2, 800),
(12, 1007, 106, 3, 500),
(13, 1008, 101, 1, 50000),
(14, 1009, 105, 2, 1500),
(15, 1010, 107, 2, 600),
(16, 1011, 102, 1, 20000),
(17, 1012, 103, 3, 2000);

INSERT INTO Payments VALUES
(1, 1001, 54000, 'SUCCESS'),
(2, 1002, 22400, 'SUCCESS'),
(3, 1003, 51000, 'SUCCESS'),
(4, 1005, 40600, 'SUCCESS'),
(5, 1006, 2000, 'PENDING'),
(6, 1007, 3100, 'SUCCESS'),
(7, 1008, 50000, 'SUCCESS'),
(8, 1010, 1200, 'SUCCESS'),
(9, 1011, 20000, 'SUCCESS');


SELECT * FROM Customers;
SELECT * FROM Categories;
SELECT * FROM Products;
SELECT * FROM Orders;
SELECT * FROM Order_Items;
SELECT * FROM Payments;

-- 1: Top 5 Products by Revenue

select
    p.product_name,
    SUM(oi.quantity * oi.unit_price) AS total
FROM Products p
JOIN Order_Items oi
    ON p.product_id = oi.product_id
GROUP BY p.product_id, p.product_name
ORDER BY total DESC
LIMIT 5;


-- 2: Month-wise Sales

select
    MONTH(o.order_date) AS month,
    SUM(oi.quantity * oi.unit_price) AS sales
FROM Orders o
JOIN Order_Items oi
    ON o.order_id = oi.order_id
GROUP BY MONTH(o.order_date)
ORDER BY MONTH(o.order_date);


--  3: Customers with More Than Three Orders

select
    CONCAT(c.first_name, ' ', c.last_name) AS customerName,
    COUNT(o.order_id) AS total_orders
FROM Customers c
JOIN Orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name
HAVING COUNT(o.order_id) > 3;


-- 4: Average Basket Value per City

select
    city,
    AVG(bucket_value) AS avg_bucket
FROM (
    SELECT
        o.order_id,
        c.city AS city,
        SUM(oi.quantity * oi.unit_price) AS bucket_value
    FROM Customers c
    JOIN Orders o
        ON c.customer_id = o.customer_id
    JOIN Order_Items oi
        ON o.order_id = oi.order_id
    GROUP BY c.city, o.order_id
) AS order_summary
GROUP BY city;


--  5: Orders Without Payment

select
    o.order_id
FROM Orders o
LEFT JOIN Payments p
    ON o.order_id = p.order_id
WHERE p.order_id IS NULL;


--  6: Customers with No Orders

select
    c.customer_id,
    c.first_name
FROM Customers c
LEFT JOIN Orders o
    ON c.customer_id = o.customer_id
WHERE o.customer_id IS NULL;


-- 7: Product Category Revenue

select
    c.category_name,
    SUM(oi.quantity * oi.unit_price) AS revenue
FROM Categories c
JOIN Products p
    ON c.category_id = p.category_id
JOIN Order_Items oi
    ON p.product_id = oi.product_id
GROUP BY c.category_name, c.category_id;


-- 8: Day with the Highest Sales

select
    o.order_date,
    SUM(oi.quantity * oi.unit_price) AS total_sales
FROM Orders o
JOIN Order_Items oi
    ON o.order_id = oi.order_id
GROUP BY o.order_date
ORDER BY total_sales DESC
LIMIT 1;



-- UPPER()

SELECT
    UPPER(first_name) AS name
FROM Customers;


-- CONCAT()

SELECT
    CONCAT(first_name, ' ', last_name) AS fullname
FROM Customers;


-- DATEDIFF()

SELECT
    order_id,
    DATEDIFF(CURDATE(), order_date) AS Difference
FROM Orders;


-- DATE_FORMAT()

SELECT
    DATE_FORMAT(order_date, '%m-%d-%Y') AS Date
FROM Orders;



-- ROUND()

SELECT
    ROUND(85.678, 2) AS result;


SELECT
    COUNT(*) AS total_orders,
    COUNT(p.payment_id) AS payment_count,
    SUM(p.amount) AS total_payment,
    AVG(p.amount) AS average_payment
FROM Orders o
LEFT JOIN Payments p
    ON o.order_id = p.order_id;



SELECT
    order_id,
    MONTH(order_date) AS date
FROM Orders
WHERE MONTH(order_date) = 1;


SELECT
    customer_id,
    COUNT(order_id) AS total_orders
FROM Orders
GROUP BY customer_id
HAVING COUNT(order_id) > 3;