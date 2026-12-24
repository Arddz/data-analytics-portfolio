CREATE DATABASE IF NOT EXISTS retail_analytics;
USE  retail_analytics;

CREATE TABLE dim_customers(
customer_id INT,
customer_name VARCHAR(100) NOT NULL,
gender VARCHAR(10) NOT NULL CHECK(gender in('Male','Female')),
city VARCHAR(50),
join_date DATE NOT NULL,
PRIMARY KEY (customer_id));

CREATE TABLE dim_product(
product_id INT,
product_name VARCHAR(50) NOT NULL,
category VARCHAR(50) NOT NULL,
brand VARCHAR(50),
unit_price DECIMAL(12,2) NOT NULL CHECK(unit_price >= 0),
PRIMARY KEY(product_id)
);

CREATE TABLE dim_date(
date_id INT,
full_date DATE UNIQUE NOT NULL,
day TINYINT NOT NULL,
month TINYINT NOT NULL,
month_name VARCHAR(15) NOT NULL,
quarter TINYINT NOT NULL,
year SMALLINT NOT NULL,
day_name VARCHAR(15) NOT NULL,
is_weekend BOOLEAN NOT NULL,
PRIMARY KEY(date_id));

CREATE TABLE fact_sales(
sales_id INT AUTO_INCREMENT,
order_id INT NOT NULL,
date_id INT NOT NULL,
customer_id INT NOT NULL,
product_id INT NOT NULL,
quantity INT NOT NULL CHECK(quantity>0),
unit_price DECIMAL(12,2) NOT NULL,
discount_amount DECIMAL(12,2) NOT NULL DEFAULT 0 CHECK(discount_amount>=0),
sales_amount  DECIMAL(12,2) AS ((unit_price * quantity) - discount_amount),

PRIMARY KEY(sales_id),
FOREIGN KEY(date_id)  REFERENCES dim_date(date_id),
FOREIGN KEY(customer_id) REFERENCES dim_customers(customer_id),
FOREIGN KEY(product_id) REFERENCES dim_product(product_id));