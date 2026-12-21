SELECT
    SUM(price) AS total_revenue
FROM raw.order_items;
----
SELECT
    COUNT(DISTINCT order_id) AS total_orders
FROM raw.orders;
-----
SELECT
    SUM(price) / COUNT(DISTINCT order_id) AS average_order_value
FROM raw.order_items;
----
SELECT
    DATE_TRUNC('month', o.order_purchase_timestamp) AS order_month,
    ROUND(SUM(oi.price), 2) AS monthly_revenue
FROM raw.orders o
JOIN raw.order_items oi
    ON o.order_id = oi.order_id
GROUP BY DATE_TRUNC('month', o.order_purchase_timestamp)
ORDER BY monthly_revenue DESC;
-----
SELECT
    DATE_TRUNC('month', o.order_purchase_timestamp) AS order_month,
    ROUND(SUM(oi.price), 2) AS monthly_revenue
FROM raw.orders o
JOIN raw.order_items oi
    ON o.order_id = oi.order_id
GROUP BY 1
ORDER BY 1;
----
SELECT
    DATE_TRUNC('month', o.order_purchase_timestamp) AS order_month,
    COUNT(DISTINCT o.order_id) AS total_orders,
    ROUND(SUM(oi.price), 2) AS monthly_revenue
FROM raw.orders o
JOIN raw.order_items oi
    ON o.order_id = oi.order_id
GROUP BY 1
ORDER BY 1;
----
SELECT
    oi.product_id,
    COUNT(*) AS total_items_sold,
    ROUND(SUM(oi.price), 2) AS total_revenue
FROM raw.order_items oi
GROUP BY oi.product_id
ORDER BY total_revenue DESC
LIMIT 10;
----
SELECT
    oi.product_id,
    ct.product_category_name_english AS category,
    COUNT(*) AS total_items_sold,
    ROUND(SUM(oi.price), 2) AS total_revenue
FROM raw.order_items oi
JOIN raw.products p
    ON oi.product_id = p.product_id
LEFT JOIN raw.category_translation ct
    ON p.product_category_name = ct.product_category_name
GROUP BY
    oi.product_id,
    ct.product_category_name_english
ORDER BY total_revenue DESC
LIMIT 10;
----
SELECT
    ct.product_category_name_english AS category,
    COUNT(*) AS total_items_sold,
    ROUND(SUM(oi.price), 2) AS total_revenue
FROM raw.order_items oi
JOIN raw.products p
    ON oi.product_id = p.product_id
LEFT JOIN raw.category_translation ct
    ON p.product_category_name = ct.product_category_name
GROUP BY ct.product_category_name_english
ORDER BY total_revenue DESC
LIMIT 10;
----
SELECT
    c.customer_city,
    COUNT(DISTINCT o.order_id) AS total_orders,
    ROUND(SUM(oi.price), 2) AS total_revenue
FROM raw.customers c
JOIN raw.orders o
    ON c.customer_id = o.customer_id
JOIN raw.order_items oi
    ON o.order_id = oi.order_id
GROUP BY c.customer_city
ORDER BY total_revenue DESC
LIMIT 10;
-----
SELECT
    customer_unique_id,
    COUNT(DISTINCT order_id) AS total_orders
FROM raw.customers c
JOIN raw.orders o
    ON c.customer_id = o.customer_id
GROUP BY customer_unique_id
HAVING COUNT(DISTINCT order_id) > 1
ORDER BY total_orders DESC;
-------------
WITH customer_orders AS (
    SELECT
        c.customer_unique_id,
        COUNT(DISTINCT o.order_id) AS total_orders
    FROM raw.customers c
    JOIN raw.orders o
        ON c.customer_id = o.customer_id
    GROUP BY c.customer_unique_id
)

SELECT
    COUNT(*) AS total_customers,

    COUNT(*) FILTER (
        WHERE total_orders > 1
    ) AS repeat_customers,

    ROUND(
        COUNT(*) FILTER (WHERE total_orders > 1) * 100.0
        / COUNT(*),
        2
    ) AS repeat_customer_percentage

FROM customer_orders;
-----
SELECT
    c.customer_city,
    COUNT(DISTINCT o.order_id) AS total_orders,
    ROUND(SUM(oi.price), 2) AS total_revenue
FROM raw.customers c
JOIN raw.orders o
    ON c.customer_id = o.customer_id
JOIN raw.order_items oi
    ON o.order_id = oi.order_id
GROUP BY c.customer_city
ORDER BY total_revenue DESC
LIMIT 10;
-------
SELECT
    c.customer_city,
    ROUND(SUM(oi.price), 2) AS city_revenue,
    ROUND(
        SUM(oi.price) * 100.0 /
        (SELECT SUM(price) FROM raw.order_items),
        2
    ) AS revenue_percentage
FROM raw.customers c
JOIN raw.orders o
    ON c.customer_id = o.customer_id
JOIN raw.order_items oi
    ON o.order_id = oi.order_id
GROUP BY c.customer_city
ORDER BY city_revenue DESC
LIMIT 10;
