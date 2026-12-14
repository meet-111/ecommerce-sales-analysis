-- STEP 42: FINAL DATABASE VALIDATION

-- 1. Check total customers
SELECT COUNT(*) AS total_customers
FROM customers;

-- 2. Check total products
SELECT COUNT(*) AS total_products
FROM products;

-- 3. Check total orders
SELECT COUNT(*) AS total_orders
FROM orders;

-- 4. Check total order items
SELECT COUNT(*) AS total_order_items
FROM order_items;

-- 5. Check total payments
SELECT COUNT(*) AS total_payments
FROM payments;

-- 6. Check duplicate customer emails
SELECT
    email,
    COUNT(*)
FROM customers
GROUP BY email
HAVING COUNT(*) > 1;

-- 7. Check orders without payment records
SELECT o.order_id
FROM orders o
LEFT JOIN payments p
    ON o.order_id = p.order_id
WHERE p.payment_id IS NULL;

-- 8. Check order totals against payment amounts
SELECT
    o.order_id,
    SUM(oi.quantity * oi.unit_price) AS order_total,
    SUM(p.amount) AS payment_total
FROM orders o
INNER JOIN order_items oi
    ON o.order_id = oi.order_id
INNER JOIN payments p
    ON o.order_id = p.order_id
GROUP BY o.order_id
HAVING SUM(oi.quantity * oi.unit_price) <> SUM(p.amount);