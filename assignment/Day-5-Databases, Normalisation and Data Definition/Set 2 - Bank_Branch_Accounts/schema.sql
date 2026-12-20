
create database bankmanagementdb;

use bankmanagementdb;

-- 1. customers table
create table customers (
    customer_id int primary key auto_increment,
    customer_name varchar(100) not null,
    address varchar(200) not null
) engine = innodb;

-- 2. branches table
create table branches (
    branch_id int primary key auto_increment,
    branch_name varchar(100) not null unique
) engine = innodb;

-- 3. relationship managers table
create table relationship_managers (
    manager_id int primary key auto_increment,
    manager_name varchar(100) not null,
    branch_id int not null,

    foreign key (branch_id)
        references branches(branch_id)
        on delete restrict
        on update cascade
) engine = innodb;

-- 4. accounts table
create table accounts (
    account_id int primary key auto_increment,
    account_number varchar(20) not null unique,
    account_type varchar(30) not null,
    balance decimal(12,2) not null default 0.00,
    branch_id int not null,
    manager_id int not null,
    opened_date date not null,

    constraint chk_balance check (balance >= 0),
    constraint chk_account_type
        check (account_type in ('savings', 'current', 'fixed_deposit')),

    foreign key (branch_id)
        references branches(branch_id)
        on delete restrict
        on update cascade,

    foreign key (manager_id)
        references relationship_managers(manager_id)
        on delete restrict
        on update cascade
) engine = innodb;

-- 5. account holders table
create table account_holders (
    account_id int not null,
    customer_id int not null,

    primary key (account_id, customer_id),

    foreign key (account_id)
        references accounts(account_id)
        on delete restrict
        on update cascade,

    foreign key (customer_id)
        references customers(customer_id)
        on delete restrict
        on update cascade
) engine = innodb;
