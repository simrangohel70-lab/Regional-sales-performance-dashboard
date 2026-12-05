
CREATE TABLE regional_sales (
    order_id VARCHAR(50),
    date DATE,
    customer_id VARCHAR(50),
    region VARCHAR(30),
    product_name VARCHAR(100),
    category VARCHAR(50),
    quantity INTEGER,
    unit_price NUMERIC(12,2),
    total_amount NUMERIC(12,2),
    order_status VARCHAR(30),
    sales_agent VARCHAR(100)
);

SELECT COUNT(*)
FROM regional_sales;

--- query 1 ---

SELECT *
FROM regional_sales
LIMIT 10;

SELECT
    DATE_TRUNC('month', date)::DATE AS sales_month,
    region,
    SUM(total_amount) AS monthly_sales
FROM regional_sales
WHERE order_status = 'Completed'
GROUP BY DATE_TRUNC('month', date), region
ORDER BY sales_month, region;

--- query 2 ---

SELECT
    region,
    COUNT(*) AS total_orders,

    COUNT(*) FILTER (
        WHERE order_status = 'Cancelled'
    ) AS cancelled_orders,

    COUNT(*) FILTER (
        WHERE order_status = 'Returned'
    ) AS returned_orders,

    ROUND(
        COUNT(*) FILTER (
            WHERE order_status IN ('Cancelled', 'Returned')
        ) * 100.0 / NULLIF(COUNT(*), 0),
        2
    ) AS problem_order_percentage

FROM regional_sales
GROUP BY region
ORDER BY problem_order_percentage DESC;

--- query 3 ---

SELECT
    region,
    product_name,
    SUM(total_amount) AS revenue_loss,
    COUNT(*) AS lost_orders
FROM regional_sales
WHERE order_status IN ('Cancelled', 'Returned')
GROUP BY region, product_name
ORDER BY revenue_loss DESC
LIMIT 3;

---- query 4 ---

SELECT
    category,
    ROUND(AVG(total_amount), 2) AS average_order_value,
    COUNT(*) AS completed_orders
FROM regional_sales
WHERE order_status = 'Completed'
GROUP BY category
ORDER BY average_order_value DESC;

--- query 5 ---

SELECT
    sales_agent,
    COUNT(*) AS completed_orders,
    SUM(total_amount) AS completed_revenue
FROM regional_sales
WHERE order_status = 'Completed'
GROUP BY sales_agent
ORDER BY completed_revenue DESC
LIMIT 5;

--- query 6 ---

SELECT
    category,
    SUM(total_amount) AS total_sales,

    ROUND(
        SUM(total_amount) * 100.0 /
        NULLIF(SUM(SUM(total_amount)) OVER (), 0),
        2
    ) AS contribution_percentage

FROM regional_sales
WHERE order_status = 'Completed'
GROUP BY category
ORDER BY total_sales DESC;

--- query 7 ---

SELECT
    customer_id,
    COUNT(*) AS total_returns
FROM regional_sales
WHERE order_status = 'Returned'
GROUP BY customer_id
HAVING COUNT(*) >= 3
ORDER BY total_returns DESC;

