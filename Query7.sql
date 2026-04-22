Create database prac;

USE prac;

CREATE TABLE Student (
stu_id INT PRIMARY KEY,
name VARCHAR(50),
age INT,
department VARCHAR(30)
);

INSERT INTO Student
(stu_id, name, age, department)
VALUES
(1, "Aman", 21, "CSE"),
(2, "Ram", 20, "ML");

UPDATE Student
SET age = 24
WHERE stu_id = 1;

SELECT * FROM Student;

SELECT * FROM Student
WHERE age > 20;

SELECT stu_id, name FROM Student;