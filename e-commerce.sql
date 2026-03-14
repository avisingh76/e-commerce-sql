CREATE DATABASE e_commerce;

-- Creating Tables--

CREATE TABLE customers(
	customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50) NOT NULL,
    country VARCHAR(50),
    city VARCHAR(50),
    registration_date DATE
);
CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(50) NOT NULL,
    category VARCHAR(50),
    stock_quantity INT
);
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    total_amount DECIMAL(10,2),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);
CREATE TABLE order_details (
    order_detail_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    unit_price DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

-- Filling the values --

INSERT INTO customers (customer_id, customer_name, country, city, registration_date)
VALUES
(1, 'John Smith', 'USA', 'New York', '2023-01-15'),
(2, 'Sarah Ahmed', 'UAE', 'Dubai', '2023-02-20'),
(3, 'Mike Johnson', 'UK', 'London', '2023-01-10'),
(4, 'Lisa Chen', 'USA', 'Chicago', '2023-03-05'),
(5, 'Ahmed Ali', 'UAE', 'Abu Dhabi', '2023-02-28');
INSERT INTO products (product_id, product_name, category, stock_quantity)
VALUES
(201, 'Laptop', 'Electronics', 50),
(202, 'Mouse', 'Electronics', 200),
(203, 'Chair', 'Furniture', 75),
(204, 'Desk', 'Furniture', 30),
(205, 'Headphones', 'Electronics', 150);
INSERT INTO orders (order_id, customer_id, order_date, total_amount)
VALUES
(101, 1, '2023-06-01', 250.00),
(102, 1, '2023-06-15', 180.00),
(103, 2, '2023-06-10', 450.00),
(104, 3, '2023-06-05', 320.00),
(105, 4, '2023-06-20', 550.00);
INSERT INTO order_details (order_detail_id, order_id, product_id, quantity, unit_price)
VALUES
(1, 101, 201, 1, 200.00),
(2, 101, 202, 2, 25.00),
(3, 102, 205, 1, 180.00),
(4, 103, 201, 2, 225.00),
(5, 104, 203, 2, 160.00);

SELECT * FROM customers;
SELECT * FROM products;
SELECT * FROM orders;
SELECT * FROM order_details;

-- TASK 1 : Filtering and Sorting -- 

SELECT customer_id,customer_name,country,city
FROM customers 
WHERE country NOT IN ('UK','UAE')
ORDER BY country ASC, customer_name DESC;

-- NOT IN is used because we want to exclude multiple values from the country column in a clean and readable way. 
/*Problems with != approach:
It becomes harder to read as the number of values increases.
It is less maintainable if more countries need to be excluded.
NOT IN is designed specifically for checking that a value does not belong to a list.*/

/*Sorting happens in two levels:
Primary Sort: country ASC
Results are grouped alphabetically by country (A → Z).

Secondary Sort: customer_name DESC
Within each country group, customer names are sorted Z → A.

The second column only affects rows where the first column has the same value.*/

-- TASK 2: AGGREGATION and GROUPING with HAVING --

SELECT country, COUNT(customer_id) AS total_customers
FROM customers
GROUP BY country
HAVING COUNT(customer_id) > 5
ORDER BY total_customers DESC;

/*HAVING is used because we are filtering grouped results that use an aggregate function.
WHERE filters individual rows before grouping
HAVING filters groups after aggregation
Since COUNT(customer_id) is an aggregate calculation, we must use HAVING.*/

/* SQL statements are logically executed in this order:
FROM
Select the table(s) involved.
WHERE
Filter rows before grouping.
GROUP BY
Group rows with the same values.
HAVING
Filter grouped results based on aggregate conditions.
SELECT
Choose which columns to display.
ORDER BY
Sort the final result. */

/* WHERE COUNT(customer_id) > 5
This would cause an SQL error beacuse WHERE clause is executed before aggregation.
At that stage, COUNT(customer_id) has not been calculated yet. */

-- TASK 3: Joining Tables with Aggregatrion

SELECT p.category, SUM(od.quantity * od.unit_price) AS total_revenue
FROM order_details od
JOIN products p ON od.product_id = p.product_id
GROUP BY p.category
HAVING SUM(od.quantity * od.unit_price) > 1000
ORDER BY total_revenue DESC;

/* Two tables are joined:
1.order_details
2.products
Explanation: order_details contains the product_id for each order line and products contains the product category
The join connects each order detail to its corresponding product. */ 

/* The revenue calculation uses data from two different tables
Without the JOIN:
We would know the revenue per product
But we would not know the product category
The JOIN links order transactions with product information. */

/* Revenue per order detail is calculated as:
quantity × unit_price
Then we use the aggregate function:
SUM(od.quantity * od.unit_price)
This adds all revenues belonging to the same category. */

/*
GROUP BY p.category
This groups all rows that share the same product category */
