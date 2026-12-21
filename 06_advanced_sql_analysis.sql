----Query 1 – Month-over-Month Revenue Growth
---Concept: CTE + LAG() + Window Function
WITH monthly_revenue AS (
    SELECT
        DATE_TRUNC('month', o.order_purchase_timestamp) AS order_month,
        SUM(oi.price) AS revenue
    FROM raw.orders o
    JOIN raw.order_items oi
        ON o.order_id = oi.order_id
    GROUP BY 1
),
revenue_comparison AS (
    SELECT
        order_month,
        revenue,
        LAG(revenue) OVER (
            ORDER BY order_month
        ) AS previous_month_revenue
    FROM monthly_revenue
)
SELECT
    TO_CHAR(order_month, 'YYYY-MM') AS month,
    ROUND(revenue, 2) AS current_revenue,
    ROUND(previous_month_revenue, 2) AS previous_revenue,
    ROUND(
        (revenue - previous_month_revenue)
        * 100.0 / NULLIF(previous_month_revenue, 0),
        2
    ) AS growth_percentage
FROM revenue_comparison
ORDER BY order_month;


--Query 2 – Category Revenue Ranking
---Concept: DENSE_RANK() + CTE + Window Function
WITH category_revenue AS (
    SELECT
        COALESCE(
            t.product_category_name_english,
            p.product_category_name
        ) AS category,
        SUM(oi.price) AS revenue
    FROM raw.order_items oi
    JOIN raw.products p
        ON oi.product_id = p.product_id
    LEFT JOIN raw.category_translation t
        ON p.product_category_name = t.product_category_name
    GROUP BY 1
)
SELECT
    category,
    ROUND(revenue, 2) AS total_revenue,
    DENSE_RANK() OVER (
        ORDER BY revenue DESC
    ) AS revenue_rank,
    ROUND(
        revenue * 100.0 / SUM(revenue) OVER (),
        2
    ) AS revenue_percentage
FROM category_revenue
ORDER BY revenue_rank;


---Query 3 – Customer Segmentation
---oncept: Multiple CTEs + CASE WHEN
WITH order_revenue AS (
    SELECT
        order_id,
        SUM(price) AS revenue
    FROM raw.order_items
    GROUP BY order_id
),
customer_summary AS (
    SELECT
        c.customer_unique_id,
        COUNT(DISTINCT o.order_id) AS total_orders,
        SUM(ore.revenue) AS total_spending,
        MAX(o.order_purchase_timestamp) AS last_order_date
    FROM raw.customers c
    JOIN raw.orders o
        ON c.customer_id = o.customer_id
    JOIN order_revenue ore
        ON o.order_id = ore.order_id
    GROUP BY c.customer_unique_id
)
SELECT
    customer_unique_id,
    total_orders,
    ROUND(total_spending, 2) AS total_spending,
    last_order_date,
    CASE
        WHEN total_orders >= 5 THEN 'Loyal Customer'
        WHEN total_orders BETWEEN 2 AND 4 THEN 'Repeat Customer'
        ELSE 'One-Time Customer'
    END AS customer_segment
FROM customer_summary
ORDER BY total_spending DESC;


---Query 4 – Top 3 Products in Each Category
---Concept: ROW_NUMBER() + PARTITION BY
WITH product_revenue AS (
    SELECT
        p.product_id,
        COALESCE(
            t.product_category_name_english,
            p.product_category_name
        ) AS category,
        COUNT(*) AS total_items_sold,
        SUM(oi.price) AS revenue
    FROM raw.products p
    JOIN raw.order_items oi
        ON p.product_id = oi.product_id
    LEFT JOIN raw.category_translation t
        ON p.product_category_name = t.product_category_name
    GROUP BY p.product_id, 2
),
ranked_products AS (
    SELECT
        *,
        ROW_NUMBER() OVER (
            PARTITION BY category
            ORDER BY revenue DESC
        ) AS product_rank
    FROM product_revenue
)
SELECT
    category,
    product_id,
    total_items_sold,
    ROUND(revenue, 2) AS revenue,
    product_rank
FROM ranked_products
WHERE product_rank <= 3
ORDER BY category, product_rank;


---Query 5 – Seller Ranking Within Each State
---Concept: PARTITION BY + RANK()
WITH seller_revenue AS (
    SELECT
        s.seller_id,
        s.seller_state,
        COUNT(DISTINCT oi.order_id) AS total_orders,
        SUM(oi.price) AS revenue
    FROM raw.sellers s
    JOIN raw.order_items oi
        ON s.seller_id = oi.seller_id
    GROUP BY s.seller_id, s.seller_state
)
SELECT
    seller_id,
    seller_state,
    total_orders,
    ROUND(revenue, 2) AS total_revenue,
    RANK() OVER (
        PARTITION BY seller_state
        ORDER BY revenue DESC
    ) AS state_rank
FROM seller_revenue
ORDER BY seller_state, state_rank;

-------
WITH order_revenue AS (
    SELECT
        order_id,
        SUM(price) AS revenue
    FROM raw.order_items
    GROUP BY order_id
),
customer_summary AS (
    SELECT
        c.customer_unique_id,
        COUNT(DISTINCT o.order_id) AS total_orders,
        SUM(ore.revenue) AS total_spending
    FROM raw.customers c
    JOIN raw.orders o
        ON c.customer_id = o.customer_id
    JOIN order_revenue ore
        ON o.order_id = ore.order_id
    GROUP BY c.customer_unique_id
),
segmented AS (
    SELECT
        customer_unique_id,
        total_orders,
        total_spending,
        CASE
            WHEN total_orders >= 5 THEN 'Loyal Customer'
            WHEN total_orders BETWEEN 2 AND 4 THEN 'Repeat Customer'
            ELSE 'One-Time Customer'
        END AS customer_segment
    FROM customer_summary
)
SELECT
    customer_segment,
    COUNT(*) AS total_customers,
    ROUND(SUM(total_spending), 2) AS total_revenue,
    ROUND(AVG(total_spending), 2) AS avg_customer_spending
FROM segmented
GROUP BY customer_segment
ORDER BY total_revenue DESC;