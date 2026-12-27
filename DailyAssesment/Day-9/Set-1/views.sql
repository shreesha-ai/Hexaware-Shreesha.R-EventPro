
-- 1. Create Database
IF DB_ID('RetailViewsDB') IS NULL
    CREATE DATABASE RetailViewsDB;
GO

USE RetailViewsDB;
GO

-- 2. Create Customers Table
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(100),
    Email VARCHAR(100)
);
GO

-- 3. Create Products Table
CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100),
    CostPrice DECIMAL(10,2),
    SellingPrice DECIMAL(10,2),
    Stock INT,
    Supplier VARCHAR(100)
);
GO

-- 4. Create Orders Table
CREATE TABLE Orders (
    OrderID INT IDENTITY(1001,1) PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE DEFAULT GETDATE(),
    OrderStatus VARCHAR(30),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);
GO

-- 5. Create OrderLines Table
CREATE TABLE OrderLines (
    OrderLineID INT IDENTITY(1,1) PRIMARY KEY,
    OrderID INT,
    ProductID INT,
    Quantity INT,
    UnitPrice DECIMAL(10,2),
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);
GO

-- 6. Create FollowUps Table
CREATE TABLE FollowUps (
    FollowUpID INT IDENTITY(1,1) PRIMARY KEY,
    OrderID INT,
    FollowUpDate DATE DEFAULT GETDATE(),
    Remarks VARCHAR(200),
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID)
);
GO

-- 7. Insert Sample Customers
INSERT INTO Customers VALUES
(1, 'Arun', 'arun@gmail.com'),
(2, 'Priya', 'priya@gmail.com'),
(3, 'Kavin', 'kavin@gmail.com');
GO

-- 8. Insert Sample Products
INSERT INTO Products VALUES
(101, 'Laptop', 35000, 45000, 5, 'Dell'),
(102, 'Mouse', 200, 500, 25, 'HP'),
(103, 'Keyboard', 500, 1000, 8, 'Logitech'),
(104, 'Monitor', 8000, 12000, 0, 'Samsung');
GO

-- 9. Insert Sample Orders
INSERT INTO Orders (CustomerID, OrderDate, OrderStatus)
VALUES
(1, DATEADD(DAY, -5, GETDATE()), 'Pending'),
(2, GETDATE(), 'Completed'),
(3, DATEADD(DAY, -4, GETDATE()), 'Pending');
GO

-- 10. Insert Sample Order Lines
INSERT INTO OrderLines
(OrderID, ProductID, Quantity, UnitPrice)
VALUES
(1001, 101, 1, 45000),
(1001, 102, 2, 500),
(1002, 103, 1, 1000),
(1003, 104, 1, 12000);
GO

-- TASK 1: Create Order Summary View
CREATE VIEW vw_order_summary
AS
SELECT
    o.OrderID,
    c.CustomerName,
    o.OrderDate,
    o.OrderStatus,
    p.ProductName,
    ol.Quantity,
    ol.UnitPrice
FROM Orders o
JOIN Customers c
    ON o.CustomerID = c.CustomerID
JOIN OrderLines ol
    ON o.OrderID = ol.OrderID
JOIN Products p
    ON ol.ProductID = p.ProductID;
GO

-- TASK 2: Create Low Stock View
CREATE VIEW vw_low_stock
AS
SELECT
    ProductID,
    ProductName,
    Stock,
    SellingPrice
FROM Products
WHERE Stock < 10;
GO

-- TASK 3: Create Updatable View with CHECK OPTION
CREATE VIEW vw_available_products
AS
SELECT
    ProductID,
    ProductName,
    SellingPrice,
    Stock
FROM Products
WHERE Stock > 0
WITH CHECK OPTION;
GO

-- TASK 4: Test Views

-- Order Summary
SELECT * FROM vw_order_summary;
GO

-- Low Stock Products
SELECT * FROM vw_low_stock;
GO

-- Available Products
SELECT * FROM vw_available_products;
GO
