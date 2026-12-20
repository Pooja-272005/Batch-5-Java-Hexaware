
create database hospitaldb;

use hospitaldb;

-- 1. patients table

create table patients (
    patient_id int primary key auto_increment,
    patient_name varchar(100) not null,
    address varchar(200) not null
) engine = innodb;

-- 2. departments table

create table departments (
    department_id int primary key auto_increment,
    department_name varchar(100) not null unique
) engine = innodb;

-- 3. doctors table

create table doctors (
    doctor_id int primary key auto_increment,
    doctor_name varchar(100) not null,
    department_id int not null,

    foreign key (department_id)
        references departments(department_id)
        on delete restrict
        on update cascade
) engine = innodb;

-- 4. visits table

create table visits (
    visit_id int primary key auto_increment,
    patient_id int not null,
    doctor_id int not null,
    visit_date date not null,
    diagnosis varchar(200),

    constraint chk_visit_date
        check (visit_date between '1900-01-01' and '2099-12-31'),

    foreign key (patient_id)
        references patients(patient_id)
        on delete restrict
        on update cascade,

    foreign key (doctor_id)
        references doctors(doctor_id)
        on delete restrict
        on update cascade
) engine = innodb;

-- 5. billing table

create table billing (
    bill_id int primary key auto_increment,
    visit_id int not null unique,
    prescription varchar(200),
    bill_amount decimal(10,2) not null,
    status varchar(20) not null default 'OPEN',

    constraint chk_bill_amount check (bill_amount >= 0),

    foreign key (visit_id)
        references visits(visit_id)
        on delete restrict
        on update cascade
) engine = innodb;
