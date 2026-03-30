CREATE DATABASE customer_segmentation;
USE customer_segmentation;

-- Customers Table
CREATE TABLE Customers(
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50),
    age INT,
    gender VARCHAR(10),
    income FLOAT,
    location VARCHAR(50)
);

-- Transactions Table
CREATE TABLE Transactions(
    transaction_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    amount FLOAT,
    transaction_date DATE,
    FOREIGN KEY(customer_id) REFERENCES Customers(customer_id)
);

-- Latest 15 Customers
INSERT INTO Customers(name, age, gender, income, location) VALUES
('Raj',30,'Male',65000,'Delhi'),
('Anu',25,'Female',18000,'Mumbai'),
('Ravi',40,'Male',45000,'Hyderabad'),
('Priya',28,'Female',72000,'Chennai'),
('Arjun',35,'Male',15000,'Bangalore'),
('Sneha',27,'Female',31000,'Pune'),
('Kiran',32,'Male',90000,'Kolkata'),
('Meena',29,'Female',22000,'Ahmedabad'),
('Vikram',45,'Male',8000,'Delhi'),
('Neha',26,'Female',54000,'Mumbai'),
('Akhil',31,'Male',17000,'Hyderabad'),
('Divya',24,'Female',39000,'Chennai'),
('Manoj',38,'Male',83000,'Bangalore'),
('Pooja',27,'Female',13000,'Pune'),
('Rahul',33,'Male',48000,'Kolkata');

-- Latest Transactions
INSERT INTO Transactions(customer_id, amount, transaction_date) VALUES
(1,6500,'2025-04-01'),
(2,1800,'2025-04-02'),
(3,4500,'2025-04-03'),
(4,7200,'2025-04-04'),
(5,1500,'2025-04-05'),
(6,3100,'2025-04-06'),
(7,9000,'2025-04-07'),
(8,2200,'2025-04-08'),
(9,800,'2025-04-09'),
(10,5400,'2025-04-10'),
(11,1700,'2025-04-11'),
(12,3900,'2025-04-12'),
(13,8300,'2025-04-13'),
(14,1300,'2025-04-14'),
(15,4800,'2025-04-15');

-- Customer Spending View
CREATE VIEW CustomerSpending AS
SELECT 
    c.customer_id,
    c.name,
    SUM(t.amount) AS total_spent
FROM Customers c
JOIN Transactions t ON c.customer_id = t.customer_id
GROUP BY c.customer_id, c.name;

-- Procedure for Segmentation
DELIMITER $$

DROP PROCEDURE IF EXISTS GetCustomerSegment $$

CREATE PROCEDURE GetCustomerSegment()
BEGIN
    SELECT 
        c.name,
        SUM(t.amount) AS total_spent,
        CASE
            WHEN SUM(t.amount) >= 5000 THEN 'High Value'
            WHEN SUM(t.amount) >= 2000 THEN 'Medium Value'
            ELSE 'Low Value'
        END AS Segment
    FROM Customers c
    JOIN Transactions t ON c.customer_id = t.customer_id
    GROUP BY c.customer_id, c.name;
END $$

DELIMITER ;
