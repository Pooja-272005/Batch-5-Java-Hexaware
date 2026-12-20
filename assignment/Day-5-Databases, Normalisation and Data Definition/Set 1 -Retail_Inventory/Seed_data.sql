use retailinventorydb;

insert into categories (category_name) values
('Electronics'), ('Accessories'), ('Beverages'), ('Snacks'), ('Dairy'),
('Bakery'), ('Frozen'), ('Household'), ('Staples'), ('Stationery');

insert into suppliers (supplier_name, supplier_phone) values
('ABC Traders', '9876543210'), ('XYZ Traders', '9876543211'),
('FreshSource', '9840111003'), ('Deccan Foods', '9840111004'),
('Nilgiri Dairy', '9840111005'), ('Metro Bakers', '9840111006'),
('ChillPack', '9840111007'), ('HomeClean', '9840111008'),
('GrainHub', '9840111009'), ('Apex Mart', '9840111010');

insert into warehouses (warehouse_name) values
('Chennai'), ('Salem'), ('Coimbatore'), ('Madurai'), ('Bengaluru'),
('Hyderabad'), ('Kochi'), ('Trichy'), ('Vellore'), ('Erode');

insert into products (sku, product_name, category_id, supplier_id) values
('SKU-101', 'Laptop', 1, 1),
('SKU-102', 'Mouse', 2, 1),
('SKU-103', 'Keyboard', 2, 2),
('SKU-104', 'Coffee 250g', 3, 3),
('SKU-105', 'Chips 150g', 4, 4),
('SKU-106', 'Milk 1L', 5, 5),
('SKU-107', 'Bread', 6, 6),
('SKU-108', 'Frozen Peas', 7, 7),
('SKU-109', 'Dishwash', 8, 8),
('SKU-110', 'Notebook', 10, 10);

insert into inventory (sku, warehouse_id, quantity) values
('SKU-101', 1, 50), ('SKU-102', 1, 100),
('SKU-103', 2, 80), ('SKU-104', 3, 120),
('SKU-105', 4, 85), ('SKU-106', 5, 60),
('SKU-107', 6, 40), ('SKU-108', 7, 75),
('SKU-109', 8, 90), ('SKU-110', 10, 0);