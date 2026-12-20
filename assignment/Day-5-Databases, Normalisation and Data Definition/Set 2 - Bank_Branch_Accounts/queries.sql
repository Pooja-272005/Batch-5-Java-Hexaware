
use bankmanagementdb;

-- task 3: create test table

create table test_accounts (
    id int primary key auto_increment,
    name varchar(50)
);

-- delete test

insert into test_accounts (name) values ('Arun'), ('Priya');

delete from test_accounts;

insert into test_accounts (name) values ('Rahul');

select * from test_accounts;

-- truncate test

create table truncate_test (
    id int primary key auto_increment,
    name varchar(50)
);

insert into truncate_test (name) values ('Arun'), ('Priya');

truncate table truncate_test;

insert into truncate_test (name) values ('Rahul');

select * from truncate_test;

-- drop test

create table drop_test (
    id int primary key auto_increment,
    name varchar(50)
);

insert into drop_test (name) values ('Arun');

drop table drop_test;

-- rollback test for delete

start transaction;

delete from test_accounts;

rollback;

select * from test_accounts;


-- task 4: insert, update and delete

insert into customers (customer_name, address)
values ('Bala Kumar', 'Chennai');

update accounts
set balance = 60000.00
where account_id = 2;

delete from account_holders
where account_id = 10 and customer_id = 10;

delete from accounts
where account_id = 10;


-- and condition

select * from accounts
where account_type = 'savings'
and balance > 20000;

-- or condition

select * from accounts
where account_type = 'current'
or account_type = 'fixed_deposit';

-- in condition

select * from accounts
where branch_id in (1, 2, 3);

-- between condition

select * from accounts
where balance between 20000 and 75000;

-- like condition

select * from customers
where customer_name like 'A%';

-- accounts opened in last quarter
-- with balance above 20000

set @quarter_start = date_sub(
    date_sub(curdate(), interval day(curdate()) - 1 day),
    interval mod(month(curdate()) - 1, 3) month
);

set @last_quarter_start = date_sub(@quarter_start, interval 3 month);

select *
from accounts
where opened_date >= @last_quarter_start
and opened_date < @quarter_start
and balance > 20000;


-- task 5: add kyc_status column

alter table accounts
add column kyc_status varchar(20) default 'pending';

-- rename table

rename table relationship_managers to account_managers;

-- drop account type constraint

alter table accounts
drop check chk_account_type;

-- view updated tables

show tables;

describe accounts;
