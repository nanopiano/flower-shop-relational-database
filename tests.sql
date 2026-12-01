-- ============================================
-- FlowerShopBlooms Basic Validation
-- tests.sql
-- ============================================

USE FlowerShopBlooms;

SELECT 'EXPECTED_TABLES' AS TestName, COUNT(*) AS TableCount
FROM information_schema.tables
WHERE table_schema = 'FlowerShopBlooms'
  AND table_name IN (
      'SUPPLIER','FLOWER','YEARROUND','SEASONAL','CATEGORY','EMPLOYEE',
      'FLOWER_CATEGORY','CUSTOMER','EVENT','ORDER','FLOWER_ORDER','SUPPLIER_EVENT'
  );

SELECT 'SUBTYPE_COVERAGE' AS TestName,
       COUNT(*) AS FlowerCount,
       SUM(f.FlowerType = 'Y' AND y.FlowerID IS NOT NULL
           OR f.FlowerType = 'S' AND s.FlowerID IS NOT NULL) AS ValidSubtypeCount
FROM FLOWER f
LEFT JOIN YEARROUND y ON y.FlowerID = f.FlowerID
LEFT JOIN SEASONAL s ON s.FlowerID = f.FlowerID;

SELECT 'SAMPLE_FLOWERS' AS TestName, COUNT(*) AS FlowerCount FROM FLOWER;
SELECT 'SAMPLE_ORDERS' AS TestName, COUNT(*) AS OrderCount FROM `ORDER`;

SELECT 'ROSE_CATEGORY' AS TestName, COUNT(*) AS RowCount
FROM FLOWER f
JOIN FLOWER_CATEGORY fc ON fc.FlowerID = f.FlowerID
JOIN CATEGORY c ON c.CategoryID = fc.CategoryID
WHERE f.FlowerName = 'Rose' AND c.CategoryName = 'Valentine Day';

-- The following statements demonstrate constraints and cascade behavior.
-- Run these only in a disposable test database.
-- INSERT INTO FLOWER_ORDER (FlowerID, OrderID, Quantity, UnitPrice)
-- VALUES (999, 601, 1, 5.00); -- should fail: unknown flower
-- INSERT INTO FLOWER_ORDER (FlowerID, OrderID, Quantity, UnitPrice)
-- VALUES (201, 601, 0, 5.00); -- should fail: quantity must be positive
-- INSERT INTO FLOWER (FlowerID, FlowerName, SupplierID, FlowerType)
-- VALUES (999, 'Invalid flower', 999, 'Y'); -- should fail: unknown supplier
-- DELETE FROM FLOWER WHERE FlowerID = 201; -- cascade should remove matching flower lines
