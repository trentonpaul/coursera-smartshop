-- Insert categories
INSERT INTO categories (category_name) VALUES
('Electronics'),
('Home & Kitchen'),
('Books'),
('Clothing');

-- Insert suppliers
INSERT INTO suppliers (supplier_name, contact_email, phone_number) VALUES
('TechSource Inc.', 'sales@techsource.com', '555-1234'),
('KitchenPro Ltd.', 'contact@kitchenpro.com', '555-5678'),
('BookBarn', 'info@bookbarn.com', '555-8765'),
('StyleHub', 'support@stylehub.com', '555-4321');

-- Insert products
INSERT INTO products (name, price, category_id, supplier_id) VALUES
('Wireless Mouse', 25.99, 1, 1),
('Blender', 49.50, 2, 2),
('Mystery Novel', 12.99, 3, 3),
('T-Shirt', 15.00, 4, 4),
('Laptop', 899.99, 1, 1),
('Cookware Set', 79.99, 2, 2);

-- Insert stores
INSERT INTO stores (store_name, location) VALUES
('SmartShop Downtown', '123 Main St'),
('SmartShop Uptown', '456 Elm St'),
('SmartShop Midtown', '789 Oak St');

-- Insert inventory per store
INSERT INTO inventory (product_id, store_id, quantity) VALUES
(1, 1, 60),   -- Wireless Mouse at Downtown
(1, 2, 60),   -- Wireless Mouse at Uptown
(2, 1, 20),   -- Blender at Downtown
(2, 2, 15),   -- Blender at Uptown
(5, 1, 5),    -- Laptop at Downtown
(5, 2, 5);    -- Laptop at Uptown

-- Insert sales records
INSERT INTO sales (product_id, store_id, quantity_sold, sale_date) VALUES
(1, 1, 5, '2025-08-01'),
(2, 1, 3, '2025-08-01'),
(1, 2, 2, '2025-08-02'),
(3, 1, 7, '2025-08-03'),
(2, 2, 4, '2025-08-03'),
(1, 3, 6, '2025-08-04'),
(3, 2, 1, '2025-08-04'),
(2, 3, 8, '2025-08-05'),
(3, 3, 5, '2025-08-05');

INSERT INTO deliveries (product_id, supplier_id, store_id, quantity_delivered, delivery_date, expected_delivery_date) VALUES
(1, 1, 1, 10, '2025-07-30', '2025-07-30'),
(2, 2, 1, 15, '2025-07-30', '2025-07-30'),
(3, 3, 1, 20, '2025-07-30', '2025-07-30'),
(1, 1, 2, 8, '2025-07-31', '2025-07-30'),
(2, 2, 2, 12, '2025-07-31', '2025-07-31'),
(3, 3, 2, 18, '2025-07-31', '2025-07-31'),
(1, 1, 3, 5, '2025-08-01', '2025-07-31'),
(2, 2, 3, 10, '2025-08-01', '2025-08-01'),
(3, 3, 3, 25, '2025-08-01', '2025-08-02');