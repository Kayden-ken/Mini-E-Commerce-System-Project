-- Mini E-Commerce System Database
-- ERD Description:
-- Entities:
-- - users: Stores user information including authentication details and roles.
-- - categories: Product categories managed by admin.
-- - products: Product details linked to categories.
-- - cart: Temporary storage for user's selected products.
-- - orders: Records of completed purchases.
-- - order_items: Details of products in each order.
--
-- Relationships:
-- - users (1) -- (many) cart: One user can have many cart items.
-- - users (1) -- (many) orders: One user can have many orders.
-- - categories (1) -- (many) products: One category can have many products.
-- - products (1) -- (many) cart: One product can be in many carts.
-- - products (1) -- (many) order_items: One product can be in many order items.
-- - orders (1) -- (many) order_items: One order can have many items.

CREATE DATABASE IF NOT EXISTS mini_ecommerce;
USE mini_ecommerce;

-- Users table
CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    role ENUM('user', 'admin') DEFAULT 'user',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Categories table
CREATE TABLE categories (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Products table
CREATE TABLE products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    price DECIMAL(10,2) NOT NULL,
    stock INT NOT NULL DEFAULT 0,
    category_id INT,
    image VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (category_id) REFERENCES categories(id) ON DELETE SET NULL
);

-- Cart table
CREATE TABLE cart (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL DEFAULT 1,
    added_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE CASCADE,
    UNIQUE KEY unique_cart (user_id, product_id)
);

-- Orders table
CREATE TABLE orders (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    total DECIMAL(10,2) NOT NULL,
    status ENUM('pending', 'completed', 'cancelled') DEFAULT 'pending',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

-- Order Items table
CREATE TABLE order_items (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(id) ON DELETE CASCADE,
    FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE CASCADE
);

-- Insert sample data
INSERT INTO users (username, email, password, role) VALUES
('admin', 'admin@example.com', '$2y$10$examplehashedpassword', 'admin'),
('user1', 'user1@example.com', '$2y$10$examplehashedpassword', 'user');

INSERT INTO categories (name, description) VALUES
('Electronics', 'Electronic gadgets and devices'),
('Clothing', 'Apparel and fashion items');

INSERT INTO products (name, description, price, stock, category_id, image) VALUES
('Laptop', 'High-performance laptop', 999.99, 10, 1, 'laptop.jpeg'),
('Two Piece Set', 'Elegant two-piece outfit', 149.99, 20, 2, 'two piece.jpg');
