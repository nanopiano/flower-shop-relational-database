-- ============================================
-- FlowerShopBlooms Reporting Examples
-- queries.sql
-- ============================================

USE FlowerShopBlooms;

-- READ-ONLY: Customers who placed rose orders
-- Orders are counted by order, not by flower quantity.
SELECT
    c.CustomerID,
    c.FirstName,
    c.LastName,
    c.Email,
    COUNT(DISTINCT o.OrderID) AS RoseOrderCount
FROM CUSTOMER c
JOIN `ORDER` o ON c.CustomerID = o.CustomerID
JOIN FLOWER_ORDER fo ON o.OrderID = fo.OrderID
JOIN FLOWER f ON fo.FlowerID = f.FlowerID
WHERE f.FlowerName LIKE '%Rose%'
GROUP BY c.CustomerID, c.FirstName, c.LastName, c.Email
HAVING COUNT(DISTINCT o.OrderID) > 1;

-- READ-ONLY: Employees handling matching supplier-event or Valentine orders
SELECT
    e.EmployeeID,
    e.FirstName,
    e.LastName,
    'Handled Supplier Event Order' AS Reason
FROM EMPLOYEE e
JOIN `ORDER` o ON e.EmployeeID = o.EmployeeID
JOIN FLOWER_ORDER fo ON o.OrderID = fo.OrderID
JOIN FLOWER f ON fo.FlowerID = f.FlowerID
WHERE EXISTS (
    SELECT 1
    FROM SUPPLIER_EVENT se
    WHERE se.SupplierID = f.SupplierID
)
UNION
SELECT
    e.EmployeeID,
    e.FirstName,
    e.LastName,
    'Handled Valentine Order for Customer' AS Reason
FROM EMPLOYEE e
JOIN `ORDER` o ON e.EmployeeID = o.EmployeeID
JOIN CUSTOMER c ON o.CustomerID = c.CustomerID
JOIN FLOWER_ORDER fo ON o.OrderID = fo.OrderID
JOIN FLOWER f ON fo.FlowerID = f.FlowerID
JOIN FLOWER_CATEGORY fc ON f.FlowerID = fc.FlowerID
JOIN CATEGORY cat ON fc.CategoryID = cat.CategoryID
WHERE cat.CategoryName = 'Valentine Day'
  AND c.FirstName LIKE '%n';

-- READ-ONLY: Highest spending customers on year-round flowers
SELECT
    c.CustomerID,
    c.FirstName,
    c.LastName,
    c.CustomerStatus,
    SUM(fo.UnitPrice * fo.Quantity) AS TotalSpent
FROM CUSTOMER c
JOIN `ORDER` o ON c.CustomerID = o.CustomerID
JOIN FLOWER_ORDER fo ON o.OrderID = fo.OrderID
JOIN FLOWER f ON fo.FlowerID = f.FlowerID
WHERE f.FlowerType = 'Y'
  AND o.OrderDate >= '2024-01-01'
GROUP BY c.CustomerID, c.FirstName, c.LastName, c.CustomerStatus
HAVING TotalSpent > 50
ORDER BY TotalSpent DESC;

-- MUTATION EXAMPLES (disabled on purpose)
-- Remove both leading comment characters to run an example.
-- CREATE VIEW loyalroselovers AS
-- SELECT ...;
-- UPDATE CUSTOMER SET CustomerStatus = 'VIP' WHERE ...;
