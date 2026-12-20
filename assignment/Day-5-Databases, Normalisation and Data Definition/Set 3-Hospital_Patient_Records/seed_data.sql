
use hospitaldb;

insert into patients (patient_name, address) values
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

insert into departments (department_name) values
('Cardiology'),
('Neurology'),
('Orthopedics'),
('Dermatology'),
('Pediatrics'),
('ENT'),
('Dental'),
('General Medicine'),
('Oncology'),
('Gynecology');

insert into doctors (doctor_name, department_id) values
('Dr. Kumar', 1),
('Dr. Priya', 2),
('Dr. Raj', 3),
('Dr. Meena', 4),
('Dr. Arun', 5),
('Dr. Divya', 6),
('Dr. Suresh', 7),
('Dr. Karthik', 8),
('Dr. Anitha', 9),
('Dr. Ramesh', 10);

insert into visits
(patient_id, doctor_id, visit_date, diagnosis) values
(1, 1, '2026-11-01', 'Heart checkup'),
(2, 2, '2026-11-05', 'Headache'),
(3, 3, '2026-11-10', 'Joint pain'),
(4, 4, '2026-11-12', 'Skin allergy'),
(5, 5, '2026-11-15', 'Fever'),
(6, 6, '2026-12-01', 'Ear infection'),
(7, 7, '2026-12-03', 'Tooth pain'),
(8, 8, '2026-12-05', 'Cold'),
(9, 9, '2026-12-10', 'Routine checkup'),
(10, 10, '2026-12-15', 'General consultation');

insert into billing
(visit_id, prescription, bill_amount) values
(1, 'Heart medicine', 1500.00),
(2, 'Headache tablets', 500.00),
(3, 'Pain relief tablets', 800.00),
(4, 'Skin cream', 600.00),
(5, 'Fever medicine', 400.00),
(6, 'Ear drops', 350.00),
(7, 'Dental medicine', 700.00),
(8, 'Cold medicine', 300.00),
(9, 'General medicine', 1000.00),
(10, 'Vitamin tablets', 450.00);
