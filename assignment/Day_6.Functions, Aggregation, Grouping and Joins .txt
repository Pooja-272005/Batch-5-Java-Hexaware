//set 1:Retail Sales Reporting

create database AssignmentDb;
use AssignmentDb;
create table Customers (
    customer_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    city VARCHAR(50)
);

create table Categories (
    category_id INT PRIMARY KEY,
    category_name VARCHAR(50)
);
create table Products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category_id INT,
    FOREIGN KEY (category_id) REFERENCES Categories(category_id)
);

create table Orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

create table Order_Items (
    item_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    unit_price DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);

create table Payments (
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

select p.product_name ,sum(oi.quantity*oi.unit_price) as total from products p join Order_Items oi on(p.product_id=oi.product_id) group by p.product_id,p.product_name order by sum(oi.quantity*oi.unit_price)desc limit 5;

select month(o.order_date) as month,sum(oi.quantity * oi.unit_price) as sales from orders o join Order_items oi on (o.order_id=oi.order_id)group by month(o.order_date) order by month(o.order_date);

select concat(c.first_name,c.last_name) as customerName ,count(o.order_id) from Customers c join Orders o on(c.customer_id=o.customer_id) group by c.customer_id having count(o.order_id) > 3;

select city as city ,Avg(bucket_value) as avg_bucket from
(select o.order_id,c.city as city,sum(oi.quantity*oi.unit_price)  as bucket_value 
from Customers c join Orders o on(c.customer_id=o.customer_id) 
join Order_Items oi on(o.order_id=oi.order_id)
group by c.city,o.order_id)AS order_summary
group by city;

select o.order_id from Orders o left join Payments p 
on(o.order_id=p.order_id) where p.order_id is null;

select c.customer_id,c.first_name from Customers c left join Orders o
 on(c.customer_id=o.customer_id) where o.customer_id is null;
 
 select c.category_name ,sum(oi.quantity*oi.unit_price) as revenue from Categories c join Products p on(c.category_id=p.category_id)
 join Order_Items oi on(p.product_id=oi.product_id) group by c.category_name,c.category_id;
 
 -- upper-- 
 select upper(first_name)  as name from Customers;
 
 -- concat
 select concat(first_name,' ',last_name) as fullname from Customers;
 
 -- DATEDIFF 
 select order_id,datediff(curdate(),order_date) as Difference from Orders;
 
 -- dateFormat
 select date_format(order_date,'%m-%d-%Y') as Date from Orders;
 
 -- round
 select ROUND(85.678, 2) AS result;
 
 -- COUNT(*), COUNT(column), SUM and AVG
 
select
    COUNT(*) AS total_orders,
    COUNT(p.payment_id) AS payment_count,
    SUM(p.amount) AS total_payment,
    AVG(p.amount) AS average_payment
from Orders o
LEFT JOIN Payments p
ON o.order_id = p.order_id;

-- where 
select order_id,month(order_date)  as date from Orders where month(order_date)=1;

-- group by
select
    customer_id,
    COUNT(order_id) AS total_orders
FROM Orders
GROUP BY customer_id
HAVING COUNT(order_id) > 3;

-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

//Set 2 – Insurance Policy Reporting


create database AssignmentDb;
use AssignmentDb;
CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    dob DATE
);

CREATE TABLE Products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(50)
);

CREATE TABLE Agents (
    agent_id INT PRIMARY KEY,
    agent_name VARCHAR(100)
);

CREATE TABLE Policies (
    policy_id INT PRIMARY KEY,
    policy_number VARCHAR(30) UNIQUE,
    customer_id INT,
    product_id INT,
    agent_id INT,
    issue_date DATE,
    expiry_date DATE,
    status VARCHAR(20),
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id),
    FOREIGN KEY (agent_id) REFERENCES Agents(agent_id)
);

CREATE TABLE Premiums (
    premium_id INT PRIMARY KEY,
    policy_id INT,
    premium_amount DECIMAL(10,2),
    payment_date DATE,
    FOREIGN KEY (policy_id) REFERENCES Policies(policy_id)
);

CREATE TABLE Claims (
    claim_id INT PRIMARY KEY,
    policy_id INT,
    claim_amount DECIMAL(10,2),
    claim_date DATE,
    FOREIGN KEY (policy_id) REFERENCES Policies(policy_id)
);

INSERT INTO Customers VALUES
(1, 'Arun', 'Kumar', '1995-05-10'),
(2, 'Priya', 'Sharma', '1988-08-15'),
(3, 'Rahul', 'Verma', '2000-02-20'),
(4, 'Sneha', 'Reddy', '1975-11-12'),
(5, 'Vikram', 'Singh', '1992-04-25'),
(6, 'Divya', 'Nair', '1968-09-05');

INSERT INTO Products VALUES
(1, 'Health Insurance'),
(2, 'Life Insurance'),
(3, 'Vehicle Insurance');

INSERT INTO Agents VALUES
(101, 'Karthik'),
(102, 'Meena'),
(103, 'Suresh'),
(104, 'Anitha');

INSERT INTO Policies VALUES
(1001, 'POL100001', 1, 1, 101, DATE_SUB(CURDATE(), INTERVAL 5 MONTH), DATE_ADD(CURDATE(), INTERVAL 10 DAY), 'Active'),
(1002, 'POL100002', 1, 2, 102, DATE_SUB(CURDATE(), INTERVAL 4 MONTH), DATE_ADD(CURDATE(), INTERVAL 20 DAY), 'Active'),
(1003, 'POL100003', 2, 1, 101, DATE_SUB(CURDATE(), INTERVAL 3 MONTH), DATE_ADD(CURDATE(), INTERVAL 60 DAY), 'Active'),
(1004, 'POL100004', 3, 3, 103, DATE_SUB(CURDATE(), INTERVAL 2 MONTH), DATE_ADD(CURDATE(), INTERVAL 5 DAY), 'Active'),
(1005, 'POL100005', 4, 2, 104, DATE_SUB(CURDATE(), INTERVAL 1 MONTH), DATE_ADD(CURDATE(), INTERVAL 100 DAY), 'Expired'),
(1006, 'POL100006', 5, 1, 102, CURDATE(), DATE_ADD(CURDATE(), INTERVAL 15 DAY), 'Active'),
(1007, 'POL100007', 6, 3, 103, CURDATE(), DATE_ADD(CURDATE(), INTERVAL 200 DAY), 'Active'),
(1008, 'POL100008', 2, 2, 104, CURDATE(), DATE_ADD(CURDATE(), INTERVAL 25 DAY), 'Active');

INSERT INTO Premiums VALUES
(1, 1001, 12000, CURDATE()),
(2, 1002, 15000, CURDATE()),
(3, 1003, 10000, CURDATE()),
(4, 1004, 8000, CURDATE()),
(5, 1005, 20000, CURDATE()),
(6, 1006, 14000, CURDATE()),
(7, 1007, 9000, CURDATE()),
(8, 1008, 18000, CURDATE());

INSERT INTO Claims VALUES
(1, 1001, 10000, CURDATE()),
(2, 1002, 10000, CURDATE()),
(3, 1003, 9000, CURDATE()),
(4, 1004, 6000, CURDATE()),
(5, 1006, 5000, CURDATE()),
(6, 1007, 2000, CURDATE());

SELECT * FROM Customers;
SELECT * FROM Products;
SELECT * FROM Agents;
SELECT * FROM Policies;
SELECT * FROM Premiums;
SELECT * FROM Claims;


select * from Policies 
where expiry_date between curdate() and date_add(curdate(),interval 30 day);

select p.product_name as product_name ,sum(Pr.premium_amount)as premium from Products p
 join Policies po on(p.product_id=po.product_id) join Premiums pr on(po.policy_id=pr.policy_id) group by p.product_name;
 
 select concat(c.first_name,' ',c.last_name) as name ,p.status as st, COUNT(p.policy_id) AS total_active_policies
 from Customers c join Policies p on(c.customer_id=p.customer_id) where p.status='Active' 
 group by c.customer_id,concat(c.first_name,' ',c.last_name) having COUNT(p.policy_id)>1 ;

SELECT
    p.product_id,
    p.product_name,
    SUM(pr.premium_amount) AS total_premium,
    SUM(c.claim_amount) AS total_claim,
    (SUM(c.claim_amount) / SUM(pr.premium_amount)) * 100
        AS claim_ratio
FROM Products p
JOIN Policies po
    ON p.product_id = po.product_id
JOIN Premiums pr
    ON po.policy_id = pr.policy_id
left join Claims c
    ON po.policy_id = c.policy_id
GROUP BY p.product_id, p.product_name;


SELECT
    po.policy_id,
    po.policy_number,
    po.status
FROM Policies po
LEFT JOIN Claims c ON po.policy_id = c.policy_id
WHERE c.claim_id IS NULL;


SELECT
    CASE
        WHEN TIMESTAMPDIFF(YEAR, c.dob, CURDATE()) < 30
            THEN 'Under 30'
        WHEN TIMESTAMPDIFF(YEAR, c.dob, CURDATE()) BETWEEN 30 AND 44
            THEN '30-44'
        WHEN TIMESTAMPDIFF(YEAR, c.dob, CURDATE()) BETWEEN 45 AND 59
            THEN '45-59'
        ELSE '60+'
    END AS age_band,
    ROUND(AVG(pr.premium_amount), 2) AS average_premium
FROM Customers c
JOIN Policies p
    ON c.customer_id = p.customer_id
JOIN Premiums pr
    ON p.policy_id = pr.policy_id
GROUP BY age_band;




select c.first_name,p.policy_id from customers c join polices p
on(c.customer_id=p.customer_id);

select p.product_name,po.policy_id,pr.premium_amount from products p
join policies po on (p.product_id=po.product_id)
join premiums pr on(po.policy_id=pr.policy_id) ;

-- monthly new policies 
SELECT
    YEAR(issue_date) AS policy_year,
    MONTH(issue_date) AS policy_month,
    COUNT(policy_id) AS total_new_policies
FROM Policies
GROUP BY YEAR(issue_date), MONTH(issue_date)
ORDER BY policy_year, policy_month;
-- top-5 agents by premium
SELECT
    a.agent_id,
    a.agent_name,
    SUM(pr.premium_amount) AS total_premium
FROM Agents a
JOIN Policies po
    ON a.agent_id = po.agent_id
JOIN Premiums pr
    ON po.policy_id = pr.policy_id
GROUP BY a.agent_id, a.agent_name
ORDER BY total_premium DESC
LIMIT 5;

-- dateadd,datediff,case,
select concat(first_name,' ',last_name) as full_name from Customers;

select date_add(curdate(), interval 25 year);

select datediff(curdate(),'2020-02-11');

select first_name,timestampdiff(year,dob,curdate()) as age,
case 
  when timestampdiff(year,dob,curdate()) < 25
    then'below 25'
  when timestampdiff(year,dob,curdate()) between 25 and 40
    then '25-40'
when timestampdiff(year,dob,curdate()) between 41 and 60
   then '41-60'
else 'above 60'
end as age_band
FROM Customers;

select policy_id,policy_number ,concat(substring(policy_number,1,3),'*****') as  masked_policy_number from Policies;

-- Use GROUP BY with HAVING to find products whose claim ratio is above 60 percent.
SELECT
    p.product_id,
    p.product_name,
    SUM(pr.premium_amount) AS total_premium,
    SUM(c.claim_amount) AS total_claim,
    ROUND(
        (SUM(c.claim_amount) / SUM(pr.premium_amount)) * 100,
        2
    ) AS claim_ratio
FROM Products p
JOIN Policies po
    ON p.product_id = po.product_id
JOIN Premiums pr
    ON po.policy_id = pr.policy_id
left JOIN Claims c
    ON po.policy_id = c.policy_id
GROUP BY p.product_id, p.product_name
HAVING
    (SUM(c.claim_amount) / SUM(pr.premium_amount)) * 100 > 60;
    
-- inner join

SELECT
    c.customer_id,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    p.policy_id,
    p.status
FROM Customers c
INNER JOIN Policies p
    ON c.customer_id = p.customer_id;
    
-- left join
SELECT
    pr.product_id,
    pr.product_name,
    po.policy_id
FROM Products pr
LEFT JOIN Policies po
    ON pr.product_id = po.product_id;

-- cross join
SELECT
    p.product_name,
    a.agent_name
FROM Products p
CROSS JOIN Agents a;

------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

//Set 3 – Telecom Usage and Billing

create database AssignmentDb;
use AssignmentDb;
-- 1
CREATE TABLE Circles (
    circle_id INT PRIMARY KEY,
    circle_name VARCHAR(50)
);
-- 2
CREATE TABLE Plans (
    plan_id INT PRIMARY KEY,
    plan_name VARCHAR(100),
    monthly_rent DECIMAL(10,2),
    data_limit_mb INT
);
-- 3
CREATE TABLE Subscribers (
    subscriber_id INT PRIMARY KEY,
    subscriber_name VARCHAR(100),
    phone_number VARCHAR(15),
    circle_id INT,
    plan_id INT,
    join_date DATE,
    FOREIGN KEY (circle_id) REFERENCES Circles(circle_id),
    FOREIGN KEY (plan_id) REFERENCES Plans(plan_id)
);

-- 4
CREATE TABLE Call_Records (
    record_id INT PRIMARY KEY,
    subscriber_id INT,
    call_minutes DECIMAL(10,2),
    data_used_mb DECIMAL(10,2),
    usage_date DATE,
    FOREIGN KEY (subscriber_id) REFERENCES Subscribers(subscriber_id)
);

-- 5
CREATE TABLE Invoices (
    invoice_id INT PRIMARY KEY,
    invoice_number VARCHAR(30) UNIQUE,
    subscriber_id INT,
    plan_id INT,
    invoice_date DATE,
    due_date DATE,
    payment_date DATE,
    amount DECIMAL(10,2),
    status VARCHAR(20),
    FOREIGN KEY (subscriber_id) REFERENCES Subscribers(subscriber_id),
    FOREIGN KEY (plan_id) REFERENCES Plans(plan_id)
);

-- insert values-- 
INSERT INTO Circles VALUES
(1, 'Chennai'),
(2, 'Coimbatore'),
(3, 'Bangalore');

INSERT INTO Plans VALUES
(101, 'Basic Plan', 199, 2048),
(102, 'Standard Plan', 399, 5120),
(103, 'Premium Plan', 599, 10240),
(104, 'Family Plan', 799, 15360);


INSERT INTO Subscribers VALUES
(1001, 'Arun', '9876543210', 1, 101, '2025-01-10'),
(1002, 'Priya', '9876543211', 1, 102, '2025-02-15'),
(1003, 'Rahul', '9876543212', 2, 103, '2025-03-20'),
(1004, 'Sneha', '9876543213', 2, 101, '2025-04-12'),
(1005, 'Vikram', '9876543214', 3, 104, '2025-05-18'),
(1006, 'Divya', '9876543215', 3, 102, '2025-06-22'),
(1007, 'Karthik', '9876543216', 1, 103, '2025-07-05'),
(1008, 'Meena', '9876543217', 2, 104, '2025-08-14');



INSERT INTO Call_Records VALUES
(1, 1001, 120, 1500, DATE_SUB(CURDATE(), INTERVAL 2 MONTH)),
(2, 1001, 90, 1800, DATE_SUB(CURDATE(), INTERVAL 1 MONTH)),
(3, 1001, 150, 1200, CURDATE()),

(4, 1002, 200, 2500, DATE_SUB(CURDATE(), INTERVAL 2 MONTH)),
(5, 1002, 180, 3000, DATE_SUB(CURDATE(), INTERVAL 1 MONTH)),
(6, 1002, 100, 1000, CURDATE()),

(7, 1003, 300, 4000, DATE_SUB(CURDATE(), INTERVAL 1 MONTH)),
(8, 1003, 250, 3500, CURDATE()),

(9, 1004, 80, 500, DATE_SUB(CURDATE(), INTERVAL 1 MONTH)),
(10, 1004, 100, 700, CURDATE()),

(11, 1005, 400, 8000, DATE_SUB(CURDATE(), INTERVAL 1 MONTH)),
(12, 1005, 350, 7000, CURDATE()),

(13, 1006, 150, 2000, DATE_SUB(CURDATE(), INTERVAL 1 MONTH)),
(14, 1006, 170, 2500, CURDATE()),

(15, 1007, 100, NULL, DATE_SUB(CURDATE(), INTERVAL 1 MONTH)),
(16, 1007, 120, 3000, CURDATE());

INSERT INTO Invoices VALUES
(1, 'INV2026001', 1001, 101,
 DATE_SUB(CURDATE(), INTERVAL 2 MONTH),
 DATE_SUB(CURDATE(), INTERVAL 45 DAY),
 DATE_SUB(CURDATE(), INTERVAL 40 DAY),
 199, 'Paid'),

(2, 'INV2026002', 1002, 102,
 DATE_SUB(CURDATE(), INTERVAL 2 MONTH),
 DATE_SUB(CURDATE(), INTERVAL 40 DAY),
 DATE_SUB(CURDATE(), INTERVAL 35 DAY),
 399, 'Paid'),

(3, 'INV2026003', 1003, 103,
 DATE_SUB(CURDATE(), INTERVAL 2 MONTH),
 DATE_SUB(CURDATE(), INTERVAL 35 DAY),
 NULL,
 599, 'Overdue'),

(4, 'INV2026004', 1004, 101,
 DATE_SUB(CURDATE(), INTERVAL 1 MONTH),
 DATE_SUB(CURDATE(), INTERVAL 25 DAY),
 DATE_SUB(CURDATE(), INTERVAL 20 DAY),
 199, 'Paid'),

(5, 'INV2026005', 1005, 104,
 DATE_SUB(CURDATE(), INTERVAL 1 MONTH),
 DATE_SUB(CURDATE(), INTERVAL 20 DAY),
 NULL,
 799, 'Overdue'),

(6, 'INV2026006', 1006, 102,
 DATE_SUB(CURDATE(), INTERVAL 1 MONTH),
 DATE_SUB(CURDATE(), INTERVAL 10 DAY),
 NULL,
 399, 'Pending'),

(7, 'INV2026007', 1007, 103,
 DATE_SUB(CURDATE(), INTERVAL 1 MONTH),
 DATE_SUB(CURDATE(), INTERVAL 5 DAY),
 DATE_SUB(CURDATE(), INTERVAL 3 DAY),
 599, 'Paid'),

(8, 'INV2026008', 1001, 101,
 CURDATE(),
 DATE_ADD(CURDATE(), INTERVAL 15 DAY),
 NULL,
 199, 'Pending'),

(9, 'INV2026009', 1002, 102,
 CURDATE(),
 DATE_ADD(CURDATE(), INTERVAL 20 DAY),
 NULL,
 399, 'Pending'),

(10, 'INV2026010', 1003, 103,
 CURDATE(),
 DATE_ADD(CURDATE(), INTERVAL 25 DAY),
 NULL,
 599, 'Pending');
 
 
 
 SELECT * FROM Circles;
SELECT * FROM Plans;
SELECT * FROM Subscribers;
SELECT * FROM Call_Records;
SELECT * FROM Invoices;

-- 1.Find total call minutes per plan.
select p.plan_id,p.plan_name,sum(cl.call_minutes) as total from plans p join subscribers s on(p.plan_id=s.plan_id)
  join call_records cl on(cl.subscriber_id=s.subscriber_id) group by p.plan_id,p.plan_name;
  
  -- 2.Find subscribers exceeding their data limit.
  select p.plan_id,p.data_limit_mb,s.subscriber_name ,sum(cl.data_used_mb) as totalusage from plans p join subscribers s on(p.plan_id=s.plan_id)
 join call_Records cl on(cl.subscriber_id=s.subscriber_id) group by  p.plan_id,
    p.data_limit_mb,s.subscriber_id,s.subscriber_name having p.data_limit_mb < sum(cl.data_used_mb);
-- 3.Find month-wise revenue.
select year(invoice_date) as year,month(invoice_date) as month ,sum(amount) as revenue
 from Invoices group by month(invoice_date),year(invoice_date);
 
-- 4.Find invoices overdue by more than 15 days
 select invoice_id,due_date,datediff(curdate(),due_date)as overdue_date from invoices
 where datediff(curdate(),due_date)>15 and payment_date is null;
 
 -- 5.Find subscribers with no usage
 select s.subscriber_id,s.subscriber_name from subscribers s left join call_records cl on(s.subscriber_id=cl.subscriber_id) 
where cl.record_id is null;

-- 6.Calculate ARPU (Average Revenue Per User) by circle
select c. circle_name , sum( i.amount)/count(distinct s.subscriber_id) as ARPU from circles c join subscribers s on(c.circle_id=s.circle_id)
join invoices i on(s.subscriber_id = i.subscriber_id)group by c.circle_id,c.circle_name;

-- 7.Find plan popularity based on subscriber count.
select p.plan_id,p.plan_name,count(p.plan_id) as count from plans p join subscribers s 
on(p.plan_id=s.plan_id) group by p.plan_id,p.plan_name order by count(p.plan_id) desc limit 1;

-- 8.Find the top 10 data consumers
select subscriber_id ,sum(data_used_mb) as datausage from Call_Records 
group by subscriber_id order by sum(data_used_mb) desc limit 10;

-- 9.format invoice numbers 
select  concat(substring(invoice_number,1,3),'-',
substring(invoice_number,4,4),'-',
substring(invoice_number,8,3)) as formated_invoice_number from invoices;
-- 10.calculate the due-date status.
 select
    invoice_id,
    case
      when payment_date IS NOT NULL THEN 'Paid'
    when  payment_date IS NULL AND due_date < CURDATE() THEN 'Overdue'
    else 'Pending'
    END AS due_date_status
FROM Invoices;

-- 11.Without IFNULL / COALESCE
select s.subscriber_id,s.subscriber_name ,sum(cl.data_used_mb) as total_usage,avg(cl.data_used_mb)as average_usage from subscribers s left join 
Call_records cl on s.subscriber_id=cl.subscriber_id group by 
s.subscriber_id,s.subscriber_name;

-- 12.With IFNULL 

select s.subscriber_id,s.subscriber_name ,ifnull(sum(cl.data_used_mb),0) as total_usage,
ifnull(avg(cl.data_used_mb),0) as average_usage from subscribers s left join 
Call_records cl on s.subscriber_id=cl.subscriber_id group by 
s.subscriber_id,s.subscriber_name;

-- 13.Create a query that uses a join with GROUP BY and an aggregate to show revenue per plan and circle.
SELECT
    p.plan_name,
    c.circle_name,
    SUM(i.amount) AS total_revenue
FROM Plans p
JOIN Subscribers s
    ON p.plan_id = s.plan_id
JOIN Invoices i
    ON s.subscriber_id = i.subscriber_id
JOIN Circles c
    ON s.circle_id = c.circle_id
GROUP BY
    p.plan_id,
    p.plan_name,
    c.circle_id,
    c.circle_name
ORDER BY total_revenue DESC;





