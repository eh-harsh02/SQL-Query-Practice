use college;

CREATE TABLE dept(
id INT PRIMARY KEY,
name VARCHAR(50)
);

CREATE TABLE teacher(
id INT PRIMARY KEY,
name VARCHAR(50),
dept_id INT,
FOREIGN KEY (dept_id) REFERENCES dept(id) 
); 

ALTER TABLE student
ADD COLUMN age int NOT NULL default 19;

ALTER TABLE student
MODIFY COLUMN age varchar(2);

ALTER TABLE student
CHANGE COLUMN age stu_age INT;

INSERT INTO student VALUES (107, "AK", 65, "D", "PATNA", 100);

SELECT * FROM student;