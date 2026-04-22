CREATE DATABASE college;
USE college;
DROP TABLE student;
CREATE TABLE student(
roll INT PRIMARY KEY,
name varchar(50),
marks INT NOT NULL,
grade varchar(2),
city varchar(50)
);
INSERT INTO STUDENT VALUES(101, "RAM", 79, "A", "PATNA");
INSERT INTO STUDENT VALUES(102, "MOHAN", 85, "A", "DELHI");
INSERT INTO STUDENT VALUES(103, "AMAN", 90, "O", "PUNE");
INSERT INTO STUDENT VALUES(104, "HARSH", 95, "O", "MUMBAI");
INSERT INTO STUDENT VALUES(105, "ROHIT", 80, "A", "KOLKATA");
INSERT INTO STUDENT VALUES(106, "VK", 65, "C", "DELHI");

SELECT * FROM STUDENT;

SELECT AVG(marks)
FROM student;

SELECT name, marks, grade
FROM student
WHERE marks > (SELECT AVG(marks) FROM student);

SELECT name, roll
FROM student
WHERE roll IN (SELECT roll FROM student WHERE roll % 2 = 0);

SELECT MAX(marks)
FROM (SELECT * FROM student WHERE city = "DELHI") AS temp;



CREATE VIEW view1 AS
SELECT name, roll, marks
FROM student;

SELECT * FROM view1;




SELECT name, city
FROM student
WHERE city = "DELHI";


SELECT name, marks FROM student;

SELECT name, city FROM student 
WHERE marks > 80;


SELECT *
FROM student
WHERE marks NOT BETWEEN 80 AND 95;

SELECT * FROM STUDENT
ORDER BY MARKS DESC
LIMIT 3;

SELECT avg(MARKS)
FROM STUDENT;

SELECT name, avg(marks)
FROM student
GROUP BY name;

SELECT count(marks), city
FROM student
GROUP BY city
HAVING max(marks) > 90;

UPDATE student
SET grade = "B"
WHERE grade = "A";

SET SQL_SAFE_UPDATES = 0;


SELECT * FROM student where marks > 80;

SELECT * FROM STUDENT;