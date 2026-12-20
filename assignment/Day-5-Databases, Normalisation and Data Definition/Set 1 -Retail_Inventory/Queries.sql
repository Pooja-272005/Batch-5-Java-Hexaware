use retailinventorydb;

-- task 4: update supplier phone number

select * from suppliers
where supplier_id = 1;

update suppliers
set supplier_phone = '9999999999'
where supplier_id = 1;

select * from suppliers
where supplier_id = 1;


-- delete discontinued sku

select * from products
where sku = 'SKU-110';

delete from inventory
where sku = 'SKU-110';

delete from products
where sku = 'SKU-110';

select * from products
where sku = 'SKU-110';


-- task 5: explore system databases

show databases;

show tables from information_schema;

show tables from mysql;

show tables from performance_schema;

show tables from sys;


-- list our database tables with engine and row count

select
    table_name,
    engine,
    table_rows
from information_schema.tables
where table_schema = 'retailinventorydb';