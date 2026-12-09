-- Kirana Store Database

-- Create database
CREATE DATABASE kirana_db;

-- Task 2: Create products table

CREATE TABLE products
(
    product_id INT PRIMARY KEY,
    product_name VARCHAR(60) NOT NULL,
    category VARCHAR(30),
    unit_price DECIMAL(8,2),
    stock_qty INT,
    expiry_date DATE,
    supplier_id INT
);

-- Task 3: First Failed Attempt
-- Error: Missing comma after supplier_name VARCHAR(40) NOT NULL
-- MySQL Error #1064:
-- You have an error in your SQL syntax near
-- 'VARCHAR(30), credit_days INT, last_delivery_date DATE)'
-- at line 5

-- CREATE TABLE suppliers (
--     supplier_id INT PRIMARY KEY,
--     supplier_name VARCHAR(40) NOT NULL
--     city VARCHAR(30),
--     credit_days INT,
--     last_delivery_date DATE
-- );

-- Task 3: Second Failed Attempt
-- Error: Incorrect data type VARCHR
-- MySQL Error #1064:
-- You have an error in your SQL syntax near
-- '(40) NOT NULL, city VARCHAR(30), credit_days INT)'
-- at line 4

-- CREATE TABLE suppliers (
--     supplier_id INT PRIMARY KEY,
--     supplier_name VARCHR(40) NOT NULL,
--     city VARCHAR(30),
--     credit_days INT,
--     last_delivery_date DATE
-- );

-- Task 4: Show all tables
SHOW TABLES;


-- Show products table structure
DESCRIBE products;