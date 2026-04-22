create database marketing;
use marketing;

CREATE TABLE salesman(
salesman_id INT PRIMARY KEY,
name VARCHAR(50),
city VARCHAR(50),
commision DECIMAL(3, 2)
);

INSERT INTO salesman 
(salesman_id, name, city, commision)
VALUES
(101, 'Ram', 'Lucknow', 0.15),
(102, 'Jassie', 'Phagwara', 0.25),
(103, 'Rohit', 'Delhi', 0.13),
(104, 'Aman', 'Patna', 0.35),
(106, 'Ashish', 'Mumbai', 0.13),
(107, 'Monu', 'Varanasi', 0.12),
(108, 'Mohit', 'Phagwara', 0.14);

CREATE TABLE customer(
customer_id INT PRIMARY KEY,
cust_name VARCHAR(50),
city VARCHAR(50),
grade INT,
salesman_id INT
);

INSERT INTO customer
(customer_id, cust_name, city, grade, salesman_id)
VALUES
(201, 'Shayam', 'Patna', 200, 104),
(202, 'Mohan', 'Delhi', 100, 108),
(203, 'Sonu', 'Varansi', 400, 101),
(204, 'Ritik', 'Mumbai', 100, 103),
(205, 'Ankit', 'Phagwara', 300, 104),
(206, 'Prem', 'Jalandhar', 100, 105);