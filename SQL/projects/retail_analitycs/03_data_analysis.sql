-- TOTAL REVENUE
SELECT 
  d.month_name, 
  d.year, 
  SUM(f.sales_amount) AS total_revenue
FROM fact_sales f
JOIN dim_date d 
  ON f.date_id = d.date_id
GROUP BY d.year, d.month, d.month_name
ORDER BY d.year, d.month;

-- TOP 3 PRODUCT BY REVENUE
SELECT 
  p.product_name, 
  SUM(f.sales_amount) AS total_revenue
FROM fact_sales f 
JOIN dim_product p 
  ON f.product_id = p.product_id
GROUP BY p.product_id, p.product_name
ORDER BY total_revenue DESC 
LIMIT 3;

-- TOP 3 QUANTITY SOLD PRODUCT
SELECT 
  p.product_name, 
  SUM(f.quantity) AS total_quantity
FROM fact_sales f 
JOIN dim_product p 
  ON f.product_id = p.product_id
GROUP BY p.product_id, p.product_name
ORDER BY total_quantity DESC 
LIMIT 3;

-- TOP 5 CUSTOMERS BY TOTAL SPENDING
SELECT 
  c.customer_name, 
  SUM(f.sales_amount) AS total_spending
FROM fact_sales f
JOIN dim_customers c 
  ON f.customer_id = c.customer_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_spending DESC
LIMIT 5;

-- AOV (AVERAGE ORDER VALUE)
SELECT 
  SUM(sales_amount) AS total_revenue, 
  COUNT(DISTINCT order_id) AS total_orders, 
  SUM(sales_amount) / COUNT(DISTINCT order_id) AS aov
FROM fact_sales f;

-- REVENUE CONTRIBUTION BY CATEGORY
SELECT 
  p.category, 
  SUM(f.sales_amount) AS total_revenue, 
  SUM(f.sales_amount) / (SELECT SUM(sales_amount) FROM fact_sales) * 100 AS revenue_contribution_percentage
FROM fact_sales f
JOIN dim_product p 
  ON f.product_id = p.product_id
GROUP BY p.category
ORDER BY p.category;

-- TREND ORDERS
SELECT 
  d.year, 
  d.month, 
  d.month_name, 
  COUNT(DISTINCT f.order_id) AS total_orders
FROM fact_sales f
JOIN dim_date d 
  ON f.date_id = d.date_id
GROUP BY d.year, d.month, d.month_name
ORDER BY d.year, d.month;

-- CUSTOMER PURCHASE FREQUENCY
SELECT 
  c.customer_name, 
  COUNT(DISTINCT f.order_id) AS purchase_frequency
FROM fact_sales f
JOIN dim_customers c 
  ON f.customer_id = c.customer_id
GROUP BY c.customer_id, c.customer_name
ORDER BY purchase_frequency DESC, c.customer_name ASC;
