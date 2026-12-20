create database retailinventorydb;
drop database retailinventorydb;
use retailinventorydb;

create table suppliers (
    supplier_id int primary key auto_increment,
    supplier_name varchar(100) not null,
    supplier_phone varchar(15) not null unique
) engine = innodb;

create table categories (
    category_id int primary key auto_increment,
    category_name varchar(100) not null unique
) engine = innodb;

create table warehouses (
    warehouse_id int primary key auto_increment,
    warehouse_name varchar(100) not null unique
) engine = innodb;

create table products (
    sku varchar(20) primary key,
    product_name varchar(100) not null,
    category_id int not null,
    supplier_id int not null,

    foreign key (category_id)
        references categories(category_id)
        on delete restrict
        on update cascade,

    foreign key (supplier_id)
        references suppliers(supplier_id)
        on delete restrict
        on update cascade
) engine = innodb;

create table inventory (
    inventory_id int primary key auto_increment,
    sku varchar(20) not null,
    warehouse_id int not null,
    quantity int not null default 0,
    reorder_level int not null default 5,

    constraint chk_quantity check (quantity >= 0),
    unique (sku, warehouse_id),

    foreign key (sku)
        references products(sku)
        on delete restrict
        on update cascade,

    foreign key (warehouse_id)
        references warehouses(warehouse_id)
        on delete restrict
        on update cascade
) engine = innodb;