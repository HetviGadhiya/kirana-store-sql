-- Task 1: Insert first product

INSERT INTO products
(product_id, product_name, category, unit_price, stock_qty, expiry_date, supplier_id)
VALUES
(1, 'Tata Salt', 'Grocery', 25, 100, '2027-06-15', 1);

-- Task 1.2: Insert remaining 24 products

INSERT INTO products
(product_id, product_name, category, unit_price, stock_qty, expiry_date, supplier_id)
VALUES
(2, 'Amul Milk Powder', 'Dairy', 180, 50, '2025-11-15', 2),
(3, 'Fortune Oil', 'Oils', 150, 80, '2025-12-10', 3),
(4, 'Mustard Oil', 'Oils', 190, 60, '2027-08-20', 3),
(5, 'Parle Biscuits', 'Snacks', 20, 120, '2027-05-10', 4),
(6, 'Maggi Noodles', 'Snacks', 15, 0, '2027-04-15', 4),
(7, 'Sugar', 'Grocery', 45, 100, '2027-09-10', 1),
(8, 'Basmati Rice', 'Grocery', 120, 70, '2027-10-20', 1),
(9, 'Toor Dal', 'Pulses', 110, 90, '2027-07-15', 5),
(10, 'Moong Dal', 'Pulses', 95, 0, '2027-08-12', 5),
(11, 'Amul Butter', 'Dairy', 60, 45, '2027-06-20', 2),
(12, 'Ghee', 'Dairy', 350, 30, '2027-11-10', 2),
(13, 'Groundnut Oil', 'Oils', 210, 55, '2027-09-15', 3),
(14, 'Sunflower Oil', 'Oils', 175, 0, '2027-10-12', 3),
(15, 'Tea Powder', 'Beverages', 180, 65, '2027-12-15', 6),
(16, 'Coffee Powder', 'Beverages', 250, 40, '2027-11-20', 6),
(17, 'Chana Dal', 'Pulses', 85, 75, '2027-08-25', 5),
(18, 'Besan', 'Grocery', 70, 90, '2027-09-30', 1),
(19, 'Tomato Ketchup', 'Sauces', 95, 50, '2027-07-20', 4),
(20, 'Jam', 'Sauces', 110, 35, '2027-06-25', 4),
(21, 'Coconut Oil', 'Oils', 140, 65, '2027-10-30', 3),
(22, 'Poha', 'Grocery', 40, 100, '2027-08-15', 1),
(23, 'Corn Flakes', 'Snacks', 160, 0, '2027-12-10', 6),
(24, 'Red Chilli Powder', 'Spices', 65, 85, '2027-09-18', 5),
(25, 'Turmeric Powder', 'Spices', 55, 95, '2027-11-25', 5);

-- Task 1.3:
SELECT COUNT(*) FROM products;

-- Task 2: Insert 6 suppliers

INSERT INTO suppliers
(supplier_id, supplier_name, city, credit_days, last_delivery_date)
VALUES
(1, 'Shree Traders', 'Ahmedabad', 15, '2026-01-15'),
(2, 'Amul Distributors', 'Anand', 30, '2026-02-10'),
(3, 'Fortune Suppliers', 'Surat', 20, '2026-03-12'),
(4, 'Parle Agency', 'Vadodara', 10, '2026-04-18'),
(5, 'Gujarat Foods', 'Rajkot', 45, '2026-05-20'),
(6, 'Fresh Mart', 'Ahmedabad', 0, '2026-06-25');

-- Task 2.2:
SELECT COUNT(*) FROM suppliers;

-- Task 3.1: Check Oils products before updating

SELECT * FROM products
WHERE category = 'Oils';

-- Increase Oils product prices by 8%

UPDATE products
SET unit_price = unit_price * 1.08
WHERE category = 'Oils';

-- Task 3.2: Check products with zero stock

SELECT * FROM products
WHERE stock_qty = 0;

-- Set zero stock to 100

UPDATE products
SET stock_qty = 100
WHERE stock_qty = 0;

-- Task 3.3: Check supplier before changing city

SELECT * FROM suppliers
WHERE supplier_id = 1;

-- Change supplier city

UPDATE suppliers
SET city = 'Mumbai'
WHERE supplier_id = 1;

-- Task 4.1: Set two more products as expired

UPDATE products
SET expiry_date = '2025-08-20'
WHERE product_id = 4;

UPDATE products
SET expiry_date = '2025-10-15'
WHERE product_id = 5;

-- Task 4.2: Check expired products before deleting

SELECT * FROM products
WHERE product_id > 0
AND expiry_date < '2026-01-01';

-- Task 4.3: Delete expired products

DELETE FROM products
WHERE product_id > 0
AND expiry_date < '2026-01-01';

-- Task 4.4: Check final products count

SELECT COUNT(*) FROM products;