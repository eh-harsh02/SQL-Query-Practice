DROP table student;

CREATE TABLE student(
stu_id INT,
name varchar(50)
);

CREATE TABLE course(
stu_id INT,
course_name varchar(50)
);

INSERT INTO student 
(stu_id, name) 
VALUES
(101, "adam"),
(102, "Bob"),
(103, "Casey");

INSERT INTO course
(stu_id, course_name)
VALUES
(102, "English"),
(105, "Math"),
(103, "Science"),
(107, "Computer Science");

SELECT *
FROM student
INNER JOIN course
ON student.stu_id = course.stu_id;

SELECT *
FROM student
LEFT JOIN course
ON student.stu_id = course.stu_id
WHERE course.stu_id IS NOT NULL
UNION
SELECT *
FROM student
RIGHT JOIN course
ON student.stu_id = course.stu_id
WHERE student.stu_id IS NOT NULL;

SELECT * FROM student;
SELECT * FROM course;

