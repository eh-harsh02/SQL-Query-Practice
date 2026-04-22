create database college;
create database if not exists college;

DROP database if exists company;

use college;

create table student(
id int primary key,
name varchar(50),
age int not null
);

INSERT into student VALUES(1, "HARSH", 24); # for single value 
INSERT into student VALUES(2, "AMAN", 22); # for single value

/*
For inserting the multiple values into the table
*/
INSERT into student
(id, name, age)
values
(3, "RAM", 16),
(4, "MADAN", 35);

SELECT * FROM STUDENT;

SHOW databases;
show tables;