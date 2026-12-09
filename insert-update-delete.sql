DESCRIBE suppliers;

SELECT LAST_INSERT_ID();

-- 1. Add a new supplier.
INSERT INTO suppliers(CompanyName)
VALUES ('Terry Jerrys'); 

-- 2. Add a new product provided by that supplier
DESCRIBE products;
INSERT INTO products(ProductName, UnitPrice, Discontinued)
VALUES ('Matcha', 1, 1);

-- 3. List all products and their suppliers.
-- USE northwind;
SELECT ProductID, CompanyName, products.SupplierID
FROM products
LEFT JOIN suppliers
    ON products.SupplierID = suppliers.SupplierID;

-- 4. Raise the price of your new product by 15%.
UPDATE products
SET UnitPrice = (UnitPrice * 1.15)
WHERE ProductID = LAST_INSERT_ID();

-- 5. List the products and prices of all products from that supplier.
SELECT ProductID, UnitPrice
FROM products;

-- 6. Delete the new product.
DELETE FROM products
WHERE ProductID = LAST_INSERT_ID();

-- 7. Delete the new supplier.
DELETE FROM suppliers
WHERE SupplierID = LAST_INSERT_ID();

-- 8. List all products.
SELECT *
FROM products;

-- 9. List all suppliers.
SELECT *
FROM suppliers;
