create database prac1;
use prac1;

create table employee(
emp_id INT,
emp_name varchar(35),
dep_id INT,
sal INT,
manager_id INT
);

create table depart(
dep_id INT,
dep_name varchar(45)
);


INSERT into employee
(emp_id, emp_name, dep_id, sal, manager_id)
values
(101, 'Amit', 1, 60000, NULL),
(102, 'Riya', 1, 55000,  108),
(103, 'Ramesh', 2, 45000, 109),
(104, 'Karan', 2, 85000, 205)
;

INSERT INTO depart
(dep_id, dep_name)
values
(1, 'CSE'),
(2, 'ML'),
(3, 'ECE');


SELECT emp_name, dep_name
FROM employee AS e
INNER JOIN depart AS d
ON e.dep_id = d.dep_id;

SELECT COUNT(*)
FROM employee AS e
INNER JOIN depart AS d
ON e.dep_id = d.dep_id;

SELECT emp_name, dep_name
FROM employee AS e
LEFT JOIN depart AS d
ON e.dep_id = d.dep_id;