
USE RetailInventory3NFDB;

INSERT INTO suppliers VALUES
(1, 'ABC Traders', '9876500001'),
(2, 'Global Supplies', '9876500002'),
(3, 'Tech World', '9876500003'),
(4, 'Smart Distributors', '9876500004'),
(5, 'Prime Suppliers', '9876500005'),
(6, 'Digital Hub', '9876500006'),
(7, 'Metro Wholesale', '9876500007'),
(8, 'NextGen Traders', '9876500008'),
(9, 'Reliable Stores', '9876500009'),
(10, 'Universal Supply', '9876500010');

INSERT INTO categories VALUES
(1, 'Electronics'),
(2, 'Furniture'),
(3, 'Clothing'),
(4, 'Groceries'),
(5, 'Stationery'),
(6, 'Appliances'),
(7, 'Sports'),
(8, 'Books'),
(9, 'Accessories'),
(10, 'Toys');

INSERT INTO warehouses VALUES
(1, 'Chennai Warehouse'),
(2, 'Coimbatore Warehouse'),
(3, 'Pollachi Warehouse'),
(4, 'Madurai Warehouse'),
(5, 'Salem Warehouse'),
(6, 'Trichy Warehouse'),
(7, 'Erode Warehouse'),
(8, 'Hosur Warehouse'),
(9, 'Tiruppur Warehouse'),
(10, 'Vellore Warehouse');

INSERT INTO products
(sku, product_name, category_id, supplier_id, reorder_level)
VALUES
('SKU001', 'Laptop', 1, 1, 5),
('SKU002', 'Office Chair', 2, 2, 10),
('SKU003', 'T-Shirt', 3, 3, 15),
('SKU004', 'Rice Bag', 4, 4, 20),
('SKU005', 'Notebook', 5, 5, 10),
('SKU006', 'Mixer Grinder', 6, 6, 5),
('SKU007', 'Football', 7, 7, 8),
('SKU008', 'Novel', 8, 8, 12),
('SKU009', 'Headphones', 9, 9, 10),
('SKU010', 'Toy Car', 10, 10, 6);

INSERT INTO inventory VALUES
(1, 'SKU001', 1, 25),
(2, 'SKU002', 2, 40),
(3, 'SKU003', 3, 50),
(4, 'SKU004', 4, 100),
(5, 'SKU005', 5, 75),
(6, 'SKU006', 6, 15),
(7, 'SKU007', 7, 30),
(8, 'SKU008', 8, 60),
(9, 'SKU009', 9, 20),
(10, 'SKU010', 10, 35);

SELECT * FROM suppliers;
SELECT * FROM categories;
SELECT * FROM warehouses;
SELECT * FROM products;
SELECT * FROM inventory;

-- INTENTIONAL ERROR 1: Duplicate primary key
INSERT INTO suppliers
VALUES (1, 'Duplicate Supplier', '9876511111');

-- INTENTIONAL ERROR 2: Missing parent supplier
INSERT INTO products
VALUES ('SKU011', 'Keyboard', 1, 999, 10);

-- INTENTIONAL ERROR 3: Negative quantity
INSERT INTO inventory
VALUES (11, 'SKU001', 1, -5);

-- INTENTIONAL ERROR 4: NULL mandatory value
INSERT INTO suppliers
VALUES (11, NULL, '9876511111');
