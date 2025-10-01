create database	salestrend;
use salestrend;
SELECT count(*) FROM online_sales;

SELECT EXTRACT(YEAR FROM order_date) AS year,EXTRACT(MONTH FROM order_date) AS month,SUM(amount) AS revenue,COUNT(DISTINCT order_id) AS order_volume
FROM online_sales
WHERE status = 'completed'
GROUP BY year, month
ORDER BY year, month;

SELECT EXTRACT(YEAR FROM order_date) AS year,EXTRACT(MONTH FROM order_date) AS month,status,SUM(amount) AS revenue,COUNT(DISTINCT order_id) AS order_volume
FROM online_sales
WHERE status IN ('completed', 'returned')
GROUP BY year, month, status
ORDER BY year, month, status;

SELECT EXTRACT(YEAR FROM order_date) AS year,EXTRACT(MONTH FROM order_date) AS month,status,
    SUM(amount) AS revenue,
    COUNT(DISTINCT order_id) AS order_volume
FROM online_sales
WHERE status IN ('completed')
GROUP BY year, month, status
ORDER BY year, month, status;






