# Kirana Store SQL Project

## About
This is a beginner-level MySQL project for a fictional kirana store named Shree Kirana Store.

The project focuses on creating database tables and managing product and supplier records using basic SQL queries.

## Database
- Database Name: `kirana_db`
- SQL Files: `kirana_setup.sql`, `kirana_data.sql`

## Tables
1. **products** – Stores product details like name, category, price, stock and expiry date.
2. **suppliers** – Stores supplier name, city, credit days and last delivery date.

## Concepts Used
- CREATE DATABASE
- DROP DATABASE
- CREATE TABLE
- PRIMARY KEY
- VARCHAR and DECIMAL
- INT and DATE
- SHOW DATABASES
- SHOW TABLES
- DESCRIBE
- INSERT INTO
- Multi-row INSERT
- SELECT and COUNT()
- WHERE
- UPDATE and SET
- DELETE

## Tasks Completed

### Task 1: Insert Products
- Inserted 25 products into the products table.
- Added at least 5 categories, including Oils.
- Used single-row and multi-row INSERT statements.
- Checked the total product count.

### Task 2: Insert Suppliers
- Inserted 6 suppliers using a multi-row INSERT statement.
- Added suppliers from 5 different cities.
- Checked the total supplier count.

### Task 3: Update Records
- Increased Oils category prices by 8%.
- Updated zero stock products to 100.
- Changed the city of one supplier.

### Task 4: Delete Expired Products
- Checked products with expiry dates before 2026-01-01.
- Deleted 4 expired products.
- Verified the final product count.

## Final Results

| Description | Count |
|---|---:|
| Products Initially Inserted | 25 |
| Suppliers Inserted | 6 |
| Expired Products Deleted | 4 |
| Final Products Remaining | 21 |

## Error Handling Practice
Practiced two intentional SQL syntax errors:
- Missing comma
- Incorrect data type spelling (VARCHR instead of VARCHAR)

Both failed queries and their error messages are saved as comments in the SQL file.

## Tools Used
- MySQL / MariaDB
- phpMyAdmin
- XAMPP
- Visual Studio Code
