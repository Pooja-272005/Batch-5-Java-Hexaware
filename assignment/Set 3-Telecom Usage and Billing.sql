
# Set 3 – Telecom Usage and Billing

create database AssignmentDb;
use AssignmentDb;

create table Circles (
    circle_id int primary key,
    circle_name varchar(50)
);

create table Plans (
    plan_id int primary key,
    plan_name varchar(100),
    monthly_rent decimal(10,2),
    data_limit_mb int
);

create table Subscribers (
    subscriber_id int primary key,
    subscriber_name varchar(100),
    phone_number varchar(15),
    circle_id int,
    plan_id int,
    join_date date,
    foreign key (circle_id) references Circles(circle_id),
    foreign key (plan_id) references Plans(plan_id)
);

create table Call_Records (
    record_id int primary key,
    subscriber_id int,
    call_minutes decimal(10,2),
    data_used_mb decimal(10,2),
    usage_date date,
    foreign key (subscriber_id) references Subscribers(subscriber_id)
);

create table Invoices (
    invoice_id int primary key,
    invoice_number varchar(30) unique,
    subscriber_id int,
    plan_id int,
    invoice_date date,
    due_date date,
    payment_date date,
    amount decimal(10,2),
    status varchar(20),
    foreign key (subscriber_id) references Subscribers(subscriber_id),
    foreign key (plan_id) references Plans(plan_id)
);



insert into Circles values
(1, 'Chennai'),
(2, 'Coimbatore'),
(3, 'Bangalore');

-- insert values into Plans

insert into Plans values
(101, 'Basic Plan', 199, 2048),
(102, 'Standard Plan', 399, 5120),
(103, 'Premium Plan', 599, 10240),
(104, 'Family Plan', 799, 15360);


insert into Subscribers values
(1001, 'Arun', '9876543210', 1, 101, '2025-01-10'),
(1002, 'Priya', '9876543211', 1, 102, '2025-02-15'),
(1003, 'Rahul', '9876543212', 2, 103, '2025-03-20'),
(1004, 'Sneha', '9876543213', 2, 101, '2025-04-12'),
(1005, 'Vikram', '9876543214', 3, 104, '2025-05-18'),
(1006, 'Divya', '9876543215', 3, 102, '2025-06-22'),
(1007, 'Karthik', '9876543216', 1, 103, '2025-07-05'),
(1008, 'Meena', '9876543217', 2, 104, '2025-08-14');


insert into Call_Records values
(1, 1001, 120, 1500, date_sub(curdate(), interval 2 month)),
(2, 1001, 90, 1800, date_sub(curdate(), interval 1 month)),
(3, 1001, 150, 1200, curdate()),

(4, 1002, 200, 2500, date_sub(curdate(), interval 2 month)),
(5, 1002, 180, 3000, date_sub(curdate(), interval 1 month)),
(6, 1002, 100, 1000, curdate()),

(7, 1003, 300, 4000, date_sub(curdate(), interval 1 month)),
(8, 1003, 250, 3500, curdate()),

(9, 1004, 80, 500, date_sub(curdate(), interval 1 month)),
(10, 1004, 100, 700, curdate()),

(11, 1005, 400, 8000, date_sub(curdate(), interval 1 month)),
(12, 1005, 350, 7000, curdate()),

(13, 1006, 150, 2000, date_sub(curdate(), interval 1 month)),
(14, 1006, 170, 2500, curdate()),

(15, 1007, 100, null, date_sub(curdate(), interval 1 month)),
(16, 1007, 120, 3000, curdate());



insert into Invoices values
(1, 'INV2026001', 1001, 101,
 date_sub(curdate(), interval 2 month),
 date_sub(curdate(), interval 45 day),
 date_sub(curdate(), interval 40 day),
 199, 'Paid'),

(2, 'INV2026002', 1002, 102,
 date_sub(curdate(), interval 2 month),
 date_sub(curdate(), interval 40 day),
 date_sub(curdate(), interval 35 day),
 399, 'Paid'),

(3, 'INV2026003', 1003, 103,
 date_sub(curdate(), interval 2 month),
 date_sub(curdate(), interval 35 day),
 null,
 599, 'Overdue'),

(4, 'INV2026004', 1004, 101,
 date_sub(curdate(), interval 1 month),
 date_sub(curdate(), interval 25 day),
 date_sub(curdate(), interval 20 day),
 199, 'Paid'),

(5, 'INV2026005', 1005, 104,
 date_sub(curdate(), interval 1 month),
 date_sub(curdate(), interval 20 day),
 null,
 799, 'Overdue'),

(6, 'INV2026006', 1006, 102,
 date_sub(curdate(), interval 1 month),
 date_sub(curdate(), interval 10 day),
 null,
 399, 'Pending'),

(7, 'INV2026007', 1007, 103,
 date_sub(curdate(), interval 1 month),
 date_sub(curdate(), interval 5 day),
 date_sub(curdate(), interval 3 day),
 599, 'Paid'),

(8, 'INV2026008', 1001, 101,
 curdate(),
 date_add(curdate(), interval 15 day),
 null,
 199, 'Pending'),

(9, 'INV2026009', 1002, 102,
 curdate(),
 date_add(curdate(), interval 20 day),
 null,
 399, 'Pending'),

(10, 'INV2026010', 1003, 103,
 curdate(),
 date_add(curdate(), interval 25 day),
 null,
 599, 'Pending');


select * from Circles;
select * from Plans;
select * from Subscribers;
select * from Call_Records;
select * from Invoices;

-- 1. find total call minutes per plan

select p.plan_id, p.plan_name,
       sum(cl.call_minutes) as total_call_minutes
from Plans p
join Subscribers s on p.plan_id = s.plan_id
join Call_Records cl on cl.subscriber_id = s.subscriber_id
group by p.plan_id, p.plan_name;

-- 2. find subscribers exceeding their data limit

select s.subscriber_id, s.subscriber_name,
       p.plan_id, p.data_limit_mb,
       sum(cl.data_used_mb) as total_usage
from Plans p
join Subscribers s on p.plan_id = s.plan_id
join Call_Records cl on cl.subscriber_id = s.subscriber_id
group by s.subscriber_id, s.subscriber_name,
         p.plan_id, p.data_limit_mb
having sum(cl.data_used_mb) > p.data_limit_mb;

-- 3. find month-wise revenue

select year(invoice_date) as year,
       month(invoice_date) as month,
       sum(amount) as revenue
from Invoices
group by year(invoice_date), month(invoice_date)
order by year(invoice_date), month(invoice_date);

-- 4. find invoices overdue by more than 15 days

select invoice_id, due_date,
       datediff(curdate(), due_date) as overdue_days
from Invoices
where datediff(curdate(), due_date) > 15
and payment_date is null;

-- 5. find subscribers with no usage

select s.subscriber_id, s.subscriber_name
from Subscribers s
left join Call_Records cl
on s.subscriber_id = cl.subscriber_id
where cl.record_id is null;

-- 6. calculate ARPU (Average Revenue Per User) by circle

select c.circle_name,
       round(sum(i.amount) / count(distinct s.subscriber_id), 2) as ARPU
from Circles c
join Subscribers s on c.circle_id = s.circle_id
join Invoices i on s.subscriber_id = i.subscriber_id
group by c.circle_id, c.circle_name;

-- 7. find plan popularity based on subscriber count

select p.plan_id, p.plan_name,
       count(s.subscriber_id) as subscriber_count
from Plans p
left join Subscribers s on p.plan_id = s.plan_id
group by p.plan_id, p.plan_name
order by subscriber_count desc;

-- 8. find the top 10 data consumers

select s.subscriber_id, s.subscriber_name,
       sum(cl.data_used_mb) as data_usage
from Subscribers s
join Call_Records cl on s.subscriber_id = cl.subscriber_id
group by s.subscriber_id, s.subscriber_name
order by data_usage desc
limit 10;

-- 9. format invoice numbers

select concat(
           substring(invoice_number, 1, 3), '-',
           substring(invoice_number, 4, 4), '-',
           substring(invoice_number, 8, 3)
       ) as formatted_invoice_number
from Invoices;

-- 10. calculate the due-date status

select invoice_id,
       case
           when payment_date is not null then 'Paid'
           when payment_date is null and due_date < curdate() then 'Overdue'
           else 'Pending'
       end as due_date_status
from Invoices;

-- 11. demonstrate NULL behaviour without IFNULL / COALESCE

select s.subscriber_id, s.subscriber_name,
       sum(cl.data_used_mb) as total_usage,
       avg(cl.data_used_mb) as average_usage
from Subscribers s
left join Call_Records cl
on s.subscriber_id = cl.subscriber_id
group by s.subscriber_id, s.subscriber_name;

-- 12. demonstrate NULL behaviour with IFNULL

select s.subscriber_id, s.subscriber_name,
       ifnull(sum(cl.data_used_mb), 0) as total_usage,
       ifnull(avg(cl.data_used_mb), 0) as average_usage
from Subscribers s
left join Call_Records cl
on s.subscriber_id = cl.subscriber_id
group by s.subscriber_id, s.subscriber_name;

-- 13. show revenue per plan and circle using JOIN and GROUP BY

select p.plan_name, c.circle_name,
       sum(i.amount) as total_revenue
from Plans p
join Subscribers s on p.plan_id = s.plan_id
join Invoices i on s.subscriber_id = i.subscriber_id
join Circles c on s.circle_id = c.circle_id
group by p.plan_id, p.plan_name,
         c.circle_id, c.circle_name
order by total_revenue desc;

