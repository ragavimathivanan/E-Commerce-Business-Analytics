SELECT
    payment_type,
    COUNT(*) AS total_transactions,
    ROUND(SUM(payment_value), 2) AS total_payment,
    ROUND(AVG(payment_value), 2) AS average_payment
FROM raw.order_payments
GROUP BY payment_type
ORDER BY total_payment DESC;
-----
-- 2. Payment Type Contribution
SELECT
    payment_type,
    COUNT(*) AS total_transactions,
    ROUND(
        COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (),
        2
    ) AS payment_percentage
FROM raw.order_payments
GROUP BY payment_type
ORDER BY payment_percentage DESC;

-- 3. Payment Installment Analysis
SELECT
    payment_installments,
    COUNT(*) AS total_transactions,
    ROUND(SUM(payment_value), 2) AS total_payment
FROM raw.order_payments
GROUP BY payment_installments
ORDER BY payment_installments;

-- 4. Average Payment by Type
SELECT
    payment_type,
    ROUND(AVG(payment_value), 2) AS average_payment,
    ROUND(MIN(payment_value), 2) AS minimum_payment,
    ROUND(MAX(payment_value), 2) AS maximum_payment
FROM raw.order_payments
GROUP BY payment_type
ORDER BY average_payment DESC;

-- 5. Multiple Payment Analysis
SELECT
    COUNT(*) AS total_orders,
    COUNT(*) FILTER (
        WHERE payment_count > 1
    ) AS multiple_payment_orders
FROM (
    SELECT
        order_id,
        COUNT(*) AS payment_count
    FROM raw.order_payments
    GROUP BY order_id
) AS payments;

-- 6. Order-wise Payment Summary
SELECT
    order_id,
    COUNT(*) AS payment_records,
    ROUND(SUM(payment_value), 2) AS total_order_payment
FROM raw.order_payments
GROUP BY order_id
ORDER BY total_order_payment DESC
LIMIT 10;


