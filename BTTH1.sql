CREATE DATABASE  BTTH;
USE  Business BTTH;

CREATE TABLE customers(
	id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(80) NOT NULL,
    phone VARCHAR(15) NOT NULL,
    address VARCHAR(255) NOT NULL,
	customer_type ENUM  ('Normal', 'VIP') DEFAULT 'normal'
);

CREATE TABLE products(
	id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(110) NOT NULL,
    category VARCHAR(100) NOT NULL,
    price DECIMAL (10,2) NOT NULL CHECK (price>=0),
    stock IS NULL CHECK (price>=0)
);

CREATE TABLE orders(
	id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id VARCHAR(200) NOT NULL,
    order_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    status ENUM ('completed', 'cancelled') DEFAULT 'completed'
);

CREATE TABLE order_details (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL CHECK (quantity > 0),
    total_price DECIMAL(12,2) NOT NULL CHECK (total_price >= 0)
);

INSERT INTO customers (full_name, phone, address, customer_type) VALUES
('Nguyen Van A', '0900000001', 'HCM', 'Normal'),
('Tran Thi B', '0900000002', 'HCM', 'VIP'),
('Le Van C', '0900000003', 'HN', 'Normal'),
('Pham Thi D', '0900000004', 'DN', 'VIP'),
('Hoang Van E', '0900000005', 'HCM', 'Normal'),
('Vo Thi F', '0900000006', 'HN', 'Normal'),
('Do Van G', '0900000007', 'DN', 'Normal'); 

INSERT INTO products (product_name, category, price, stock) VALUES
('Laptop', 'Điện tử', 1500, 10),
('Chuột', 'Điện tử', 20, 50),
('Bàn phím', 'Điện tử', 30, 40),
('Áo thun', 'Thời trang', 15, 100),
('Quần jean', 'Thời trang', 40, 60),
('Giày sneaker', 'Thời trang', 80, 30),
('Nồi cơm', 'Gia dụng', 50, 20),
('Máy xay', 'Gia dụng', 70, 15),
('Quạt', 'Gia dụng', 25, 0), 
('Tivi', 'Điện tử', 500, 5);

INSERT INTO orders (customer_id, status) VALUES
(1, 'completed'),
(2, 'completed'),
(3, 'cancelled'),
(4, 'completed'),
(5, 'completed');

INSERT INTO order_details (order_id, product_id, quantity, total_price) VALUES
(1, 1, 1, 1500),
(1, 2, 2, 40),
(1, 4, 3, 45),
(2, 3, 1, 30),
(2, 5, 2, 80),
(3, 6, 1, 80),
(3, 7, 1, 50),
(4, 8, 1, 70),
(4, 2, 3, 60),
(4, 4, 2, 30),
(5, 10, 1, 500),
(5, 1, 1, 1500);


UPDATE products
SET stock = stock - 5
WHERE id = 1;


