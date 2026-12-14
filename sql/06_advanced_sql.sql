-- STEP 36: PRODUCTS ABOVE AVERAGE PRICE

SELECT
    product_id,
    product_name,
    price
FROM products
WHERE price > (
    SELECT AVG(price)
    FROM products
)
ORDER BY price DESC;

-- STEP 37: CUSTOMER REVENUE USING CTE

WITH customer_revenue AS (
    SELECT
        c.customer_id,
        c.customer_name,
        SUM(oi.quantity * oi.unit_price) AS total_revenue
    FROM customers c
    INNER JOIN orders o
        ON c.customer_id = o.customer_id
    INNER JOIN order_items oi
        ON o.order_id = oi.order_id
    WHERE o.status <> 'Cancelled'
    GROUP BY c.customer_id, c.customer_name
)

SELECT *
FROM customer_revenue
ORDER BY total_revenue DESC;


-- STEP 38: RANK PRODUCTS BY REVENUE

SELECT
    p.product_name,
    SUM(oi.quantity * oi.unit_price) AS total_revenue,

    RANK() OVER (
        ORDER BY SUM(oi.quantity * oi.unit_price) DESC
    ) AS revenue_rank

FROM products p
INNER JOIN order_items oi
    ON p.product_id = oi.product_id
INNER JOIN orders o
    ON oi.order_id = o.order_id
WHERE o.status <> 'Cancelled'
GROUP BY p.product_id, p.product_name;


-- STEP 39: LATEST ORDER PER CUSTOMER

WITH ranked_orders AS (
    SELECT
        order_id,
        customer_id,
        order_date,
        status,

        ROW_NUMBER() OVER (
            PARTITION BY customer_id
            ORDER BY order_date DESC
        ) AS row_num

    FROM orders
)

SELECT *
FROM ranked_orders
WHERE row_num = 1;


-- STEP 40: RUNNING MONTHLY REVENUE

WITH monthly_sales AS (
    SELECT
        DATE_TRUNC('month', o.order_date)::DATE AS sales_month,
        SUM(oi.quantity * oi.unit_price) AS monthly_revenue
    FROM orders o
    INNER JOIN order_items oi
        ON o.order_id = oi.order_id
    WHERE o.status <> 'Cancelled'
    GROUP BY DATE_TRUNC('month', o.order_date)
)

SELECT
    sales_month,
    monthly_revenue,

    SUM(monthly_revenue) OVER (
        ORDER BY sales_month
    ) AS running_revenue

FROM monthly_sales
ORDER BY sales_month;


-- STEP 41: CREATE PRODUCT SALES VIEW

CREATE OR REPLACE VIEW product_sales_summary AS

SELECT
    p.product_id,
    p.product_name,
    SUM(oi.quantity) AS total_units_sold,
    SUM(oi.quantity * oi.unit_price) AS total_revenue

FROM products p
INNER JOIN order_items oi
    ON p.product_id = oi.product_id
INNER JOIN orders o
    ON oi.order_id = o.order_id
WHERE o.status <> 'Cancelled'
GROUP BY p.product_id, p.product_name;

--To retrieve its data:
SELECT *
FROM product_sales_summary
ORDER BY total_revenue DESC;