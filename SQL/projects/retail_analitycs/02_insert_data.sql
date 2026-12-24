INSERT INTO dim_customers (customer_id, customer_name, gender, city, join_date)
VALUES
(101, "Andi Pratama","Male","Yogyakarta", "2026-01-10"),
(102, "Siti Rahma", "Female","Semarang", "2026-01-12"),
(103, "Budi Santoso", "Male", "Jakarta", "2026-01-15"),
(104, "Nadia Putri", "Female", "Bandung", "2026-01-18"),
(105, "Raka Wijaya", "Male", null, "2026-01-20");

INSERT INTO dim_product(product_id, product_name,category,brand,unit_price)
VALUES 
(201, "Wireless Mouse", "Electronics", "Logitech", 175000),
(202, "Mechanical Keyboard", "Electronics", "Fantech", 450000),
(203, "Running Shoes", "Fashion", "Nike", 850000),
(204, "Basic T-Shirt", "Fashion", "Uniqlo", 149000),
(205, "Coffee Maker", "Home Appliances", "Philips", 650000),
(206, "Rice Cooker", "Home Appliances", "Miyako", 375000),
(207, "Notebook A5", "Stationery", "Joyko", 18000),
(208, "Ballpoint Pen", "Stationery", "Pilot", 12000),
(209, "Bluetooth Headphones", "Electronics", "JBL", 550000),
(210, "Water Bottle", "Lifestyle", null, 85000);

INSERT INTO dim_date (date_id, full_date, day, month, month_name, quarter, year, day_name, is_weekend)
WITH RECURSIVE kalender AS (
  SELECT DATE('2026-01-01') AS d
  UNION ALL
  SELECT DATE_ADD(d, INTERVAL 1 DAY)
  FROM kalender
  WHERE d < '2026-12-31'
)
SELECT
  DATE_FORMAT(d, '%Y%m%d') + 0 AS date_id,
  d AS full_date,
  DAY(d) AS day,
  MONTH(d) AS month,
  MONTHNAME(d) AS month_name,
  QUARTER(d) AS quarter,
  YEAR(d) AS year,
  DAYNAME(d) AS day_name,
  DAYOFWEEK(d) IN (1, 7) AS is_weekend
FROM kalender;

INSERT INTO fact_sales (order_id, date_id, customer_id, product_id, quantity, unit_price, discount_amount)
VALUES
  (5001, 20260110, 101, 201, 2, 175000, 0),
  (5001, 20260110, 101, 207, 3, 18000, 5000),
  (5002, 20260112, 102, 203, 1, 850000, 50000),
  (5002, 20260112, 102, 204, 2, 149000, 0),
  (5003, 20260115, 103, 202, 1, 450000, 25000),
  (5003, 20260115, 103, 208, 5, 12000, 0),
  (5004, 20260118, 104, 205, 1, 650000, 50000),
  (5004, 20260118, 104, 206, 1, 375000, 0),
  (5005, 20260120, 105, 210, 2, 85000, 0),
  (5005, 20260120, 105, 208, 3, 12000, 2000),
  (5006, 20260203, 101, 209, 1, 550000, 50000),
  (5006, 20260203, 101, 201, 1, 175000, 0),
  (5007, 20260210, 102, 206, 2, 375000, 25000),
  (5007, 20260210, 102, 207, 4, 18000, 0),
  (5008, 20260218, 103, 203, 1, 850000, 0),
  (5008, 20260218, 103, 210, 2, 85000, 10000),
  (5009, 20260305, 104, 202, 2, 450000, 50000),
  (5009, 20260305, 104, 204, 3, 149000, 15000),
  (5010, 20260315, 105, 205, 1, 650000, 0),
  (5010, 20260315, 105, 209, 1, 550000, 25000);
