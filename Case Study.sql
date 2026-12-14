
-- ========================================
 --  real_estate_management_sql_case_study
-- ========================================
-- ---------- DDL Command ----------

CREATE DATABASE IF NOT EXISTS real_estate_sales;
USE real_estate_sales;

CREATE TABLE agents (
    agent_id INT PRIMARY KEY,
    agent_name VARCHAR(100) NOT NULL,
    phone VARCHAR(15),
    email VARCHAR(100) UNIQUE,
    joining_date DATE
);

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    phone VARCHAR(15),
    email VARCHAR(100) UNIQUE,
    city VARCHAR(60),
    customer_type VARCHAR(20)
);

CREATE TABLE properties (
    property_id INT PRIMARY KEY,
    property_title VARCHAR(120) NOT NULL,
    property_type VARCHAR(40),
    city VARCHAR(60),
    locality VARCHAR(80),
    area_sqft INT,
    bedrooms INT,
    listing_price DECIMAL(12,2),
    status VARCHAR(20) DEFAULT 'Available',
    listed_date DATE
);

CREATE TABLE sales (
    sale_id INT PRIMARY KEY,
    property_id INT NOT NULL,
    customer_id INT NOT NULL,
    agent_id INT NOT NULL,
    sale_date DATE,
    sale_price DECIMAL(12,2),
    payment_status VARCHAR(20),
    FOREIGN KEY (property_id) REFERENCES properties(property_id),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (agent_id) REFERENCES agents(agent_id)
);

ALTER TABLE properties ADD COLUMN parking_spaces INT DEFAULT 0;

-- Example of a DDL DROP command. Kept commented so the working schema is not deleted.
-- DROP TABLE IF EXISTS temporary_import_data;

-- ---------- DML Command ----------

INSERT INTO agents VALUES
(1,'Amit Sharma','9876501001','amit@estate.com','2023-01-10'),
(2,'Neha Patil','9876501002','neha@estate.com','2022-06-15'),
(3,'Rahul Verma','9876501003','rahul@estate.com','2024-02-01'),
(4,'Pooja Deshmukh','9876501004','pooja@estate.com','2021-11-20');

INSERT INTO customers VALUES
(1,'Karan Mehta','9890010001','karan@mail.com','Pune','Buyer'),
(2,'Sneha Joshi','9890010002','sneha@mail.com','Nagpur','Buyer'),
(3,'Arjun Rao','9890010003','arjun@mail.com','Pune','Investor'),
(4,'Isha Kulkarni','9890010004','isha@mail.com','Mumbai','Buyer'),
(5,'Vikram Shah','9890010005','vikram@mail.com','Nagpur','Investor'),
(6,'Riya Nair','9890010006','riya@mail.com','Pune','Buyer');

INSERT INTO properties VALUES
(101,'Green Heights 2BHK','Apartment','Pune','Wakad',1100,2,7200000,'Sold','2026-01-10',1),
(102,'Lake View Villa','Villa','Pune','Baner',2400,3,18500000,'Sold','2026-01-15',2),
(103,'Sunrise Residency 1BHK','Apartment','Nagpur','Dharampeth',650,1,4200000,'Available','2026-02-01',1),
(104,'Metro Square Office','Commercial','Pune','Hinjewadi',1800,0,12500000,'Sold','2026-02-10',4),
(105,'Orange County 3BHK','Apartment','Nagpur','Manish Nagar',1550,3,8900000,'Available','2026-03-05',2),
(106,'Palm Meadows Plot','Plot','Mumbai','Panvel',2000,0,6500000,'Sold','2026-03-12',0),
(107,'Skyline 2BHK','Apartment','Pune','Kharadi',1050,2,8100000,'Available','2026-04-01',1),
(108,'Central Business Hub','Commercial','Nagpur','Civil Lines',1300,0,9900000,'Available','2026-04-10',2),
(109,'Riverfront Villa','Villa','Pune','Pashan',2600,4,21000000,'Available','2026-05-01',2),
(110,'Green Park Plot','Plot','Nagpur','Wardha Road',1800,0,5100000,'Available','2026-05-12',0);

INSERT INTO sales VALUES
(1001,101,1,1,'2026-02-05',7000000,'Paid'),
(1002,102,3,2,'2026-02-20',17800000,'Paid'),
(1003,104,4,3,'2026-03-15',12000000,'Pending'),
(1004,106,5,4,'2026-04-02',6300000,'Paid');

-- DML examples
UPDATE properties SET listing_price = 4300000 WHERE property_id = 103;
UPDATE customers SET city = 'Pune' WHERE customer_id = 2;
-- Safe example of DELETE; targets a non-existent temporary row and does not affect sample records.
DELETE FROM customers WHERE customer_id = 999;

-- =====================================================
-- CASE STUDY 1: Questions and Solutions 
-- =====================================================

USE real_estate_sales;

-- Q1. Display all properties available for sale.
SELECT property_id, property_title, city, locality, listing_price
FROM properties
WHERE status = 'Available'
ORDER BY listing_price;

-- Q2. Find properties in Pune with a listing price above 8,000,000.
SELECT property_id, property_title, locality, listing_price
FROM properties
WHERE city = 'Pune' AND listing_price > 8000000
ORDER BY listing_price DESC;

-- Q3. Display each completed sale with property, customer and agent details.
SELECT s.sale_id, p.property_title, c.customer_name, a.agent_name,
       s.sale_date, s.sale_price
FROM sales s
JOIN properties p ON s.property_id = p.property_id
JOIN customers c ON s.customer_id = c.customer_id
JOIN agents a ON s.agent_id = a.agent_id
ORDER BY s.sale_date;

-- Q4. Calculate total sales revenue.
SELECT SUM(sale_price) AS total_sales_revenue
FROM sales;

-- Q5. Find the number of properties available in each city.
SELECT city, COUNT(*) AS available_properties
FROM properties
WHERE status = 'Available'
GROUP BY city
ORDER BY available_properties DESC;

-- Q6. Find the agent who generated the highest sales revenue.
SELECT a.agent_id, a.agent_name, SUM(s.sale_price) AS sales_revenue
FROM agents a
JOIN sales s ON a.agent_id = s.agent_id
GROUP BY a.agent_id, a.agent_name
ORDER BY sales_revenue DESC
LIMIT 1;

-- Q7. Find customers who have purchased more than one property.
SELECT c.customer_id, c.customer_name, COUNT(s.sale_id) AS properties_purchased
FROM customers c
JOIN sales s ON c.customer_id = s.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(s.sale_id) > 1;

-- Q8. Calculate the average sale price by property type.
SELECT p.property_type, ROUND(AVG(s.sale_price), 2) AS average_sale_price
FROM sales s
JOIN properties p ON s.property_id = p.property_id
GROUP BY p.property_type
ORDER BY average_sale_price DESC;

-- Q9. Display sales whose payment status is Pending.
SELECT s.sale_id, p.property_title, c.customer_name, s.sale_price, s.payment_status
FROM sales s
JOIN properties p ON s.property_id = p.property_id
JOIN customers c ON s.customer_id = c.customer_id
WHERE s.payment_status = 'Pending';

-- Q10. Show monthly sales revenue for 2026.
SELECT DATE_FORMAT(sale_date, '%Y-%m') AS sales_month,
       SUM(sale_price) AS monthly_revenue
FROM sales
WHERE YEAR(sale_date) = 2026
GROUP BY DATE_FORMAT(sale_date, '%Y-%m')
ORDER BY sales_month;
