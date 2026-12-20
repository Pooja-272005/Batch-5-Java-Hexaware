
use bankmanagementdb;

insert into customers (customer_name, address) values
('Arun Kumar', 'Salem'),
('Priya Sharma', 'Chennai'),
('Rahul Verma', 'Madurai'),
('Sneha Reddy', 'Coimbatore'),
('Vikram Singh', 'Trichy'),
('Divya Nair', 'Erode'),
('Karthik Raj', 'Vellore'),
('Meena Devi', 'Kochi'),
('Suresh Kumar', 'Bengaluru'),
('Anitha Roy', 'Hyderabad');

insert into branches (branch_name) values
('Salem Branch'),
('Chennai Branch'),
('Madurai Branch'),
('Coimbatore Branch'),
('Trichy Branch'),
('Erode Branch'),
('Vellore Branch'),
('Kochi Branch'),
('Bengaluru Branch'),
('Hyderabad Branch');

insert into relationship_managers (manager_name, branch_id) values
('Ramesh', 1),
('Kavitha', 2),
('Sanjay', 3),
('Divya', 4),
('Manoj', 5),
('Priya', 6),
('Arun', 7),
('Meena', 8),
('Karthik', 9),
('Suresh', 10);

insert into accounts
(account_number, account_type, balance, branch_id, manager_id, opened_date)
values
('ACC1001', 'savings', 25000.00, 1, 1, '2026-10-05'),
('ACC1002', 'current', 50000.00, 2, 2, '2026-10-12'),
('ACC1003', 'savings', 15000.00, 3, 3, '2026-11-02'),
('ACC1004', 'fixed_deposit', 100000.00, 4, 4, '2026-11-15'),
('ACC1005', 'savings', 30000.00, 5, 5, '2026-12-01'),
('ACC1006', 'current', 75000.00, 6, 6, '2026-09-10'),
('ACC1007', 'savings', 12000.00, 7, 7, '2026-08-20'),
('ACC1008', 'fixed_deposit', 150000.00, 8, 8, '2026-10-20'),
('ACC1009', 'current', 45000.00, 9, 9, '2026-11-25'),
('ACC1010', 'savings', 20000.00, 10, 10, '2026-12-10');

insert into account_holders (account_id, customer_id) values
(1, 1),
(2, 2),
(3, 3),
(4, 4),
(5, 5),
(6, 6),
(7, 7),
(8, 8),
(9, 9),
(10, 10);
