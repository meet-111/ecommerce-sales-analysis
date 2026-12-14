-- =========================================
-- TABLE 1: CUSTOMERS
-- =========================================

CREATE TABLE customers (

    customer_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    customer_name VARCHAR(100) NOT NULL,

    email VARCHAR(150) UNIQUE NOT NULL,

    phone VARCHAR(15),

    city VARCHAR(100),

    registration_date DATE DEFAULT CURRENT_DATE

);

-- =========================================
-- TABLE 2: CATEGORIES
-- =========================================

CREATE TABLE categories (

    category_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    category_name VARCHAR(100) UNIQUE NOT NULL,

    description TEXT

);

-- =========================================
-- TABLE 3: PRODUCTS
-- =========================================

CREATE TABLE products (

    product_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    product_name VARCHAR(150) NOT NULL,

    category_id INT NOT NULL,

    price NUMERIC(10,2) NOT NULL CHECK (price >= 0),

    stock_quantity INT NOT NULL DEFAULT 0 CHECK (stock_quantity >= 0),

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_product_category

        FOREIGN KEY (category_id)

        REFERENCES categories(category_id)

);

-- =========================================
-- TABLE 4: ORDERS
-- =========================================

CREATE TABLE orders (

    order_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    customer_id INT NOT NULL,

    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    status VARCHAR(30) NOT NULL DEFAULT 'Pending',

    shipping_address TEXT,

    CONSTRAINT fk_order_customer

        FOREIGN KEY (customer_id)

        REFERENCES customers(customer_id),

    CONSTRAINT chk_order_status

        CHECK (
            status IN (
                'Pending',
                'Processing',
                'Shipped',
                'Delivered',
                'Cancelled'
            )
        )

);

-- =========================================
-- TABLE 5: ORDER_ITEMS
-- =========================================

CREATE TABLE order_items (

    order_item_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    order_id INT NOT NULL,

    product_id INT NOT NULL,

    quantity INT NOT NULL CHECK (quantity > 0),

    unit_price NUMERIC(10,2) NOT NULL CHECK (unit_price >= 0),

    CONSTRAINT fk_item_order

        FOREIGN KEY (order_id)

        REFERENCES orders(order_id),

    CONSTRAINT fk_item_product

        FOREIGN KEY (product_id)

        REFERENCES products(product_id),

    CONSTRAINT uq_order_product

        UNIQUE (order_id, product_id)

);

-- =========================================
-- TABLE 6: PAYMENTS
-- =========================================

CREATE TABLE payments (

    payment_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    order_id INT NOT NULL,

    payment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    amount NUMERIC(10,2) NOT NULL CHECK (amount > 0),

    payment_method VARCHAR(30) NOT NULL,

    payment_status VARCHAR(30) NOT NULL DEFAULT 'Pending',

    CONSTRAINT fk_payment_order

        FOREIGN KEY (order_id)

        REFERENCES orders(order_id),

    CONSTRAINT chk_payment_method

        CHECK (
            payment_method IN (
                'UPI',
                'Credit Card',
                'Debit Card',
                'Net Banking',
                'Cash on Delivery'
            )
        ),

    CONSTRAINT chk_payment_status

        CHECK (
            payment_status IN (
                'Pending',
                'Successful',
                'Failed',
                'Refunded'
            )
        )

);