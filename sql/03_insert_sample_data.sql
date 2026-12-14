-- =========================================
-- STEP 1: INSERT CATEGORIES
-- =========================================

INSERT INTO categories (category_name, description)
VALUES
('Electronics', 'Electronic devices and gadgets'),
('Clothing', 'Men and women clothing'),
('Home Appliances', 'Appliances for everyday use'),
('Books', 'Educational and entertainment books'),
('Accessories', 'Mobile and computer accessories'),
('Sports', 'Sports and fitness products');


-- =========================================
-- STEP 2: INSERT CUSTOMERS
-- =========================================

INSERT INTO customers
(customer_name, email, phone, city, registration_date)
VALUES

('Rahul Sharma', 'rahul@gmail.com', '9876543210', 'Mumbai', '2026-01-10'),

('Priya Patel', 'priya@gmail.com', '9876543211', 'Ahmedabad', '2026-01-15'),

('Amit Verma', 'amit@gmail.com', '9876543212', 'Delhi', '2026-02-01'),

('Sneha Desai', 'sneha@gmail.com', '9876543213', 'Pune', '2026-02-10'),

('Rohan Mehta', 'rohan@gmail.com', '9876543214', 'Mumbai', '2026-02-15'),

('Ananya Shah', 'ananya@gmail.com', '9876543215', 'Surat', '2026-03-01'),

('Karan Singh', 'karan@gmail.com', '9876543216', 'Bangalore', '2026-03-05'),

('Neha Joshi', 'neha@gmail.com', '9876543217', 'Pune', '2026-03-10'),

('Arjun Rao', 'arjun@gmail.com', '9876543218', 'Hyderabad', '2026-03-15'),

('Meera Iyer', 'meera@gmail.com', '9876543219', 'Chennai', '2026-04-01'),

('Vikram Nair', 'vikram@gmail.com', '9876543220', 'Kochi', '2026-04-05'),

('Ishita Kapoor', 'ishita@gmail.com', '9876543221', 'Delhi', '2026-04-10');



-- =========================================
-- STEP 3: INSERT PRODUCTS
-- =========================================

INSERT INTO products
(product_name, category_id, price, stock_quantity)
VALUES

-- ELECTRONICS (Category ID: 1)
('Samsung Galaxy Smartphone', 1, 24999.00, 50),
('Apple iPhone 15', 1, 59999.00, 25),
('HP Laptop', 1, 55999.00, 20),
('Samsung Tablet', 1, 18999.00, 35),
('Sony Smart Television', 1, 42999.00, 15),

-- CLOTHING (Category ID: 2)
('Men Cotton T-Shirt', 2, 599.00, 100),
('Women Denim Jeans', 2, 1499.00, 75),
('Men Casual Shirt', 2, 999.00, 80),
('Women Winter Jacket', 2, 2499.00, 40),
('Sports Track Pants', 2, 899.00, 60),

-- HOME APPLIANCES (Category ID: 3)
('LG Refrigerator', 3, 28999.00, 15),
('Philips Mixer Grinder', 3, 3499.00, 30),
('Samsung Washing Machine', 3, 22999.00, 12),
('Electric Kettle', 3, 1299.00, 45),
('Microwave Oven', 3, 8999.00, 18),

-- BOOKS (Category ID: 4)
('Python Programming Book', 4, 699.00, 100),
('SQL for Beginners', 4, 499.00, 120),
('Data Structures and Algorithms', 4, 899.00, 70),
('Business Management Guide', 4, 599.00, 50),
('Machine Learning Handbook', 4, 1099.00, 40),

-- ACCESSORIES (Category ID: 5)
('Wireless Mouse', 5, 799.00, 80),
('Mechanical Keyboard', 5, 2499.00, 35),
('Bluetooth Headphones', 5, 1999.00, 60),
('USB-C Hub', 5, 1499.00, 45),
('Laptop Backpack', 5, 1299.00, 55),

-- SPORTS (Category ID: 6)
('Football', 6, 899.00, 50),
('Cricket Bat', 6, 1999.00, 30),
('Yoga Mat', 6, 699.00, 65),
('Adjustable Dumbbells', 6, 3499.00, 20),
('Skipping Rope', 6, 299.00, 100)

RETURNING product_id, product_name, category_id, price;


-- =========================================
-- STEP 4: INSERT ORDERS
-- =========================================

INSERT INTO orders
(customer_id, order_date, status, shipping_address)
VALUES

(1, '2026-11-01 10:30:00', 'Delivered', 'Andheri West, Mumbai'),
(2, '2026-11-02 11:15:00', 'Delivered', 'Navrangpura, Ahmedabad'),
(3, '2026-11-03 14:20:00', 'Shipped', 'Connaught Place, Delhi'),
(4, '2026-11-04 09:45:00', 'Delivered', 'Hinjewadi, Pune'),
(5, '2026-11-05 16:30:00', 'Pending', 'Bandra, Mumbai'),
(6, '2026-11-06 12:10:00', 'Cancelled', 'Adajan, Surat'),
(7, '2026-11-07 13:25:00', 'Delivered', 'Whitefield, Bangalore'),
(8, '2026-11-08 15:40:00', 'Processing', 'Kothrud, Pune'),
(9, '2026-11-09 17:00:00', 'Delivered', 'Madhapur, Hyderabad'),
(10, '2026-11-10 10:00:00', 'Shipped', 'T Nagar, Chennai'),
(11, '2026-11-11 11:30:00', 'Delivered', 'Marine Drive, Kochi'),
(12, '2026-11-12 14:45:00', 'Pending', 'Dwarka, Delhi'),

(1, '2026-11-13 09:20:00', 'Delivered', 'Andheri West, Mumbai'),
(2, '2026-11-14 12:35:00', 'Processing', 'Navrangpura, Ahmedabad'),
(3, '2026-11-15 15:10:00', 'Delivered', 'Connaught Place, Delhi'),
(4, '2026-11-16 16:25:00', 'Cancelled', 'Hinjewadi, Pune'),
(5, '2026-11-17 10:40:00', 'Shipped', 'Bandra, Mumbai'),
(6, '2026-11-18 13:50:00', 'Delivered', 'Adajan, Surat'),
(7, '2026-11-19 11:15:00', 'Pending', 'Whitefield, Bangalore'),
(8, '2026-11-20 14:30:00', 'Delivered', 'Kothrud, Pune'),
(9, '2026-11-21 17:20:00', 'Processing', 'Madhapur, Hyderabad'),
(10, '2026-11-22 09:55:00', 'Delivered', 'T Nagar, Chennai'),
(11, '2026-11-23 12:45:00', 'Shipped', 'Marine Drive, Kochi'),
(12, '2026-11-24 15:30:00', 'Delivered', 'Dwarka, Delhi'),

(1, '2026-11-25 10:10:00', 'Delivered', 'Andheri West, Mumbai'),
(2, '2026-11-26 11:40:00', 'Cancelled', 'Navrangpura, Ahmedabad'),
(3, '2026-11-27 14:15:00', 'Delivered', 'Connaught Place, Delhi'),
(4, '2026-11-28 16:50:00', 'Pending', 'Hinjewadi, Pune'),
(5, '2026-11-29 09:35:00', 'Delivered', 'Bandra, Mumbai'),
(6, '2026-11-30 13:20:00', 'Shipped', 'Adajan, Surat'),

(7, '2026-12-01 10:25:00', 'Delivered', 'Whitefield, Bangalore'),
(8, '2026-12-02 12:15:00', 'Delivered', 'Kothrud, Pune'),
(9, '2026-12-03 15:45:00', 'Pending', 'Madhapur, Hyderabad'),
(10, '2026-12-04 17:10:00', 'Processing', 'T Nagar, Chennai'),
(11, '2026-12-05 09:50:00', 'Delivered', 'Marine Drive, Kochi'),
(12, '2026-12-06 11:35:00', 'Shipped', 'Dwarka, Delhi'),
(1, '2026-12-07 14:20:00', 'Delivered', 'Andheri West, Mumbai'),
(2, '2026-12-08 16:40:00', 'Pending', 'Navrangpura, Ahmedabad');


-- =========================================
-- STEP 5: INSERT ORDER ITEMS
-- =========================================

INSERT INTO order_items
(order_id, product_id, quantity, unit_price)

SELECT
    o.order_id,
    p.product_id,

    ((o.order_id + item.item_number) % 3) + 1 AS quantity,

    p.price AS unit_price

FROM orders o

CROSS JOIN generate_series(1, 3) AS item(item_number)

INNER JOIN products p

    ON p.product_id =
       ((o.order_id + item.item_number * 7 - 1) % 30) + 1

ON CONFLICT (order_id, product_id) DO NOTHING;


-- =========================================
-- STEP 6: INSERT ADDITIONAL CUSTOMERS
-- =========================================

INSERT INTO customers
(customer_name, email, phone, city, registration_date)
SELECT
    'Customer ' || g,
    'customer' || g || '@example.com',
    '90000000' || LPAD(g::TEXT, 2, '0'),
    CASE (g % 6)
        WHEN 0 THEN 'Mumbai'
        WHEN 1 THEN 'Pune'
        WHEN 2 THEN 'Delhi'
        WHEN 3 THEN 'Bangalore'
        WHEN 4 THEN 'Hyderabad'
        ELSE 'Chennai'
    END,
    DATE '2026-01-01' + (g * 3)
FROM generate_series(13, 30) AS g;

-- =========================================
-- STEP 7: INSERT ADDITIONAL ORDERS
-- =========================================

INSERT INTO orders
(customer_id, order_date, status, shipping_address)

SELECT
    ((g - 1) % 30) + 1,

    TIMESTAMP '2026-12-09 09:00:00'
        + (g * INTERVAL '2 hours'),

    CASE (g % 5)
        WHEN 0 THEN 'Pending'
        WHEN 1 THEN 'Processing'
        WHEN 2 THEN 'Shipped'
        WHEN 3 THEN 'Delivered'
        ELSE 'Cancelled'
    END,

    CASE (g % 5)
        WHEN 0 THEN 'Mumbai, Maharashtra'
        WHEN 1 THEN 'Pune, Maharashtra'
        WHEN 2 THEN 'Delhi, India'
        WHEN 3 THEN 'Bangalore, Karnataka'
        ELSE 'Hyderabad, Telangana'
    END

FROM generate_series(1, 62) AS g;


-- =========================================
-- STEP 8: INSERT ORDER ITEMS FOR NEW ORDERS
-- =========================================

INSERT INTO order_items
(order_id, product_id, quantity, unit_price)

SELECT
    o.order_id,
    p.product_id,
    ((o.order_id + item.item_number) % 3) + 1,
    p.price

FROM orders o

CROSS JOIN generate_series(1, 3) AS item(item_number)

INNER JOIN products p
    ON p.product_id =
       ((o.order_id + item.item_number * 7 - 1) % 30) + 1

ON CONFLICT (order_id, product_id) DO NOTHING;


-- =========================================
-- STEP 9: INSERT PAYMENT RECORDS
-- =========================================

INSERT INTO payments
(order_id, amount, payment_method, payment_status)

SELECT
    o.order_id,

    SUM(oi.quantity * oi.unit_price) AS amount,

    CASE (o.order_id % 5)
        WHEN 0 THEN 'UPI'
        WHEN 1 THEN 'Credit Card'
        WHEN 2 THEN 'Debit Card'
        WHEN 3 THEN 'Net Banking'
        ELSE 'Cash on Delivery'
    END,

    CASE
        WHEN o.status = 'Cancelled' THEN 'Refunded'
        WHEN o.status = 'Pending' THEN 'Pending'
        ELSE 'Successful'
    END

FROM orders o

INNER JOIN order_items oi
    ON o.order_id = oi.order_id

WHERE NOT EXISTS (
    SELECT 1
    FROM payments p
    WHERE p.order_id = o.order_id
)

GROUP BY o.order_id, o.status;