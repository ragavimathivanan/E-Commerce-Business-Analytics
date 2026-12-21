SELECT current_database();
CREATE SCHEMA IF NOT EXISTS raw;

-- 1. Customers
CREATE TABLE raw.customers (
    customer_id VARCHAR(50),
    customer_unique_id VARCHAR(50),
    customer_zip_code_prefix INT,
    customer_city VARCHAR(100),
    customer_state VARCHAR(10)
);

-- 2. Orders
CREATE TABLE raw.orders (
    order_id VARCHAR(50),
    customer_id VARCHAR(50),
    order_status VARCHAR(30),
    order_purchase_timestamp TIMESTAMP,
    order_approved_at TIMESTAMP,
    order_delivered_carrier_date TIMESTAMP,
    order_delivered_customer_date TIMESTAMP,
    order_estimated_delivery_date TIMESTAMP
);

-- 3. Order Items
CREATE TABLE raw.order_items (
    order_id VARCHAR(50),
    order_item_id INT,
    product_id VARCHAR(50),
    seller_id VARCHAR(50),
    shipping_limit_date TIMESTAMP,
    price NUMERIC(12,2),
    freight_value NUMERIC(12,2)
);

-- 4. Order Payments
CREATE TABLE raw.order_payments (
    order_id VARCHAR(50),
    payment_sequential INT,
    payment_type VARCHAR(50),
    payment_installments INT,
    payment_value NUMERIC(12,2)
);

-- 5. Order Reviews
CREATE TABLE raw.order_reviews (
    review_id VARCHAR(50),
    order_id VARCHAR(50),
    review_score INT,
    review_comment_title TEXT,
    review_comment_message TEXT,
    review_creation_date TIMESTAMP,
    review_answer_timestamp TIMESTAMP
);

-- 6. Products
CREATE TABLE raw.products (
    product_id VARCHAR(50),
    product_category_name VARCHAR(100),
    product_name_lenght INT,
    product_description_lenght INT,
    product_photos_qty INT,
    product_weight_g INT,
    product_length_cm INT,
    product_height_cm INT,
    product_width_cm INT
);

-- 7. Sellers
CREATE TABLE raw.sellers (
    seller_id VARCHAR(50),
    seller_zip_code_prefix INT,
    seller_city VARCHAR(100),
    seller_state VARCHAR(10)
);

-- 8. Geolocation
CREATE TABLE raw.geolocation (
    geolocation_zip_code_prefix INT,
    geolocation_lat DOUBLE PRECISION,
    geolocation_lng DOUBLE PRECISION,
    geolocation_city VARCHAR(100),
    geolocation_state VARCHAR(10)
);

-- 9. Category Translation
CREATE TABLE raw.category_translation (
    product_category_name VARCHAR(100),
    product_category_name_english VARCHAR(100)
);
SELECT table_name
FROM information_schema.tables
WHERE table_schema = 'raw'
ORDER BY table_name;
SELECT schema_name
FROM information_schema.schemata
WHERE schema_name = 'raw';

SELECT *
FROM raw.customers
LIMIT 10;

SELECT *
FROM raw.orders
LIMIT 5;

SELECT *
FROM raw.order_items
LIMIT 10;

SELECT COUNT(*)
FROM raw.customers;

SELECT COUNT(*)
FROM raw.orders;

SELECT 'customers' AS table_name, COUNT(*) AS total_rows
FROM raw.customers

UNION ALL

SELECT 'orders', COUNT(*) FROM raw.orders

UNION ALL

SELECT 'order_items', COUNT(*) FROM raw.order_items

UNION ALL

SELECT 'order_payments', COUNT(*) FROM raw.order_payments

UNION ALL

SELECT 'order_reviews', COUNT(*) FROM raw.order_reviews

UNION ALL

SELECT 'products', COUNT(*) FROM raw.products

UNION ALL

SELECT 'sellers', COUNT(*) FROM raw.sellers

UNION ALL

SELECT 'geolocation', COUNT(*) FROM raw.geolocation

UNION ALL

SELECT 'category_translation', COUNT(*) FROM raw.category_translation;

SELECT
    COUNT(*) AS total_records,
    COUNT(customer_id) AS customer_id_count,
    COUNT(customer_city) AS city_count,
    COUNT(customer_state) AS state_count
FROM raw.customers;

SELECT
    COUNT(*) - COUNT(customer_id) AS customer_id_null,
    COUNT(*) - COUNT(customer_city) AS city_null,
    COUNT(*) - COUNT(customer_state) AS state_null
FROM raw.customers;

SELECT
    customer_id,
    COUNT(*) AS duplicate_count
FROM raw.customers
GROUP BY customer_id
HAVING COUNT(*) > 1;

SELECT
    customer_unique_id,
    COUNT(*) AS total_count
FROM raw.customers
GROUP BY customer_unique_id
HAVING COUNT(*) > 1
ORDER BY total_count DESC
LIMIT 10;

SELECT
    COUNT(DISTINCT customer_unique_id) AS unique_customers
FROM raw.customers;

SELECT 'customers' AS table_name,
       COUNT(*) AS total_rows,
       COUNT(*) - COUNT(customer_id) AS null_count
FROM raw.customers

UNION ALL

SELECT 'orders',
       COUNT(*),
       COUNT(*) - COUNT(order_id)
FROM raw.orders

UNION ALL

SELECT 'order_items',
       COUNT(*),
       COUNT(*) - COUNT(product_id)
FROM raw.order_items

UNION ALL

SELECT 'order_payments',
       COUNT(*),
       COUNT(*) - COUNT(payment_value)
FROM raw.order_payments

UNION ALL

SELECT 'order_reviews',
       COUNT(*),
       COUNT(*) - COUNT(review_score)
FROM raw.order_reviews

UNION ALL

SELECT 'products',
       COUNT(*),
       COUNT(*) - COUNT(product_id)
FROM raw.products

UNION ALL

SELECT 'sellers',
       COUNT(*),
       COUNT(*) - COUNT(seller_id)
FROM raw.sellers

UNION ALL

SELECT 'geolocation',
       COUNT(*),
       COUNT(*) - COUNT(geolocation_lat)
FROM raw.geolocation

UNION ALL

SELECT 'category_translation',
       COUNT(*),
       COUNT(*) - COUNT(product_category_name)
FROM raw.category_translation;


SELECT 'customers' AS table_name,
       COUNT(*) - COUNT(DISTINCT customer_id) AS duplicates
FROM raw.customers

UNION ALL

SELECT 'orders',
       COUNT(*) - COUNT(DISTINCT order_id)
FROM raw.orders

UNION ALL

SELECT 'order_items',
       COUNT(*) - COUNT(DISTINCT (order_id, order_item_id))
FROM raw.order_items

UNION ALL

SELECT 'order_payments',
       COUNT(*) - COUNT(DISTINCT (order_id, payment_sequential))
FROM raw.order_payments

UNION ALL

SELECT 'order_reviews',
       COUNT(*) - COUNT(DISTINCT review_id)
FROM raw.order_reviews

UNION ALL

SELECT 'products',
       COUNT(*) - COUNT(DISTINCT product_id)
FROM raw.products

UNION ALL

SELECT 'sellers',
       COUNT(*) - COUNT(DISTINCT seller_id)
FROM raw.sellers

UNION ALL

SELECT 'geolocation',
       COUNT(*) - COUNT(DISTINCT (
           geolocation_zip_code_prefix,
           geolocation_lat,
           geolocation_lng,
           geolocation_city,
           geolocation_state
       ))
FROM raw.geolocation

UNION ALL

SELECT 'category_translation',
       COUNT(*) - COUNT(DISTINCT product_category_name)
FROM raw.category_translation;

-----
SELECT
    review_id,
    COUNT(*) AS total_count
FROM raw.order_reviews
GROUP BY review_id
HAVING COUNT(*) > 1
ORDER BY total_count DESC
LIMIT 10;

SELECT *
FROM raw.order_reviews
WHERE review_id = '0c76e7a547a531e7bf9f0b99cba071c1';
-----

SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT review_id) AS unique_review_ids,
    COUNT(*) - COUNT(DISTINCT review_id) AS repeated_rows
FROM raw.order_reviews;

------
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT (
        geolocation_zip_code_prefix,
        geolocation_lat,
        geolocation_lng,
        geolocation_city,
        geolocation_state
    )) AS unique_locations,
    COUNT(*) - COUNT(DISTINCT (
        geolocation_zip_code_prefix,
        geolocation_lat,
        geolocation_lng,
        geolocation_city,
        geolocation_state
    )) AS repeated_rows
FROM raw.geolocation;
-----
SELECT
    geolocation_zip_code_prefix,
    geolocation_lat,
    geolocation_lng,
    geolocation_city,
    geolocation_state,
    COUNT(*) AS total_count
FROM raw.geolocation
GROUP BY
    geolocation_zip_code_prefix,
    geolocation_lat,
    geolocation_lng,
    geolocation_city,
    geolocation_state
HAVING COUNT(*) > 1
ORDER BY total_count DESC
LIMIT 10;
-----
