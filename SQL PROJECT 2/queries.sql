SELECT name
FROM sqlite_master
WHERE type = 'table';


SELECT * FROM customers;

SELECT * FROM products;


PRAGMA foreign_keys = ON;

PRAGMA foreign_keys;

CREATE TABLE IF NOT EXISTS order_items (
    order_id INTEGER,
    product_id INTEGER,
    quantity INTEGER NOT NULL,
    unit_price REAL NOT NULL,

    FOREIGN KEY (order_id)
        REFERENCES orders(order_id),

    FOREIGN KEY (product_id)
        REFERENCES products(product_id),

    CHECK (quantity > 0)
);


-- Insert sample records only if they do not already exist

INSERT INTO order_items
(order_id, product_id, quantity, unit_price)
SELECT 1, 1, 2, 500
WHERE EXISTS (SELECT 1 FROM orders WHERE order_id = 1)
AND EXISTS (SELECT 1 FROM products WHERE product_id = 1)
AND NOT EXISTS (
    SELECT 1 FROM order_items
    WHERE order_id = 1 AND product_id = 1
);

INSERT INTO order_items
(order_id, product_id, quantity, unit_price)
SELECT 1, 2, 1, 1000
WHERE EXISTS (SELECT 1 FROM orders WHERE order_id = 1)
AND EXISTS (SELECT 1 FROM products WHERE product_id = 2)
AND NOT EXISTS (
    SELECT 1 FROM order_items
    WHERE order_id = 1 AND product_id = 2
);

INSERT INTO order_items
(order_id, product_id, quantity, unit_price)
SELECT 2, 1, 1, 500
WHERE EXISTS (SELECT 1 FROM orders WHERE order_id = 2)
AND EXISTS (SELECT 1 FROM products WHERE product_id = 1)
AND NOT EXISTS (
    SELECT 1 FROM order_items
    WHERE order_id = 2 AND product_id = 1
);

INSERT INTO order_items
(order_id, product_id, quantity, unit_price)
SELECT 2, 3, 2, 1500
WHERE EXISTS (SELECT 1 FROM orders WHERE order_id = 2)
AND EXISTS (SELECT 1 FROM products WHERE product_id = 3)
AND NOT EXISTS (
    SELECT 1 FROM order_items
    WHERE order_id = 2 AND product_id = 3
);

INSERT INTO order_items
(order_id, product_id, quantity, unit_price)
SELECT 3, 2, 3, 1000
WHERE EXISTS (SELECT 1 FROM orders WHERE order_id = 3)
AND EXISTS (SELECT 1 FROM products WHERE product_id = 2)
AND NOT EXISTS (
    SELECT 1 FROM order_items
    WHERE order_id = 3 AND product_id = 2
);

INSERT INTO order_items
(order_id, product_id, quantity, unit_price)
SELECT 3, 3, 1, 1500
WHERE EXISTS (SELECT 1 FROM orders WHERE order_id = 3)
AND EXISTS (SELECT 1 FROM products WHERE product_id = 3)
AND NOT EXISTS (
    SELECT 1 FROM order_items
    WHERE order_id = 3 AND product_id = 3
);


SELECT * FROM order_items;
 
INSERT INTO order_items
(order_id, product_id, quantity, unit_price)
VALUES (1, 1, 0, 500);

SELECT
    o.order_id,
    c.name AS customer_name,
    p.product_name,
    oi.quantity,
    oi.unit_price,
    oi.quantity * oi.unit_price AS line_total
FROM orders o
INNER JOIN customers c
    ON o.customer_id = c.customer_id
INNER JOIN order_items oi
    ON o.order_id = oi.order_id
INNER JOIN products p
    ON oi.product_id = p.product_id
ORDER BY o.order_id;

SELECT
    p.category,
    SUM(oi.quantity * oi.unit_price) AS total_revenue
FROM order_items oi
INNER JOIN products p
    ON oi.product_id = p.product_id
GROUP BY p.category;

SELECT
    strftime('%Y-%m', o.order_date) AS order_month,
    SUM(oi.quantity * oi.unit_price) AS monthly_revenue
FROM orders o
INNER JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY strftime('%Y-%m', o.order_date)
ORDER BY order_month;


SELECT
    c.customer_id,
    c.name,
    SUM(oi.quantity * oi.unit_price) AS total_spent
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
INNER JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY c.customer_id, c.name
HAVING SUM(oi.quantity * oi.unit_price) > 1000;


SELECT
    p.product_id,
    p.product_name,
    p.category
FROM products p
LEFT JOIN order_items oi
    ON p.product_id = oi.product_id
WHERE oi.product_id IS NULL;