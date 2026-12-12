-- =====================================
-- 1. DATABASE & TABLE CREATION
-- =====================================



create database ECommerceAnalystics;

use ECommerceAnalystics;

CREATE TABLE Categories
(
    category_id INT PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL
);

CREATE TABLE Products
(
    product_id INT PRIMARY KEY,
    product_name VARCHAR(150) NOT NULL,
    category_id INT NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    stock_quantity INT NOT NULL,

    FOREIGN KEY (category_id)
    REFERENCES Categories(category_id)
);

CREATE TABLE Customers
(
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    city VARCHAR(100),
    registration_date DATE NOT NULL
);

CREATE TABLE Orders
(
    order_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date DATE NOT NULL,
    order_status VARCHAR(30) NOT NULL,

    FOREIGN KEY (customer_id)
    REFERENCES Customers(customer_id)
);

CREATE TABLE Order_Items
(
    order_item_id INT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL,

    FOREIGN KEY (order_id)
    REFERENCES Orders(order_id),

    FOREIGN KEY (product_id)
    REFERENCES Products(product_id)
);

CREATE TABLE Payments
(
    payment_id INT PRIMARY KEY,
    order_id INT NOT NULL,
    payment_date DATE NOT NULL,
    payment_method VARCHAR(30) NOT NULL,
    payment_status VARCHAR(30) NOT NULL,
    amount DECIMAL(10,2) NOT NULL,

    FOREIGN KEY (order_id)
    REFERENCES Orders(order_id)
);



-- =====================================
-- 2. SAMPLE DATA INSERTION
-- =====================================



INSERT INTO Categories
(category_id, category_name)
VALUES
(1, 'Electronics'),
(2, 'Clothing'),
(3, 'Home & Kitchen'),
(4, 'Beauty')

INSERT INTO Products
(product_id, product_name, category_id, price, stock_quantity)
VALUES
(101, 'Laptop', 1, 65000.00, 20),
(102, 'Smartphone', 1, 25000.00, 50),
(103, 'Headphones', 1, 1999.00, 100),
(104, 'T-Shirt', 2, 799.00, 80),
(105, 'Jeans', 2, 1499.00, 60),
(106, 'Sofa', 3, 35000.00, 10),
(107, 'Mixer Grinder', 3, 2999.00, 25),
(108, 'Face Cream', 4, 499.00, 100),
(109, 'Football', 5, 899.00, 40),
(110, 'Cricket Bat', 5, 2499.00, 30);

INSERT INTO Customers
(customer_id, customer_name, email, city, registration_date)
VALUES
(1, 'Rahul Sharma', 'rahul@gmail.com', 'Delhi', '2025-01-10'),
(2, 'Aman Verma', 'aman@gmail.com', 'Mumbai', '2025-01-15'),
(3, 'Priya Singh', 'priya@gmail.com', 'Agra', '2025-02-05'),
(4, 'Rohit Kumar', 'rohit@gmail.com', 'Jaipur', '2025-02-12'),
(5, 'Neha Gupta', 'neha@gmail.com', 'Delhi', '2025-03-01'),
(6, 'Vikas Yadav', 'vikas@gmail.com', 'Lucknow', '2025-03-10'),
(7, 'Sneha Jain', 'sneha@gmail.com', 'Mumbai', '2025-03-15'),
(8, 'Arjun Mehta', 'arjun@gmail.com', 'Agra', '2025-04-01'),
(9, 'Karan Singh', 'karan@gmail.com', 'Jaipur', '2025-04-10'),
(10, 'Pooja Sharma', 'pooja@gmail.com', 'Delhi', '2025-04-20');

INSERT INTO Orders
(order_id, customer_id, order_date, order_status)
VALUES
(1001, 1, '2025-05-01', 'Delivered'),
(1002, 2, '2025-05-03', 'Delivered'),
(1003, 3, '2025-05-05', 'Shipped'),
(1004, 1, '2025-05-10', 'Delivered'),
(1005, 4, '2025-05-12', 'Cancelled'),
(1006, 5, '2025-05-15', 'Processing'),
(1007, 6, '2025-05-18', 'Delivered'),
(1008, 2, '2025-05-20', 'Delivered'),
(1009, 7, '2025-05-22', 'Shipped'),
(1010, 8, '2025-05-25', 'Delivered'),
(1011, 3, '2025-06-01', 'Delivered'),
(1012, 9, '2025-06-05', 'Processing'),
(1013, 10, '2025-06-10', 'Delivered'),
(1014, 1, '2025-06-15', 'Shipped'),
(1015, 5, '2025-06-20', 'Delivered');

INSERT INTO Order_Items
(order_item_id, order_id, product_id, quantity, unit_price)
VALUES
(1, 1001, 101, 1, 65000),
(2, 1001, 103, 2, 1999),
(3, 1002, 102, 1, 25000),
(4, 1002, 104, 2, 799),
(5, 1003, 105, 1, 1499),
(6, 1003, 108, 2, 499),
(7, 1004, 103, 1, 1999),
(8, 1004, 109, 2, 899),
(9, 1005, 106, 1, 35000),
(10, 1006, 107, 1, 2999),
(11, 1007, 110, 1, 2499),
(12, 1008, 102, 1, 25000),
(13, 1008, 103, 1, 1999),
(14, 1009, 104, 3, 799),
(15, 1010, 101, 1, 65000),
(16, 1011, 108, 3, 499),
(17, 1011, 109, 1, 899),
(18, 1012, 106, 1, 35000),
(19, 1013, 105, 2, 1499),
(20, 1014, 102, 1, 25000),
(21, 1015, 110, 2, 2499);

INSERT INTO Payments
(payment_id, order_id, payment_date, payment_method, payment_status, amount)
VALUES
(1, 1001, '2025-05-01', 'UPI', 'Paid', 68998),
(2, 1002, '2025-05-03', 'Credit Card', 'Paid', 26598),
(3, 1003, '2025-05-05', 'Debit Card', 'Paid', 2497),
(4, 1004, '2025-05-10', 'UPI', 'Paid', 3797),
(5, 1005, '2025-05-12', 'Credit Card', 'Failed', 35000),
(6, 1006, '2025-05-15', 'COD', 'Pending', 2999),
(7, 1007, '2025-05-18', 'UPI', 'Paid', 2499),
(8, 1008, '2025-05-20', 'Credit Card', 'Paid', 26999),
(9, 1009, '2025-05-22', 'COD', 'Pending', 2397),
(10, 1010, '2025-05-25', 'UPI', 'Paid', 65000),
(11, 1011, '2025-06-01', 'Debit Card', 'Paid', 2396),
(12, 1012, '2025-06-05', 'UPI', 'Failed', 35000),
(13, 1013, '2025-06-10', 'Credit Card', 'Paid', 2998),
(14, 1014, '2025-06-15', 'UPI', 'Paid', 25000),
(15, 1015, '2025-06-20', 'COD', 'Pending', 4998);



-- =====================================
-- 3. DATA QUALITY CHECK
-- =====================================

-- Total Records in Each Table

SELECT COUNT(*) AS TotalCustomers
FROM Customers;

SELECT COUNT(*) AS TotalOrders
FROM Orders;

SELECT COUNT(*) AS TotalProducts
FROM Products;

SELECT COUNT(*) AS TotalOrderItems
FROM Order_Items;

SELECT COUNT(*) AS TotalCategories
FROM Categories;

SELECT COUNT(*) AS TotalPayments
FROM Payments;



-- =====================================
-- 4. BASIC DATA EXPLORATION
-- =====================================

-- =====================================
-- BASIC LEVEL QUESTIONS (Q1-Q8)
-- =====================================

-- Q1. Find all unique cities where customers are located.

SELECT DISTINCT city
FROM Customers;

-- Q2. Find the total number of unique cities where customers are located.

SELECT COUNT(DISTINCT city) AS TotalUniqueCities
FROM Customers;

-- Q3. Find the minimum, maximum and average product price.

SELECT
    MIN(price) AS MinimumPrice,
    MAX(price) AS MaximumPrice,
    AVG(price) AS AveragePrice
FROM Products;

-- Q4. Find the total quantity of products available in stock.

SELECT
    SUM(stock_quantity) AS TotalStock
FROM Products;

-- Q5. Find the total number of products in each category.

SELECT
    category_id,
    COUNT(*) AS TotalProducts
FROM Products
GROUP BY category_id;

-- Q6. Find the total number of products in each category along with category name.

SELECT
    C.category_name,
    COUNT(P.product_id) AS TotalProducts
FROM Categories C
INNER JOIN Products P
    ON C.category_id = P.category_id
GROUP BY C.category_name;

-- Q7. Find the total number of orders placed by each customer.

SELECT
    customer_id,
    COUNT(order_id) AS TotalOrders
FROM Orders
GROUP BY customer_id;

-- Q8. Find all customers who have never placed an order.

SELECT
    C.customer_id,
    C.customer_name
FROM Customers C
LEFT JOIN Orders O
    ON C.customer_id = O.customer_id
WHERE O.order_id IS NULL;


-- =====================================
-- INTERMEDIATE LEVEL QUESTIONS (Q9-Q15)
-- =====================================


-- Q9. Find the total sales generated by each product.

SELECT
    P.product_name,
    SUM(OI.quantity * OI.unit_price) AS TotalSales
FROM Products P
INNER JOIN Order_Items OI
    ON P.product_id = OI.product_id
GROUP BY P.product_name;
-- Q10. Find the total revenue generated from all orders.

SELECT
    SUM(quantity * unit_price) AS TotalRevenue
FROM Order_Items;

-- Q11. Find the total revenue generated by each customer.

SELECT
    C.customer_id,
    C.customer_name,
    SUM(OI.quantity * OI.unit_price) AS TotalRevenue
FROM Customers C
INNER JOIN Orders O
    ON C.customer_id = O.customer_id
INNER JOIN Order_Items OI
    ON O.order_id = OI.order_id
GROUP BY
    C.customer_id,
    C.customer_name;

-- Q12. Find customers whose total spending is greater than 50000.

SELECT
    C.customer_id,
    C.customer_name,
    SUM(OI.quantity * OI.unit_price) AS TotalSpending
FROM Customers C
INNER JOIN Orders O
    ON C.customer_id = O.customer_id
INNER JOIN Order_Items OI
    ON O.order_id = OI.order_id
GROUP BY
    C.customer_id,
    C.customer_name
HAVING SUM(OI.quantity * OI.unit_price) > 50000;

-- Q13. Find products that have never been ordered.

SELECT
    P.product_id,
    P.product_name
FROM Products P
LEFT JOIN Order_Items OI
    ON P.product_id = OI.product_id
WHERE OI.product_id IS NULL;

-- Q14. Find the total revenue generated by each product category.

SELECT
    C.category_name,
    SUM(OI.quantity * OI.unit_price) AS TotalRevenue
FROM Categories C
INNER JOIN Products P
    ON C.category_id = P.category_id
INNER JOIN Order_Items OI
    ON P.product_id = OI.product_id
GROUP BY C.category_name;

-- Q15. Find customers who have placed more than 2 orders.

SELECT
    C.customer_id,
    C.customer_name,
    COUNT(O.order_id) AS TotalOrders
FROM Customers C
INNER JOIN Orders O
    ON C.customer_id = O.customer_id
GROUP BY
    C.customer_id,
    C.customer_name
HAVING COUNT(O.order_id) > 2;


-- =====================================
-- ADVANCED LEVEL QUESTIONS (Q16-Q20)
-- =====================================

-- Q16. Find the highest-priced product in each category.

SELECT
    C.category_name,
    P.product_name,
    P.price
FROM Products P
INNER JOIN Categories C
    ON P.category_id = C.category_id
WHERE P.price =
(
    SELECT MAX(P2.price)
    FROM Products P2
    WHERE P2.category_id = P.category_id
);

-- Q17. Find monthly revenue.

SELECT
    YEAR(O.order_date) AS OrderYear,
    MONTH(O.order_date) AS OrderMonth,
    SUM(OI.quantity * OI.unit_price) AS MonthlyRevenue
FROM Orders O
INNER JOIN Order_Items OI
    ON O.order_id = OI.order_id
GROUP BY
    YEAR(O.order_date),
    MONTH(O.order_date)
ORDER BY
    OrderYear,
    OrderMonth;

-- Q18. Find the total number of orders in each order status.

SELECT
    order_status,
    COUNT(order_id) AS TotalOrders
FROM Orders
GROUP BY order_status
ORDER BY TotalOrders DESC;

-- Q19. Find the second highest-priced product in each category.

WITH RankedProducts AS
(
    SELECT
        C.category_name,
        P.product_name,
        P.price,
        DENSE_RANK() OVER
        (
            PARTITION BY P.category_id
            ORDER BY P.price DESC
        ) AS PriceRank
    FROM Products P
    INNER JOIN Categories C
        ON P.category_id = C.category_id
)
SELECT
    category_name,
    product_name,
    price
FROM RankedProducts
WHERE PriceRank = 2;

-- Q20. Find the top 3 best-selling products based on total quantity sold.

SELECT TOP 3
    P.product_id,
    P.product_name,
    SUM(OI.quantity) AS TotalQuantitySold
FROM Products P
INNER JOIN Order_Items OI
    ON P.product_id = OI.product_id
GROUP BY
    P.product_id,
    P.product_name
ORDER BY
    TotalQuantitySold DESC;



    -- FINAL CHECK: Verify all project tables and row counts.

SELECT 'Customers' AS TableName, COUNT(*) AS TotalRows FROM Customers
UNION ALL
SELECT 'Orders', COUNT(*) FROM Orders
UNION ALL
SELECT 'Products', COUNT(*) FROM Products
UNION ALL
SELECT 'Order_Items', COUNT(*) FROM Order_Items
UNION ALL
SELECT 'Categories', COUNT(*) FROM Categories
UNION ALL
SELECT 'Payments', COUNT(*) FROM Payments;


