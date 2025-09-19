CREATE DATABASE bakery_db;
USE bakery_db;

CREATE TABLE categories (
    category_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description VARCHAR(255),
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    category_id INT NOT NULL,
    name VARCHAR(100) NOT NULL,
    price DECIMAL(8,2) NOT NULL,
    description VARCHAR(255),
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (category_id) REFERENCES categories(category_id)
);
SELECT * FROM products ;

CREATE TABLE customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL, 
    last_name VARCHAR(100) NOT NULL,
    phone VARCHAR(20) NOT NULL,
    email VARCHAR(255),
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    status ENUM('PENDING','COMPLETED','CANCELLED') DEFAULT 'PENDING',
    total_amount DECIMAL(8,2) NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);
CREATE TABLE order_items (
    order_item_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    price DECIMAL(8,2) NOT NULL, 
    line_total DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
     FOREIGN KEY (product_id) REFERENCES products(product_id)
);
    
INSERT INTO categories (name, description)
VALUES
  ('Cakes', 'Whole and sliced cakes'),
  ('Pastries', 'Croissants, danishes, puffs'),
  ('Bread', 'Freshly baked loaves'),
  ('Cookies', 'Soft and crunchy cookies');

INSERT INTO products (category_id, name, price, description)
VALUES
  (1, 'Chocolate Fudge Cake', 1500.00, 'Rich chocolate cake with fudge icing'),
  (1, 'Red Velvet Cake', 1800.00, 'Moist red velvet with cream cheese frosting'),
  (2, 'Butter Croissant', 120.00, 'Flaky French butter croissant'),
  (3, 'Whole Wheat Bread', 220.00, 'Healthy whole-wheat loaf'),
  (4, 'Chocolate Chip Cookie', 80.00, 'Classic cookie with dark chocolate chips');

INSERT INTO customers (first_name, last_name, phone, email)
VALUES
  ('Alice', 'Kamau', '+254712345678', 'alice@example.com'),
  ('Brian', 'Otieno', '+254700112233', 'brian@example.com');
  
INSERT INTO orders (customer_id, status, total_amount)
VALUES
  (1, 'PENDING', 1700.00),
  (2, 'COMPLETED', 2400.00);
INSERT INTO order_items (order_id, product_id, quantity, price, line_total)
VALUES
  (1, 5, 4, 80.00, 320.00),          -- 4 cookies in order 1
  (1, 3, 2, 120.00, 240.00),         -- 2 croissants in order 1
  (2, 1, 1, 1500.00, 1500.00),       -- 1 chocolate fudge cake in order 2
  (2, 4, 2, 220.00, 440.00),         -- 2 whole wheat breads in order 2
  (2, 5, 5, 80.00, 400.00);          -- 5 cookies in order 2