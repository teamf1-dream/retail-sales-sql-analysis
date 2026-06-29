-- ============================================================
-- Retail Sales Database - Schema and Seed Data
-- Compatible with SQLite, PostgreSQL, MySQL
-- ============================================================

-- Drop tables if they exist (for clean re-runs)
DROP TABLE IF EXISTS sales;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS products;

-- ------------------------------------------------------------
-- CUSTOMERS
-- ------------------------------------------------------------
CREATE TABLE customers (
    customer_id   INTEGER PRIMARY KEY,
    customer_name TEXT    NOT NULL,
    city          TEXT    NOT NULL,
    segment       TEXT    NOT NULL  -- 'Consumer', 'Corporate', 'Home Office'
);

INSERT INTO customers VALUES
(1,  'Alice Monroe',    'New York',    'Consumer'),
(2,  'Bob Chen',        'Chicago',     'Corporate'),
(3,  'Carol Davis',     'New York',    'Consumer'),
(4,  'David Kim',       'Houston',     'Home Office'),
(5,  'Eva Patel',       'Chicago',     'Corporate'),
(6,  'Frank Torres',    'Phoenix',     'Consumer'),
(7,  'Grace Lee',       'New York',    'Corporate'),
(8,  'Henry Scott',     'Houston',     'Consumer'),
(9,  'Irene Murphy',    'Phoenix',     'Home Office'),
(10, 'James Walker',    'Chicago',     'Corporate'),
(11, 'Karen Hall',      'New York',    'Consumer'),
(12, 'Leo Adams',       'Seattle',     'Home Office');

-- ------------------------------------------------------------
-- PRODUCTS
-- ------------------------------------------------------------
CREATE TABLE products (
    product_id    INTEGER PRIMARY KEY,
    product_name  TEXT    NOT NULL,
    category      TEXT    NOT NULL,
    cost          REAL    NOT NULL,
    price         REAL    NOT NULL
);

INSERT INTO products VALUES
(1,  'Wireless Mouse',        'Electronics',   12.00,  29.99),
(2,  'USB-C Hub',             'Electronics',   18.00,  49.99),
(3,  'Laptop Stand',          'Electronics',   22.00,  59.99),
(4,  'Ballpoint Pens (12pk)', 'Stationery',     2.50,   7.99),
(5,  'Spiral Notebook',       'Stationery',     1.80,   5.49),
(6,  'Desk Organizer',        'Stationery',     8.00,  19.99),
(7,  'Office Chair',          'Furniture',    110.00, 249.99),
(8,  'Standing Desk',         'Furniture',    220.00, 499.99),
(9,  'Monitor Arm',           'Furniture',     45.00,  99.99),
(10, 'Whiteboard',            'Stationery',    25.00,  54.99),
(11, 'Webcam HD',             'Electronics',   30.00,  79.99),
(12, 'Mechanical Keyboard',   'Electronics',   55.00, 129.99);

-- ------------------------------------------------------------
-- SALES
-- ------------------------------------------------------------
CREATE TABLE sales (
    sale_id     INTEGER PRIMARY KEY,
    sale_date   TEXT    NOT NULL,  -- stored as YYYY-MM-DD
    customer_id INTEGER NOT NULL REFERENCES customers(customer_id),
    product_id  INTEGER NOT NULL REFERENCES products(product_id),
    quantity    INTEGER NOT NULL
);

INSERT INTO sales VALUES
(1,  '2024-01-05',  1,  1,  2),
(2,  '2024-01-12',  2,  7,  1),
(3,  '2024-01-18',  3,  4,  5),
(4,  '2024-01-22',  4,  8,  1),
(5,  '2024-01-30',  5,  2,  3),
(6,  '2024-02-03',  6,  5, 10),
(7,  '2024-02-07',  7,  3,  2),
(8,  '2024-02-14',  1,  11, 1),
(9,  '2024-02-19',  8,  6,  2),
(10, '2024-02-25',  9,  9,  1),
(11, '2024-03-01',  10, 12, 2),
(12, '2024-03-08',  2,  8,  1),
(13, '2024-03-15',  3,  1,  3),
(14, '2024-03-20',  11, 7,  1),
(15, '2024-03-28',  4,  10, 2),
(16, '2024-04-02',  5,  2,  2),
(17, '2024-04-10',  6,  12, 1),
(18, '2024-04-17',  7,  4, 20),
(19, '2024-04-23',  12, 9,  2),
(20, '2024-04-29',  1,  3,  1),
(21, '2024-05-04',  8,  11, 3),
(22, '2024-05-11',  9,  5, 15),
(23, '2024-05-18',  10, 6,  3),
(24, '2024-05-25',  2,  1,  4),
(25, '2024-06-02',  3,  8,  1),
(26, '2024-06-09',  11, 2,  2),
(27, '2024-06-14',  4,  7,  2),
(28, '2024-06-21',  5,  12, 3),
(29, '2024-06-28',  6,  9,  1),
(30, '2024-07-05',  7,  10, 1),
(31, '2024-07-12',  12, 11, 2),
(32, '2024-07-19',  1,  4,  8),
(33, '2024-07-26',  8,  3,  1),
(34, '2024-08-02',  9,  8,  1),
(35, '2024-08-09',  10, 1,  5),
(36, '2024-08-16',  2,  6,  4),
(37, '2024-08-23',  3,  12, 2),
(38, '2024-09-01',  11, 9,  3),
(39, '2024-09-08',  4,  2,  1),
(40, '2024-09-15',  5,  7,  1);