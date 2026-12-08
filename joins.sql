USE northwind;
-- 1. List the product id, product name, unit price and category name of all products.
-- Order by category name and within that, by product name.
SELECT ProductID, ProductName, UnitPrice, categories.CategoryName AS category_name
FROM products
JOIN categories
    ON products.CategoryID = categories.CategoryID
ORDER BY category_name, ProductName;

-- 2. List the product id, product name, unit price and supplier name of all products
-- that cost more than $75. Order by product name.
SELECT ProductID, ProductName, UnitPrice, suppliers.CompanyName AS company_name
FROM products
JOIN suppliers
    ON products.SupplierID = suppliers.SupplierID
WHERE products.UnitPrice > 75
ORDER BY ProductName;

-- 3. List the product id, product name, unit price, category name, and supplier name
-- of every product. Order by product name.
SELECT ProductID, ProductName, UnitPrice, categories.CategoryName AS category_name, suppliers.CompanyName AS company_name
FROM products
JOIN suppliers
    ON products.SupplierID = suppliers.SupplierID
JOIN categories
    ON products.CategoryID = categories.CategoryID
ORDER BY ProductName;
