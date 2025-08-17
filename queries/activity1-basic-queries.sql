
-- Query to retrieve product details with stock levels
-- This query sorts products by price in ascending order

SELECT
    p.name AS ProductName,
    c.category_name AS Category,
    p.price AS Price,
    COALESCE(SUM(i.quantity), 0) AS StockLevel
FROM
    products p
LEFT JOIN
    categories c ON p.category_id = c.category_id
LEFT JOIN
    inventory i ON p.product_id = i.product_id
GROUP BY
    p.product_id, p.name, c.category_name, p.price
ORDER BY
    p.price ASC;

-- Query to filter products in a specific category
-- This query sorts products by price in ascending order

SELECT
    p.name AS ProductName,
    c.category_name AS Category,
    p.price AS Price,
    COALESCE(SUM(i.quantity), 0) AS StockLevel
FROM
    products p
JOIN
    categories c ON p.category_id = c.category_id
LEFT JOIN
    inventory i ON p.product_id = i.product_id
WHERE
    c.category_name = 'Electronics'
GROUP BY
    p.product_id, p.name, c.category_name, p.price
ORDER BY
    p.price ASC;

-- Query to find products with low stock levels (less than 10)
-- This query sorts products by price in ascending order

SELECT
    p.name AS ProductName,
    c.category_name AS Category,
    p.price AS Price,
    COALESCE(SUM(i.quantity), 0) AS StockLevel
FROM
    products p
LEFT JOIN
    categories c ON p.category_id = c.category_id
LEFT JOIN
    inventory i ON p.product_id = i.product_id
GROUP BY
    p.product_id, p.name, c.category_name, p.price
HAVING
    StockLevel < 10
ORDER BY
    p.price ASC;