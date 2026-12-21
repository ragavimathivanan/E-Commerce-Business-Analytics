--Top 10 Sellers by Revenue
SELECT
    s.seller_id,
    s.seller_city,
    s.seller_state,
    COUNT(DISTINCT oi.order_id) AS total_orders,
    COUNT(*) AS total_items,
    ROUND(SUM(oi.price), 2) AS total_revenue
FROM raw.sellers s
JOIN raw.order_items oi
    ON s.seller_id = oi.seller_id
GROUP BY
    s.seller_id,
    s.seller_city,
    s.seller_state
ORDER BY total_revenue DESC
LIMIT 10;
---Top 10 Sellers by Order Count
SELECT
    s.seller_id,
    s.seller_city,
    COUNT(DISTINCT oi.order_id) AS total_orders
FROM raw.sellers s
JOIN raw.order_items oi
    ON s.seller_id = oi.seller_id
GROUP BY
    s.seller_id,
    s.seller_city
ORDER BY total_orders DESC
LIMIT 10;
---Seller-wise Average Order Value
SELECT
    s.seller_id,
    COUNT(DISTINCT oi.order_id) AS total_orders,
    ROUND(SUM(oi.price), 2) AS total_revenue,
    ROUND(
        SUM(oi.price) / COUNT(DISTINCT oi.order_id),
        2
    ) AS average_revenue_per_order
FROM raw.sellers s
JOIN raw.order_items oi
    ON s.seller_id = oi.seller_id
GROUP BY s.seller_id
ORDER BY average_revenue_per_order DESC
LIMIT 10;
---Seller Performance by State
SELECT
    s.seller_state,
    COUNT(DISTINCT s.seller_id) AS total_sellers,
    COUNT(DISTINCT oi.order_id) AS total_orders,
    ROUND(SUM(oi.price), 2) AS total_revenue
FROM raw.sellers s
JOIN raw.order_items oi
    ON s.seller_id = oi.seller_id
GROUP BY s.seller_state
ORDER BY total_revenue DESC;
---Seller Revenue Contribution Percentage
SELECT
    s.seller_id,
    ROUND(SUM(oi.price), 2) AS total_revenue,
    ROUND(
        SUM(oi.price) * 100.0 /
        SUM(SUM(oi.price)) OVER (),
        2
    ) AS revenue_percentage
FROM raw.sellers s
JOIN raw.order_items oi
    ON s.seller_id = oi.seller_id
GROUP BY s.seller_id
ORDER BY total_revenue DESC
LIMIT 10;