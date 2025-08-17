
-- Query to retrieve product sales by date, store, and supplier

SELECT
    p.product_id,
    p.name AS product_name,
    s.sale_date,
    s.store_id,
    st.location AS store_location,
    s.quantity_sold,
    sup.supplier_id,
    sup.supplier_name
FROM sales s
JOIN products p ON s.product_id = p.product_id
JOIN suppliers sup ON p.supplier_id = sup.supplier_id
JOIN stores st ON s.store_id = st.store_id
ORDER BY s.sale_date, p.product_id, s.store_id;

-- Query to find Sum of Units Sold per Product

-- (Unoptimized)

SELECT
    p.product_id,
    p.name AS product_name,
    (
        SELECT COALESCE(SUM(s.quantity_sold), 0)
        FROM sales s
        WHERE s.product_id = p.product_id
    ) AS total_units_sold
FROM products p
ORDER BY total_units_sold DESC;

-- Optimization notes: The scalar subquery in the SELECT clause can become a performance bottleneck,
-- especially with a large products table.

-- (Optimized)

SELECT
    p.product_id,
    p.name AS product_name,
    COALESCE(SUM(s.quantity_sold), 0) AS total_units_sold
FROM products p
LEFT JOIN sales s ON p.product_id = s.product_id
GROUP BY p.product_id, p.name
ORDER BY total_units_sold DESC;

-- Query to find Count of Delayed Deliveries per Supplier

-- (Unoptimized)

SELECT
    sup.supplier_id,
    sup.supplier_name,
    (
        SELECT COUNT(*)
        FROM deliveries d
        WHERE d.supplier_id = sup.supplier_id
          AND d.delivery_date > d.expected_delivery_date
    ) AS delayed_deliveries
FROM suppliers sup
ORDER BY delayed_deliveries DESC;

-- Optimization notes: The scalar subquery in the SELECT clause can become a performance bottleneck,
-- especially with a large suppliers table.

-- (Optimized)

SELECT
    sup.supplier_id,
    sup.supplier_name,
    COUNT(CASE WHEN d.delivery_date > d.expected_delivery_date THEN 1 END) AS delayed_deliveries
FROM suppliers sup
LEFT JOIN deliveries d ON sup.supplier_id = d.supplier_id
GROUP BY sup.supplier_id, sup.supplier_name
ORDER BY delayed_deliveries DESC;

-- Using aggregate functions to identify trends:

-- Query to find Top Performing Suppliers by Total Quantity Delivered
SELECT
    sup.supplier_id,
    sup.supplier_name,
    SUM(d.quantity_delivered) AS total_quantity_delivered
FROM deliveries d
JOIN suppliers sup ON d.supplier_id = sup.supplier_id
GROUP BY sup.supplier_id, sup.supplier_name
ORDER BY total_quantity_delivered DESC;

-- Query to find Average Sales per Store
SELECT
    st.store_id,
    st.store_name,
    AVG(s.quantity_sold) AS average_sales
FROM sales s
JOIN stores st ON s.store_id = st.store_id
GROUP BY st.store_id, st.store_name
ORDER BY average_sales DESC;

-- Query to find highest selling product in each category

-- (Unoptimized)

SELECT
    cs.category_id,
    cs.category_name,
    cs.product_id,
    cs.product_name,
    cs.total_units_sold
FROM (
    SELECT
        c.category_id,
        c.category_name,
        p.product_id,
        p.name AS product_name,
        SUM(s.quantity_sold) AS total_units_sold
    FROM products p
    JOIN categories c ON p.category_id = c.category_id
    JOIN sales s ON p.product_id = s.product_id
    GROUP BY c.category_id, c.category_name, p.product_id, p.name
) AS cs
WHERE cs.total_units_sold = (
    SELECT MAX(sub.total_units_sold)
    FROM (
        SELECT
            p2.product_id,
            SUM(s2.quantity_sold) AS total_units_sold
        FROM products p2
        JOIN sales s2 ON p2.product_id = s2.product_id
        WHERE p2.category_id = cs.category_id
        GROUP BY p2.product_id
    ) AS sub
);

-- Optimization notes: The nested subquery can be inefficient, especially with large datasets.
-- We can use window functions to optimize this.

-- (Optimized)

SELECT
    category_id,
    category_name,
    product_id,
    product_name,
    total_units_sold
FROM (
    SELECT
        c.category_id,
        c.category_name,
        p.product_id,
        p.name AS product_name,
        SUM(s.quantity_sold) AS total_units_sold,
        RANK() OVER (PARTITION BY c.category_id ORDER BY SUM(s.quantity_sold) DESC) AS rnk
    FROM products p
    JOIN categories c ON p.category_id = c.category_id
    JOIN sales s ON p.product_id = s.product_id
    GROUP BY c.category_id, c.category_name, p.product_id, p.name
) AS ranked
WHERE rnk = 1;