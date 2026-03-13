create database school_db;
use school_db;

create table student (
    stdid int auto_increment primary key,
    stdname varchar(50),
    sex varchar(10),
    percentage int,
    class varchar(10),
    sec varchar(5),
    stream varchar(20),
    dob date
);

insert into student (stdname,sex,percentage,class,sec,stream,dob) values
('Surekha Joshi','Female',82,'12','A','Science','1998-03-08'),
('Maahi Agarwal','Female',56,'11','C','Commerce','2008-11-23'),
('Sanam Verma','Male',59,'11','C','Commerce','2006-06-29'),
('Rohit Kumar','Male',63,'11','C','Commerce','1997-11-05'),
('Dipesh Pulkit','Male',78,'11','B','Science','2003-09-14'),
('Jahnavi Puri','Female',60,'11','B','Commerce','2008-11-07'),
('Sanam Kumar','Male',23,'12','F','Commerce','1998-03-08'),
('Sahil Saras','Male',56,'11','C','Commerce','2008-11-07'),
('Akshra Agarwal','Female',72,'12','B','Commerce','1996-10-01'),
('Stuti Mishra','Female',39,'11','F','Science','2008-11-23'),
('Harsh Agarwal','Male',42,'11','C','Science','1998-03-08'),
('Nikunj Agarwal','Male',49,'12','C','Commerce','1998-06-28'),
('Akriti Saxena','Female',89,'12','A','Science','2008-11-23'),
('Tani Rastogi','Female',82,'12','A','Science','2008-11-23');

select * from student;

select stdname, dob
from student;

select *
from student
where percentage >= 80;

select stdname, stream, percentage
from student
where percentage > 80;

select *
from student
where stream = 'Science' and percentage > 75;