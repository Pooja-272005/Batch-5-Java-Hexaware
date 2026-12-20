
-- set 1: insurance policy reporting

-- 1. database creation

create database AssignmentDb;
use AssignmentDb;


-- 2. table creation

create table Customers (
    customer_id int primary key,
    first_name varchar(50),
    last_name varchar(50),
    dob date
);

create table Products (
    product_id int primary key,
    product_name varchar(50)
);

create table Agents (
    agent_id int primary key,
    agent_name varchar(100)
);

create table Policies (
    policy_id int primary key,
    policy_number varchar(30) unique,
    customer_id int,
    product_id int,
    agent_id int,
    issue_date date,
    expiry_date date,
    status varchar(20),
    foreign key (customer_id) references Customers(customer_id),
    foreign key (product_id) references Products(product_id),
    foreign key (agent_id) references Agents(agent_id)
);

create table Premiums (
    premium_id int primary key,
    policy_id int,
    premium_amount decimal(10,2),
    payment_date date,
    foreign key (policy_id) references Policies(policy_id)
);

create table Claims (
    claim_id int primary key,
    policy_id int,
    claim_amount decimal(10,2),
    claim_date date,
    foreign key (policy_id) references Policies(policy_id)
);


-- 3. data insertion

insert into Customers values
(1, 'Arun', 'Kumar', '1995-05-10'),
(2, 'Priya', 'Sharma', '1988-08-15'),
(3, 'Rahul', 'Verma', '2000-02-20'),
(4, 'Sneha', 'Reddy', '1975-11-12'),
(5, 'Vikram', 'Singh', '1992-04-25'),
(6, 'Divya', 'Nair', '1968-09-05');

insert into Products values
(1, 'Health Insurance'),
(2, 'Life Insurance'),
(3, 'Vehicle Insurance');

insert into Agents values
(101, 'Karthik'),
(102, 'Meena'),
(103, 'Suresh'),
(104, 'Anitha');

insert into Policies values
(1001, 'POL100001', 1, 1, 101, date_sub(curdate(), interval 5 month), date_add(curdate(), interval 10 day), 'Active'),
(1002, 'POL100002', 1, 2, 102, date_sub(curdate(), interval 4 month), date_add(curdate(), interval 20 day), 'Active'),
(1003, 'POL100003', 2, 1, 101, date_sub(curdate(), interval 3 month), date_add(curdate(), interval 60 day), 'Active'),
(1004, 'POL100004', 3, 3, 103, date_sub(curdate(), interval 2 month), date_add(curdate(), interval 5 day), 'Active'),
(1005, 'POL100005', 4, 2, 104, date_sub(curdate(), interval 1 month), date_add(curdate(), interval 100 day), 'Expired'),
(1006, 'POL100006', 5, 1, 102, curdate(), date_add(curdate(), interval 15 day), 'Active'),
(1007, 'POL100007', 6, 3, 103, curdate(), date_add(curdate(), interval 200 day), 'Active'),
(1008, 'POL100008', 2, 2, 104, curdate(), date_add(curdate(), interval 25 day), 'Active');

insert into Premiums values
(1, 1001, 12000, curdate()),
(2, 1002, 15000, curdate()),
(3, 1003, 10000, curdate()),
(4, 1004, 8000, curdate()),
(5, 1005, 20000, curdate()),
(6, 1006, 14000, curdate()),
(7, 1007, 9000, curdate()),
(8, 1008, 18000, curdate());

insert into Claims values
(1, 1001, 10000, curdate()),
(2, 1002, 10000, curdate()),
(3, 1003, 9000, curdate()),
(4, 1004, 6000, curdate()),
(5, 1006, 5000, curdate()),
(6, 1007, 2000, curdate());


-- 4. verify table data

select * from Customers;
select * from Products;
select * from Agents;
select * from Policies;
select * from Premiums;
select * from Claims;


-- 5. eight main reporting queries

-- query 1: policies expiring in the next 30 days

select *
from Policies
where expiry_date between curdate()
and date_add(curdate(), interval 30 day);


-- query 2: premium per product

select
    p.product_name,
    sum(pr.premium_amount) as total_premium
from Products p
join Policies po
    on p.product_id = po.product_id
join Premiums pr
    on po.policy_id = pr.policy_id
group by p.product_id, p.product_name;


-- query 3: customers with more than one active policy

select
    concat(c.first_name, ' ', c.last_name) as customer_name,
    p.status as policy_status,
    count(p.policy_id) as total_active_policies
from Customers c
join Policies p
    on c.customer_id = p.customer_id
where p.status = 'Active'
group by c.customer_id, c.first_name, c.last_name, p.status
having count(p.policy_id) > 1;


-- query 4: claim ratio per product

select
    p.product_name,
    coalesce(pr.total_premium, 0) as total_premium,
    coalesce(cl.total_claim, 0) as total_claim,
    round(
        coalesce(cl.total_claim, 0) * 100 /
        nullif(pr.total_premium, 0),
        2
    ) as claim_ratio
from Products p
left join (
    select
        po.product_id,
        sum(pm.premium_amount) as total_premium
    from Policies po
    join Premiums pm
        on po.policy_id = pm.policy_id
    group by po.product_id
) pr
    on p.product_id = pr.product_id
left join (
    select
        po.product_id,
        sum(c.claim_amount) as total_claim
    from Policies po
    join Claims c
        on po.policy_id = c.policy_id
    group by po.product_id
) cl
    on p.product_id = cl.product_id;


-- query 5: policies without claims

select
    po.policy_id,
    po.policy_number,
    po.status
from Policies po
left join Claims c
    on po.policy_id = c.policy_id
where c.claim_id is null;


-- query 6: average premium by age band

select
    case
        when timestampdiff(year, c.dob, curdate()) < 30
            then 'Under 30'
        when timestampdiff(year, c.dob, curdate()) between 30 and 44
            then '30-44'
        when timestampdiff(year, c.dob, curdate()) between 45 and 59
            then '45-59'
        else '60+'
    end as age_band,
    round(avg(pr.premium_amount), 2) as average_premium
from Customers c
join Policies p
    on c.customer_id = p.customer_id
join Premiums pr
    on p.policy_id = pr.policy_id
group by age_band;


-- query 7: monthly new policies

select
    year(issue_date) as policy_year,
    month(issue_date) as policy_month,
    count(policy_id) as total_new_policies
from Policies
group by year(issue_date), month(issue_date)
order by policy_year, policy_month;


-- query 8: top 5 agents by premium

select
    a.agent_id,
    a.agent_name,
    sum(pr.premium_amount) as total_premium
from Agents a
join Policies po
    on a.agent_id = po.agent_id
join Premiums pr
    on po.policy_id = pr.policy_id
group by a.agent_id, a.agent_name
order by total_premium desc
limit 5;


-- 6. date and string functions

-- concat

select
    concat(first_name, ' ', last_name) as full_name
from Customers;


-- date_add

select
    date_add(curdate(), interval 25 year) as future_date;


-- datediff

select
    datediff(curdate(), '2020-02-11') as date_difference;


-- case and timestampdiff: customer age bands

select
    first_name,
    timestampdiff(year, dob, curdate()) as age,
    case
        when timestampdiff(year, dob, curdate()) < 25
            then 'below 25'
        when timestampdiff(year, dob, curdate()) between 25 and 40
            then '25-40'
        when timestampdiff(year, dob, curdate()) between 41 and 60
            then '41-60'
        else 'above 60'
    end as age_band
from Customers;


-- substring: masked policy numbers

select
    policy_id,
    policy_number,
    concat(
        substring(policy_number, 1, 3),
        '*****'
    ) as masked_policy_number
from Policies;


-- 7. group by and having: products with claim ratio above 60 percent

select
    p.product_id,
    p.product_name,
    sum(pr.premium_amount) as total_premium,
    sum(c.claim_amount) as total_claim,
    round(
        (sum(c.claim_amount) / sum(pr.premium_amount)) * 100,
        2
    ) as claim_ratio
from Products p
join Policies po
    on p.product_id = po.product_id
join Premiums pr
    on po.policy_id = pr.policy_id
left join Claims c
    on po.policy_id = c.policy_id
group by p.product_id, p.product_name
having
    (sum(c.claim_amount) / sum(pr.premium_amount)) * 100 > 60;


-- 8. join examples

-- inner join: customers and their policies

select
    c.customer_id,
    concat(c.first_name, ' ', c.last_name) as customer_name,
    p.policy_id,
    p.status
from Customers c
inner join Policies p
    on c.customer_id = p.customer_id;


-- left join: all products and their policies

select
    pr.product_id,
    pr.product_name,
    po.policy_id
from Products pr
left join Policies po
    on pr.product_id = po.product_id;


-- cross join: all product and agent combinations

select
    p.product_name,
    a.agent_name
from Products p
cross join Agents a;