-- =========================================
-- PHASE 4: SQL ANALYSIS
-- STEP 11: FIND DELIVERED ORDERS
-- =========================================

SELECT
    order_id,
    customer_id,
    order_date,
    status
FROM orders
WHERE status = 'Delivered'
ORDER BY order_date DESC;

-- STEP 12: COUNT ORDERS BY STATUS

SELECT
    status,
    COUNT(*) AS total_orders
FROM orders
GROUP BY status
ORDER BY total_orders DESC;


-- STEP 13: TOTAL REVENUE BY PRODUCT
	
SELECT
    product_id,
    SUM(quantity * unit_price) AS total_revenue
FROM order_items
GROUP BY product_id
ORDER BY total_revenue DESC;


-- STEP 14: AVERAGE ORDER VALUE

SELECT
    AVG(order_total) AS average_order_value
FROM (
    SELECT
        order_id,
        SUM(quantity * unit_price) AS order_total
    FROM order_items
    GROUP BY order_id
) AS order_summary;


-- STEP 15: MINIMUM ORDER VALUE

SELECT
    MIN(order_total) AS minimum_order_value
FROM (
    SELECT
        order_id,
        SUM(quantity * unit_price) AS order_total
    FROM order_items
    GROUP BY order_id
) AS order_summary;


-- STEP 16: CUSTOMERS WITH MORE THAN 3 ORDERS

SELECT
    customer_id,
    COUNT(*) AS total_orders
FROM orders
GROUP BY customer_id
HAVING COUNT(*) > 3
ORDER BY total_orders DESC;


-- STEP 17: FIND UNIQUE CUSTOMER CITIES

SELECT DISTINCT
    city
FROM customers
ORDER BY city ASC;


-- STEP 18: TOP 5 CUSTOMERS BY ORDER COUNT

SELECT
    customer_id,
    COUNT(*) AS total_orders
FROM orders
GROUP BY customer_id
ORDER BY total_orders DESC
LIMIT 5;


-- STEP 19: FILTER PRODUCTS USING AND

SELECT
    product_id,
    product_name,
    price,
    stock_quantity
FROM products
WHERE price > 10000
AND stock_quantity > 0
ORDER BY price DESC;


-- STEP 20: PRODUCTS WITHIN A PRICE RANGE

SELECT
    product_id,
    product_name,
    price
FROM products
WHERE price BETWEEN 5000 AND 30000
ORDER BY price ASC;


-- STEP 21: FILTER ORDERS USING IN

SELECT
    order_id,
    customer_id,
    order_date,
    status
FROM orders
WHERE status IN ('Delivered', 'Shipped', 'Processing')
ORDER BY order_date DESC;


-- STEP 22: SEARCH PRODUCTS USING ILIKE

SELECT
    product_id,
    product_name,
    price
FROM products
WHERE product_name ILIKE '%Samsung%';


-- STEP 23: FIND CUSTOMERS WITH MISSING PHONE NUMBERS

SELECT
    customer_id,
    customer_name,
    email,
    phone
FROM customers
WHERE phone IS NULL;


-- STEP 24: CLASSIFY PRODUCTS BASED ON STOCK

SELECT
    product_id,
    product_name,
    stock_quantity,

    CASE
        WHEN stock_quantity >= 20 THEN 'High Stock'
        WHEN stock_quantity >= 10 THEN 'Medium Stock'
        ELSE 'Low Stock'
    END AS stock_status

FROM products
ORDER BY stock_quantity DESC;


-- STEP 25: HANDLE NULL VALUES USING COALESCE

SELECT
    customer_id,
    customer_name,
    COALESCE(phone, 'Not Provided') AS phone_number
FROM customers;


-- STEP 26: INNER JOIN CUSTOMERS AND ORDERS

SELECT
    o.order_id,
    c.customer_name,
    o.order_date,
    o.status
FROM orders o
INNER JOIN customers c
    ON o.customer_id = c.customer_id
ORDER BY o.order_date DESC;


-- STEP 27: JOIN THREE TABLES

SELECT
    o.order_id,
    c.customer_name,
    o.order_date,
    o.status,
    p.amount AS payment_amount,
    p.payment_method
FROM orders o

INNER JOIN customers c
    ON o.customer_id = c.customer_id

INNER JOIN payments p
    ON o.order_id = p.order_id

ORDER BY o.order_date DESC;


-- STEP 28: LEFT JOIN CUSTOMERS AND ORDERS

SELECT
    c.customer_id,
    c.customer_name,
    o.order_id,
    o.status
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
ORDER BY c.customer_id;


-- STEP 29: CUSTOMERS WITHOUT ORDERS

SELECT
    c.customer_id,
    c.customer_name
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;


-- STEP 30: PRODUCT COUNT BY CATEGORY

SELECT
    c.category_name,
    COUNT(p.product_id) AS total_products,
    ROUND(AVG(p.price), 2) AS average_price
FROM categories c
LEFT JOIN products p
    ON c.category_id = p.category_id
GROUP BY c.category_id, c.category_name
ORDER BY total_products DESC;


-- STEP 31: REVENUE BY CATEGORY

SELECT
    c.category_name,
    SUM(oi.quantity * oi.unit_price) AS total_revenue
FROM categories c
INNER JOIN products p
    ON c.category_id = p.category_id
INNER JOIN order_items oi
    ON p.product_id = oi.product_id
INNER JOIN orders o
    ON oi.order_id = o.order_id
WHERE o.status <> 'Cancelled'
GROUP BY c.category_name
ORDER BY total_revenue DESC;


-- STEP 32: TOP 5 BEST-SELLING PRODUCTS

SELECT
    p.product_name,
    SUM(oi.quantity) AS units_sold,
    SUM(oi.quantity * oi.unit_price) AS total_revenue
FROM products p
INNER JOIN order_items oi
    ON p.product_id = oi.product_id
INNER JOIN orders o
    ON oi.order_id = o.order_id
WHERE o.status <> 'Cancelled'
GROUP BY p.product_id, p.product_name
ORDER BY units_sold DESC
LIMIT 5;


-- STEP 33: CUSTOMER PURCHASE ANALYSIS

SELECT
    c.customer_id,
    c.customer_name,
    COUNT(DISTINCT o.order_id) AS total_orders,
    SUM(oi.quantity * oi.unit_price) AS total_spent
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
INNER JOIN order_items oi
    ON o.order_id = oi.order_id
WHERE o.status <> 'Cancelled'
GROUP BY c.customer_id, c.customer_name
ORDER BY total_spent DESC;


-- STEP 34: MONTHLY SALES ANALYSIS

SELECT
    DATE_TRUNC('month', o.order_date)::DATE AS sales_month,
    COUNT(DISTINCT o.order_id) AS total_orders,
    SUM(oi.quantity * oi.unit_price) AS monthly_revenue
FROM orders o
INNER JOIN order_items oi
    ON o.order_id = oi.order_id
WHERE o.status <> 'Cancelled'
GROUP BY DATE_TRUNC('month', o.order_date)
ORDER BY sales_month;