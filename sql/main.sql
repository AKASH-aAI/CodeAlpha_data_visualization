show databases;

use ecommerce;
show tables;

CREATE TABLE ecommerce (
    OrderID VARCHAR(20) PRIMARY KEY,
    OrderDate DATE,
    CustomerID VARCHAR(20),
    CustomerName VARCHAR(100),
    ProductID VARCHAR(20),
    ProductName VARCHAR(150),
    Category VARCHAR(100),
    Brand VARCHAR(100),
    Quantity INT,
    UnitPrice DECIMAL(10,2),
    Discount DECIMAL(5,2),
    Tax DECIMAL(10,2),
    ShippingCost DECIMAL(10,2),
    TotalAmount DECIMAL(12,2),
    PaymentMethod VARCHAR(50),
    OrderStatus VARCHAR(50),
    City VARCHAR(100),
    State VARCHAR(100),
    Country VARCHAR(100),
    SellerID VARCHAR(20)
);

RENAME TABLE ecommerce TO amazonsales;


SELECT COUNT(*) AS Total_Orders
FROM amazonsales;


SELECT * FROM amazonsales
LIMIT 10 ;


DESCRIBE amazonsales;

SELECT count(DISTINCT CustomerID) 
as nuique_customers from amazonsales;


SELECT count(DISTINCT ProductID) as 
unique_product FROM amazonsales;

SELECT
min(OrderDate) as min_date,
max(OrderDate) as max_date
FROM amazonsales;


SELECT
SUM(CustomerName IS NULL) AS CustomerName,
SUM(ProductName IS NULL) AS ProductName,
SUM(Category IS NULL) AS Category,
SUM(Brand IS NULL) AS Brand,
SUM(City IS NULL) AS City,
SUM(State IS NULL) AS State,
SUM(Country IS NULL) AS Country
FROM amazonsales;

SELECT OrderID , count(*) 
FROM amazonsales GROUP BY 
OrderID HAVING count(*) >1;


SELECT PaymentMethod,
count(*) as orders
FROM amazonsales GROUP BY
PaymentMethod ORDER BY orders DESC;

SELECT category, sum(Quantity)
as total_qty FROM amazonsales GROUP BY
Category ORDER BY total_qty DESC;

SELECT
Category,
ROUND(SUM(TotalAmount),2) AS Revenue
FROM amazonsales
GROUP BY Category
ORDER BY Revenue DESC;

SELECT
ProductName,
ROUND(SUM(TotalAmount),2) AS Revenue
FROM amazonsales
GROUP BY ProductName
ORDER BY Revenue DESC
LIMIT 10;

SELECT
City,
ROUND(SUM(TotalAmount),2) AS Revenue
FROM amazonsales
GROUP BY City
ORDER BY Revenue DESC;

SELECT * from amazonsales;