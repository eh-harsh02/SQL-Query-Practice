CREATE database interim_prac;
USE interim_prac;

CREATE TABLE student
(
id int primary key,
name varchar(50),
age int
);

INSERT INTO student VALUES(004, "Harsh", 22);

INSERT INTO student 
(id, name, age)
VALUES
(001, "Aman", 21),
(002, "Raj", 18),
(003, "Ram", 19);

SELECT * FROM student;

SELECT MAX(age) FROM student
WHERE ID < 4;