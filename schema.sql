CREATE TABLE categories (
    category_id   SERIAL        PRIMARY KEY,
    category_name VARCHAR(100)  NOT NULL,
    description   TEXT
);

-- 2. CUSTOMERS
CREATE TABLE customers (
    customer_id SERIAL       PRIMARY KEY,
    name        VARCHAR(150) NOT NULL,
    email       VARCHAR(150) NOT NULL UNIQUE,
    city        VARCHAR(100),
    join_date   DATE,
    is_member   SMALLINT     DEFAULT 0 CHECK (is_member IN (0, 1))
);

-- 3. PRODUCTS
CREATE TABLE products (
    product_id   SERIAL        PRIMARY KEY,
    product_name VARCHAR(200)  NOT NULL,
    category_id  INT           NOT NULL REFERENCES categories(category_id),
    price        NUMERIC(12,2) NOT NULL CHECK (price >= 0),
    stock        INT           NOT NULL DEFAULT 0 CHECK (stock >= 0)
);

-- 4. ORDERS
CREATE TABLE orders (
    order_id       SERIAL      PRIMARY KEY,
    customer_id    INT         NOT NULL REFERENCES customers(customer_id),
    order_date     DATE        NOT NULL DEFAULT CURRENT_DATE,
    status         VARCHAR(20) NOT NULL DEFAULT 'pending'
                               CHECK (status IN ('pending','shipped','completed','cancelled')),
    payment_method VARCHAR(30) CHECK (payment_method IN ('transfer','cod','ewallet','credit_card'))
);

-- 5. ORDER_ITEMS
CREATE TABLE order_items (
    item_id    SERIAL        PRIMARY KEY,
    order_id   INT           NOT NULL REFERENCES orders(order_id),
    product_id INT           NOT NULL REFERENCES products(product_id),
    quantity   INT           NOT NULL CHECK (quantity > 0),
    unit_price NUMERIC(12,2) NOT NULL CHECK (unit_price >= 0),
    subtotal   NUMERIC(14,2) GENERATED ALWAYS AS (quantity * unit_price) STORED
);

