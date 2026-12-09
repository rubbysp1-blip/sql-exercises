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

-- 4. What is the product name(s) and categories of the most expensive products?
-- HINT: Find the max price in a subquery and then use that in your more complex
-- query that joins products with categories.
SELECT ProductName, categories.CategoryName AS category_name
FROM products
JOIN categories
    ON products.CategoryID = categories.CategoryID
WHERE products.UnitPrice IN (SELECT MAX(products.UnitPrice)
                            FROM products);

-- 5. List the order id, ship name, ship address, and shipping company name of every
-- order that shipped to Germany.
SELECT OrderID, ShipName, ShipAddress, shippers.CompanyName AS company_name
FROM orders
JOIN shippers
    ON orders.ShipVia = shippers.ShipperID
WHERE orders.ShipCountry LIKE 'Germany';

-- 6. List the order id, order date, ship name, ship address of all orders that ordered
-- "Sasquatch Ale
SELECT orders.OrderID, OrderDate, ShipName, ShipAddress
FROM orders
JOIN `order details`
    ON orders.OrderID = `order details`.OrderID
JOIN products
    ON products.ProductID = `order details`.ProductID
WHERE products.ProductName LIKE 'Sasquatch Ale';