-- =========================================================
-- SaaS Subscription & Customer Analytics Project
-- Questions + SQL Solutions
-- =========================================================


-- =========================================================
-- QUESTION 1
-- Find the total number of customers.
-- =========================================================

SELECT COUNT(*) AS total_customers
FROM customers;



-- =========================================================
-- QUESTION 2
-- Find the number of Active vs Cancelled subscriptions.
-- =========================================================

SELECT 
    status,
    COUNT(*) AS total_subscriptions
FROM subscriptions
GROUP BY status;



-- =========================================================
-- QUESTION 3
-- Calculate the total revenue generated.
-- =========================================================

SELECT 
    SUM(amount) AS total_revenue
FROM payments;



-- =========================================================
-- QUESTION 4
-- Find the average product usage time.
-- =========================================================

SELECT 
    AVG(minutes_used) AS avg_usage_minutes
FROM product_usage;



-- =========================================================
-- QUESTION 5
-- Find the Top 3 customers by revenue.
-- =========================================================

SELECT TOP 3
    C.customer_name,
    SUM(P.amount) AS total_revenue
FROM customers C

JOIN payments P
ON C.customer_id = P.customer_id

GROUP BY C.customer_name

ORDER BY total_revenue DESC;



-- =========================================================
-- QUESTION 6
-- Which country has the highest number of customers?
-- =========================================================

SELECT 
    country,
    COUNT(*) AS total_customers
FROM customers

GROUP BY country

ORDER BY total_customers DESC;



-- =========================================================
-- QUESTION 7
-- Which subscription plan generates the highest revenue?
-- =========================================================

SELECT
    plan_type,
    SUM(monthly_fee) AS total_revenue
FROM subscriptions

GROUP BY plan_type

ORDER BY total_revenue DESC;



-- =========================================================
-- QUESTION 8
-- Find inactive customers with usage less than 20 minutes.
-- =========================================================

SELECT
    C.customer_name,
    P.minutes_used
FROM customers C

JOIN product_usage P
ON C.customer_id = P.customer_id

WHERE P.minutes_used < 20;



-- =========================================================
-- QUESTION 9
-- Show monthly revenue trends.
-- =========================================================

SELECT
    YEAR(payment_date) AS year,
    MONTH(payment_date) AS month,
    SUM(amount) AS monthly_revenue
FROM payments

GROUP BY 
    YEAR(payment_date),
    MONTH(payment_date)

ORDER BY year, month;



-- =========================================================
-- QUESTION 10
-- Calculate customer churn rate.
-- =========================================================

SELECT
    COUNT(CASE WHEN status = 'Cancelled' THEN 1 END) * 100.0
    / COUNT(*) AS churn_rate
FROM subscriptions;



-- =========================================================
-- QUESTION 11
-- Rank customers based on product usage.
-- =========================================================

SELECT
    customer_id,
    minutes_used,

    DENSE_RANK() OVER (
        ORDER BY minutes_used DESC
    ) AS usage_rank

FROM product_usage;



-- =========================================================
-- QUESTION 12
-- Calculate cumulative revenue over time.
-- =========================================================

SELECT
    payment_date,
    amount,

    SUM(amount) OVER (
        ORDER BY payment_date
    ) AS cumulative_revenue

FROM payments;



-- =========================================================
-- QUESTION 13
-- Find customers whose usage decreased over time.
-- =========================================================

WITH usage_cte AS (

    SELECT
        customer_id,
        login_date,
        minutes_used,

        LAG(minutes_used) OVER (
            PARTITION BY customer_id
            ORDER BY login_date
        ) AS previous_usage

    FROM product_usage
)

SELECT *
FROM usage_cte

WHERE minutes_used < previous_usage;



-- =========================================================
-- QUESTION 14
-- Segment customers based on usage behavior.
-- =========================================================

SELECT
    customer_id,
    minutes_used,

    CASE
        WHEN minutes_used >= 100 THEN 'High Usage'
        WHEN minutes_used >= 30 THEN 'Medium Usage'
        ELSE 'Low Usage'
    END AS customer_segment

FROM product_usage;



-- =========================================================
-- QUESTION 15
-- Identify high-risk customers.
-- High-risk customers are:
-- 1. Cancelled customers
-- 2. Customers with low activity
-- =========================================================

SELECT
    C.customer_name,
    S.status,
    P.minutes_used

FROM customers C

JOIN subscriptions S
ON C.customer_id = S.customer_id

JOIN product_usage P
ON C.customer_id = P.customer_id

WHERE S.status = 'Cancelled'
   OR P.minutes_used < 20;



-- =========================================================
-- QUESTION 16
-- Find the total number of customers in each subscription plan.
-- =========================================================

SELECT
    plan_type,
    COUNT(customer_id) AS total_customers
FROM subscriptions

GROUP BY plan_type;



-- =========================================================
-- QUESTION 17
-- Find customers who generated revenue greater than 50.
-- =========================================================

SELECT
    C.customer_name,
    SUM(P.amount) AS total_revenue
FROM customers C

JOIN payments P
ON C.customer_id = P.customer_id

GROUP BY C.customer_name

HAVING SUM(P.amount) > 50;



-- =========================================================
-- QUESTION 18
-- Find the highest usage recorded.
-- =========================================================

SELECT
    MAX(minutes_used) AS highest_usage
FROM product_usage;



-- =========================================================
-- QUESTION 19
-- Find customers who are on Premium plan.
-- =========================================================

SELECT
    C.customer_name,
    S.plan_type
FROM customers C

JOIN subscriptions S
ON C.customer_id = S.customer_id

WHERE S.plan_type = 'Premium';



-- QUESTION 20
-- Find total revenue generated by each country.
-- =========================================================

SELECT
    C.country,
    SUM(P.amount) AS total_revenue
FROM customers C

JOIN payments P
ON C.customer_id = P.customer_id

GROUP BY C.country

ORDER BY total_revenue DESC;