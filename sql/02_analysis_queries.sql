-- 1. Impact of discount level on profit
SELECT CASE
         WHEN discount = 0 THEN '1. No discount'
         WHEN discount <= 0.2 THEN '2. 1-20%'
         WHEN discount <= 0.4 THEN '3. 21-40%'
         ELSE '4. Above 40%'
       END AS discount_group,
       COUNT(*) AS order_lines,
       ROUND(SUM(sales), 2) AS total_sales,
       ROUND(SUM(profit), 2) AS total_profit,
       ROUND(SUM(profit) / SUM(sales) * 100, 1) AS margin_pct
FROM orders
GROUP BY discount_group
ORDER BY discount_group;

-- 2. Regional performance
SELECT region,
       ROUND(SUM(sales), 2) AS total_sales,
       ROUND(SUM(profit), 2) AS total_profit,
       ROUND(SUM(profit) / SUM(sales) * 100, 1) AS margin_pct
FROM orders
GROUP BY region
ORDER BY total_profit DESC;

-- 3. Year-over-year sales growth
WITH yearly AS (
  SELECT EXTRACT(YEAR FROM order_date) AS order_year,
         SUM(sales) AS total_sales,
         SUM(profit) AS total_profit
  FROM orders
  GROUP BY order_year
)
SELECT order_year,
       ROUND(total_sales, 2) AS total_sales,
       ROUND(total_profit, 2) AS total_profit,
       ROUND((total_sales / LAG(total_sales) OVER (ORDER BY order_year) - 1) * 100, 1) AS sales_growth_pct
FROM yearly
ORDER BY order_year;
