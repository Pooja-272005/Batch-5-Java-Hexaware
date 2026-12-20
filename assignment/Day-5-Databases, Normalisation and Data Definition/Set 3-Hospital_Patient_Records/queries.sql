
use hospitaldb;

-- task 3: create a user-defined database

create database hospital_test_db;

use hospital_test_db;

create table test_visits (
    visit_id int primary key auto_increment,
    patient_name varchar(100)
);

insert into test_visits (patient_name) values
('Arun'), ('Priya');

-- rename a table

rename table test_visits to patient_visits;

show tables;

-- drop and recreate database

drop database hospital_test_db;

create database hospital_test_db;

show databases;

-- task 4

use hospitaldb;

-- insert sample data

insert into patients (patient_name, address)
values ('Bala Kumar', 'Chennai');

-- update patient address

update patients
set address = 'Salem'
where patient_id = 1;

-- delete billing record

delete from billing
where bill_id = 10;

-- delete related visit record

delete from visits
where visit_id = 10;

-- patients visited in November 2026

select p.patient_id, p.patient_name, v.visit_date
from patients p
join visits v
on p.patient_id = v.patient_id
where v.visit_date between '2026-11-01' and '2026-11-30';

-- doctors by department

select d.doctor_name, dep.department_name
from doctors d
join departments dep
on d.department_id = dep.department_id
order by dep.department_name;


