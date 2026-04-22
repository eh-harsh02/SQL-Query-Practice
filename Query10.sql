create database pepprac;
use pepprac;

CREATE TABLE salesman (
    salesman_id INT PRIMARY KEY,
    name VARCHAR(50),
    city VARCHAR(50),
    commission DECIMAL(3,2)
);

INSERT INTO salesman VALUES 
(5001, 'James Hoog', 'New York', 0.15),
(5002, 'Nail Knite', 'Paris', 0.13),
(5005, 'Pit Alex', 'London', 0.11),
(5006, 'Mc Lyon', 'Paris', 0.14),
(5007, 'Paul Adam', 'Rome', 0.13),
(5003, 'Lauson Hen', 'San Jose', 0.12);

CREATE TABLE customer (
    customer_id INT PRIMARY KEY,
    cust_name VARCHAR(50),
    city VARCHAR(50),
    grade INT,
    salesman_id INT
);

INSERT INTO customer VALUES 
(3002, 'Nick Rimando', 'New York', 100, 5001),
(3007, 'Brad Davis', 'New York', 200, 5001),
(3005, 'Graham Zusi', 'California', 200, 5002),
(3008, 'Julian Green', 'London', 300, 5002),
(3004, 'Fabian Johnson', 'Paris', 300, 5006),
(3009, 'Geoff Cameron', 'Berlin', 100, 5003),
(3003, 'Jozy Altidor', 'Moscow', 200, 5007),
(3001, 'Brad Guzan', 'London', NULL, 5005);

CREATE TABLE orders (
    ord_no INT PRIMARY KEY,
    purch_amt DECIMAL(10,2),
    ord_date DATE,
    customer_id INT,
    salesman_id INT
);

INSERT INTO orders VALUES 
(70001, 150.50, '2012-10-05', 3005, 5002),
(70009, 270.65, '2012-09-10', 3001, 5005),
(70002, 65.26, '2012-10-05', 3002, 5001),
(70004, 110.50, '2012-08-17', 3009, 5003),
(70007, 948.50, '2012-09-10', 3005, 5002),
(70005, 2400.60, '2012-07-27', 3007, 5001),
(70008, 5760.00, '2012-09-10', 3002, 5001),
(70010, 1983.43, '2012-10-10', 3004, 5006),
(70003, 2480.40, '2012-10-10', 3009, 5003);

-- Q(1)
SELECT s.name, c.cust_name, c.city
FROM salesman AS s
INNER JOIN customer AS c
ON s.city = c.city;

-- Q(2)
SELECT c.cust_name, s.city, s.name AS salesman_name, s.commission
FROM salesman AS s
JOIN customer AS c
ON s.salesman_id = c.salesman_id;

-- Q(3)
SELECT o.ord_no, o.purch_amt, c.cust_name, c.city
FROM customer AS c
JOIN orders AS o
ON c.customer_id = o.customer_id
WHERE purch_amt BETWEEN 500 AND 2000;

-- Q(4)
SELECT c.cust_name, s.name AS salesman_name
FROM customer AS c
LEFT JOIN salesman AS s
ON c.salesman_id = s.salesman_id;

-- Q(5)
SELECT s.name AS salesman_name, c.cust_name
FROM salesman AS s
RIGHT JOIN customer AS c
ON s.salesman_id = c.salesman_id;

-- Q(6) 
SELECT ord_no, ord_date, purch_amt, cust_name, grade, salesman, commission

