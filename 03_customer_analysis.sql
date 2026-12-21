SELECT
    customer_unique_id,
    COUNT(customer_id) AS total_orders
FROM raw.customers
GROUP BY customer_unique_id
HAVING COUNT(customer_id) > 1
ORDER BY total_orders DESC
LIMIT 10;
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
----
SELECT
    customer_unique_id,
    COUNT(customer_id) AS total_orders
FROM raw.customers
GROUP BY customer_unique_id
HAVING COUNT(customer_id) > 1
ORDER BY total_orders DESC
LIMIT 10;
----
SELECT
    COUNT(*) AS total_customers,
    COUNT(*) FILTER (WHERE order_count > 1) AS repeat_customers,
    ROUND(
        COUNT(*) FILTER (WHERE order_count > 1) * 100.0
        / COUNT(*), 2
    ) AS repeat_customer_percentage
FROM (
    SELECT
        customer_unique_id,
        COUNT(*) AS order_count
    FROM raw.customers
    GROUP BY customer_unique_id
) AS customer_orders;
----
SELECT
    order_count,
    COUNT(*) AS number_of_customers
FROM (
    SELECT
        customer_unique_id,
        COUNT(customer_id) AS order_count
    FROM raw.customers
    GROUP BY customer_unique_id
) AS customer_orders
GROUP BY order_count
ORDER BY order_count;
----
SELECT
    c.customer_state,
    COUNT(DISTINCT c.customer_unique_id) AS total_customers,
    COUNT(DISTINCT o.order_id) AS total_orders,
    ROUND(SUM(oi.price), 2) AS total_revenue
FROM raw.customers c
JOIN raw.orders o
    ON c.customer_id = o.customer_id
JOIN raw.order_items oi
    ON o.order_id = oi.order_id
GROUP BY c.customer_state
ORDER BY total_revenue DESC;
-----
SELECT
    c.customer_state,
    COUNT(DISTINCT o.order_id) AS total_orders,
    ROUND(SUM(oi.price), 2) AS total_revenue,
    ROUND(
        SUM(oi.price) / COUNT(DISTINCT o.order_id),
        2
    ) AS average_order_value
FROM raw.customers c
JOIN raw.orders o
    ON c.customer_id = o.customer_id
JOIN raw.order_items oi
    ON o.order_id = oi.order_id
GROUP BY c.customer_state
ORDER BY average_order_value DESC;
----
SELECT
    review_score,
    COUNT(*) AS total_reviews,
    ROUND(
        COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (),
        2
    ) AS review_percentage
FROM raw.order_reviews
GROUP BY review_score
ORDER BY review_score;
----
SELECT
    ROUND(AVG(review_score), 2) AS average_review_score
FROM raw.order_reviews;
---
SELECT
    o.order_status,
    COUNT(r.review_id) AS total_reviews,
    ROUND(AVG(r.review_score), 2) AS average_review_score
FROM raw.orders o
JOIN raw.order_reviews r
    ON o.order_id = r.order_id
GROUP BY o.order_status
ORDER BY average_review_score DESC;
---
SELECT
    ROUND(
        AVG(
            EXTRACT(EPOCH FROM (
                order_delivered_customer_date -
                order_purchase_timestamp
            )) / 86400
        ), 2
    ) AS average_delivery_days
FROM raw.orders
WHERE order_status = 'delivered';
---
SELECT
    CASE
        WHEN order_delivered_customer_date <= order_estimated_delivery_date
        THEN 'On Time'
        ELSE 'Late'
    END AS delivery_status,
    COUNT(*) AS total_orders
FROM raw.orders
WHERE order_status = 'delivered'
GROUP BY delivery_status;
-----
SELECT
    ROUND(
        AVG(
            EXTRACT(EPOCH FROM (
                order_delivered_customer_date -
                order_estimated_delivery_date
            )) / 86400
        ), 2
    ) AS average_delay_days
FROM raw.orders
WHERE order_status = 'delivered'
  AND order_delivered_customer_date > order_estimated_delivery_date;