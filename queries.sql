
-- ==========================================
-- NORTHWIND DATABASE SQL ANALYSIS
-- ==========================================


-- ==========================================
-- 1. TOP 10 PRODUCTS BY REVENUE
-- ==========================================

SELECT
    p.ProductID,
    p.ProductName,
    SUM(od.Quantity) AS TotalQuantitySold,
    ROUND(
        SUM(od.UnitPrice * od.Quantity * (1 - od.Discount)),
        2
    ) AS TotalRevenue
FROM "Order Details" od
JOIN Products p
    ON od.ProductID = p.ProductID
GROUP BY
    p.ProductID,
    p.ProductName
ORDER BY
    TotalRevenue DESC
LIMIT 10;


-- ==========================================
-- 2. TOP 10 CUSTOMERS BY REVENUE
-- ==========================================

SELECT
    c.CustomerID,
    c.CompanyName,
    c.Country,
    ROUND(
        SUM(od.UnitPrice * od.Quantity * (1 - od.Discount)),
        2
    ) AS TotalRevenue
FROM Customers c
JOIN Orders o
    ON c.CustomerID = o.CustomerID
JOIN "Order Details" od
    ON o.OrderID = od.OrderID
GROUP BY
    c.CustomerID,
    c.CompanyName,
    c.Country
ORDER BY
    TotalRevenue DESC
LIMIT 10;


-- ==========================================
-- 3. MONTHLY SALES TRENDS
-- ==========================================

SELECT
    strftime('%Y-%m', o.OrderDate) AS SalesMonth,
    ROUND(
        SUM(od.UnitPrice * od.Quantity * (1 - od.Discount)),
        2
    ) AS MonthlyRevenue
FROM Orders o
JOIN "Order Details" od
    ON o.OrderID = od.OrderID
GROUP BY
    SalesMonth
ORDER BY
    SalesMonth;


-- ==========================================
-- 4. BEST-PERFORMING PRODUCT CATEGORIES
-- ==========================================

SELECT
    cat.CategoryID,
    cat.CategoryName,
    SUM(od.Quantity) AS TotalQuantitySold,
    ROUND(
        SUM(od.UnitPrice * od.Quantity * (1 - od.Discount)),
        2
    ) AS TotalRevenue
FROM "Order Details" od
JOIN Products p
    ON od.ProductID = p.ProductID
JOIN Categories cat
    ON p.CategoryID = cat.CategoryID
GROUP BY
    cat.CategoryID,
    cat.CategoryName
ORDER BY
    TotalRevenue DESC;


-- ==========================================
-- 5. CUSTOMER PURCHASE FREQUENCY
-- ==========================================

SELECT
    c.CustomerID,
    c.CompanyName,
    c.Country,
    COUNT(DISTINCT o.OrderID) AS PurchaseFrequency,
    ROUND(
        SUM(od.UnitPrice * od.Quantity * (1 - od.Discount)),
        2
    ) AS TotalRevenue
FROM Customers c
JOIN Orders o
    ON c.CustomerID = o.CustomerID
JOIN "Order Details" od
    ON o.OrderID = od.OrderID
GROUP BY
    c.CustomerID,
    c.CompanyName,
    c.Country
ORDER BY
    PurchaseFrequency DESC;
