CREATE DATABASE company_db;
USE company_db;

create table workers (
    worker_id int auto_increment primary key,
    first_name varchar(50),
    last_name varchar(50),
    salary int,
    joining_date datetime,
    department varchar(50)
);

insert into workers (first_name,last_name,salary,joining_date,department)
values
('Monika','Arora',100000,'2014-02-20 09:00:00','HR'),
('Niharika','Verma',80000,'2014-06-11 09:00:00','Admin'),
('Vishal','Singhal',300000,'2014-02-20 09:00:00','HR'),
('Amitabh','Singh',500000,'2014-02-20 09:00:00','Admin'),
('Vivek','Bhati',500000,'2014-06-11 09:00:00','Admin'),
('Vipul','Diwan',200000,'2014-06-11 09:00:00','Account'),
('Satish','Kumar',75000,'2014-01-20 09:00:00','Account'),
('Geetika','Chauhan',90000,'2014-04-11 09:00:00','Admin');

select *
from workers
order by first_name asc, department desc;

select *
from workers
where first_name in ('Vipul','Satish');

select *
from workers
where salary between 90000 and 200000;

select first_name, department, count(*)
from workers
group by first_name, department
having count(*) > 1;

select *
from workers
limit 6;

select department
from workers
group by department
having count(*) < 5;

select department, count(*) as total_employees
from workers
group by department;

select first_name, department, salary
from workers w1
where salary = (
    select max(salary)
    from workers w2
    where w1.department = w2.department
);