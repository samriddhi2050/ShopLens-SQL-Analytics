-- =====================================
-- STEP 2: INSERT CUSTOMERS
-- =====================================

INSERT INTO customers (name, email, city, phone)
VALUES
('Rahul Sharma', 'rahul@gmail.com', 'Kolkata', '9876543210'),
('Priya Das', 'priya@gmail.com', 'Bankura', '9876543211'),
('Amit Roy', 'amit@gmail.com', 'Delhi', '9876543212'),
('Sneha Gupta', 'sneha@gmail.com', 'Mumbai', '9876543213'),
('Arjun Singh', 'arjun@gmail.com', 'Kolkata', '9876543214'),
('Riya Sen', 'riya@gmail.com', 'Bangalore', '9876543215'),
('Karan Mehta', 'karan@gmail.com', 'Delhi', '9876543216'),
('Ananya Bose', 'ananya@gmail.com', 'Bankura', '9876543217'),
('Vikash Kumar', 'vikash@gmail.com', 'Chennai', '9876543218'),
('Neha Paul', 'neha@gmail.com', 'Mumbai', '9876543219'),
('Sourav Ghosh', 'sourav@gmail.com', 'Kolkata', '9876543220'),
('Pooja Roy', 'pooja@gmail.com', 'Hyderabad', '9876543221'),
('Rohan Das', 'rohan@gmail.com', 'Pune', '9876543222'),
('Megha Sharma', 'megha@gmail.com', 'Delhi', '9876543223'),
('Aditya Sen', 'aditya@gmail.com', 'Bankura', '9876543224');

-- =====================================
-- STEP 3: INSERT PRODUCTS
-- =====================================

INSERT INTO products
(product_name, category, price, stock)
VALUES

-- Electronics (5 products)
('Laptop', 'Electronics', 55000, 10),
('Smartphone', 'Electronics', 25000, 20),
('Headphones', 'Electronics', 2000, 35),
('Smart Watch', 'Electronics', 5000, 15),
('Keyboard', 'Electronics', 1500, 30),

-- Fashion (5 products)
('T-Shirt', 'Fashion', 599, 50),
('Jeans', 'Fashion', 1499, 25),
('Sneakers', 'Fashion', 2999, 20),
('Jacket', 'Fashion', 2499, 15),
('Handbag', 'Fashion', 1999, 18),

-- Home & Kitchen (5 products)
('Mixer Grinder', 'Home & Kitchen', 3500, 12),
('Electric Kettle', 'Home & Kitchen', 1200, 25),
('Dinner Set', 'Home & Kitchen', 2200, 10),
('Table Lamp', 'Home & Kitchen', 999, 30),
('Cookware Set', 'Home & Kitchen', 4500, 8),

-- Books (5 products)
('SQL Basics', 'Books', 450, 40),
('Python Programming', 'Books', 650, 35),
('Data Structures', 'Books', 550, 30),
('Artificial Intelligence', 'Books', 800, 20),
('Computer Networks', 'Books', 500, 25);

-- =====================================
-- STEP 4: INSERT 40 ORDERS
-- =====================================

INSERT INTO orders
(customer_id, product_id, quantity, order_date, status)
VALUES
(1, 1, 1, '2026-01-05', 'Delivered'),
(2, 2, 2, '2026-01-06', 'Delivered'),
(3, 3, 1, '2026-01-07', 'Shipped'),
(4, 4, 1, '2026-01-08', 'Pending'),
(5, 5, 2, '2026-01-09', 'Delivered'),
(6, 6, 3, '2026-01-10', 'Delivered'),
(7, 7, 1, '2026-01-11', 'Shipped'),
(8, 8, 2, '2026-01-12', 'Pending'),
(9, 9, 1, '2026-01-13', 'Delivered'),
(10, 10, 1, '2026-01-14', 'Delivered'),

(11, 11, 1, '2026-01-15', 'Shipped'),
(12, 12, 2, '2026-01-16', 'Delivered'),
(13, 13, 1, '2026-01-17', 'Pending'),
(14, 14, 2, '2026-01-18', 'Delivered'),
(15, 15, 1, '2026-01-19', 'Shipped'),
(1, 16, 2, '2026-01-20', 'Delivered'),
(2, 17, 1, '2026-01-21', 'Delivered'),
(3, 18, 3, '2026-01-22', 'Pending'),
(4, 19, 1, '2026-01-23', 'Shipped'),
(5, 20, 2, '2026-01-24', 'Delivered'),

(6, 1, 1, '2026-01-25', 'Delivered'),
(7, 2, 1, '2026-01-26', 'Pending'),
(8, 3, 2, '2026-01-27', 'Shipped'),
(9, 4, 1, '2026-01-28', 'Delivered'),
(10, 5, 3, '2026-01-29', 'Delivered'),
(11, 6, 2, '2026-01-30', 'Pending'),
(12, 7, 1, '2026-02-01', 'Shipped'),
(13, 8, 1, '2026-02-02', 'Delivered'),
(14, 9, 2, '2026-02-03', 'Delivered'),
(15, 10, 1, '2026-02-04', 'Pending'),

(1, 11, 2, '2026-02-05', 'Delivered'),
(2, 12, 1, '2026-02-06', 'Shipped'),
(3, 13, 2, '2026-02-07', 'Delivered'),
(4, 14, 1, '2026-02-08', 'Pending'),
(5, 15, 1, '2026-02-09', 'Delivered'),
(6, 16, 3, '2026-02-10', 'Shipped'),
(7, 17, 2, '2026-02-11', 'Delivered'),
(8, 18, 1, '2026-02-12', 'Pending'),
(9, 19, 2, '2026-02-13', 'Delivered'),
(10, 20, 1, '2026-02-14', 'Shipped');