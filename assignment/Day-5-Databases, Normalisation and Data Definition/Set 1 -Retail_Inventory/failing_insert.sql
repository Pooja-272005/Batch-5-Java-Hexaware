use retailinventorydb;

-- 1. duplicate primary key
insert into products (sku, product_name, category_id, supplier_id)
values ('SKU-101', 'Tablet', 1, 1);

-- 2. missing parent record
insert into products (sku, product_name, category_id, supplier_id)
values ('SKU-111', 'Smart Watch', 99, 1);

-- 3. negative quantity
insert into inventory (sku, warehouse_id, quantity)
values ('SKU-101', 1, -10);

-- 4. null in mandatory column
insert into suppliers (supplier_name, supplier_phone)
values (NULL, '9876543220');