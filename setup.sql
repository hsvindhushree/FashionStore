-- Create Database
CREATE DATABASE IF NOT EXISTS fashion_store;
USE fashion_store;

-- DROP TABLES in reverse order of dependencies
SET FOREIGN_KEY_CHECKS = 0;
DROP TABLE IF EXISTS reward_history;
DROP TABLE IF EXISTS rewards;
DROP TABLE IF EXISTS refunds;
DROP TABLE IF EXISTS reviews;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS cart_items;
DROP TABLE IF EXISTS cart;
DROP TABLE IF EXISTS product_variants;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS admins;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS coupons;
SET FOREIGN_KEY_CHECKS = 1;

-- 1. Users Table
CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone VARCHAR(20) NOT NULL,
    password VARCHAR(255) NOT NULL,
    address_line1 TEXT NOT NULL,
    address_line2 TEXT,
    city VARCHAR(100) NOT NULL,
    state VARCHAR(100) NOT NULL,
    pincode VARCHAR(20) NOT NULL,
    country VARCHAR(100) NOT NULL,
    role VARCHAR(20) DEFAULT 'CUSTOMER',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 2. Admins Table
CREATE TABLE admins (
    admin_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    phone VARCHAR(20) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 3. Categories Table
CREATE TABLE categories (
    category_id INT AUTO_INCREMENT PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL,
    description TEXT
);

-- 4. Products Table
CREATE TABLE products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    category_id INT,
    product_name VARCHAR(255) NOT NULL,
    brand VARCHAR(100),
    description TEXT,
    price DECIMAL(10, 2) NOT NULL,
    image_url TEXT,
    is_active TINYINT(1) DEFAULT 1,
    average_rating DOUBLE DEFAULT 0.0,
    FOREIGN KEY (category_id) REFERENCES categories(category_id) ON DELETE SET NULL
);

-- 5. Product Variants Table
CREATE TABLE product_variants (
    variant_id INT AUTO_INCREMENT PRIMARY KEY,
    product_id INT,
    size VARCHAR(20),
    color VARCHAR(50),
    stock_quantity INT DEFAULT 0,
    image_url TEXT,
    FOREIGN KEY (product_id) REFERENCES products(product_id) ON DELETE CASCADE
);

-- 6. Cart Table
CREATE TABLE cart (
    cart_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT UNIQUE,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE
);

-- 7. Cart Items Table
CREATE TABLE cart_items (
    cart_id INT,
    variant_id INT,
    quantity INT DEFAULT 1,
    PRIMARY KEY (cart_id, variant_id),
    FOREIGN KEY (cart_id) REFERENCES cart(cart_id) ON DELETE CASCADE,
    FOREIGN KEY (variant_id) REFERENCES product_variants(variant_id) ON DELETE CASCADE
);

-- 8. Orders Table
CREATE TABLE orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    total_amount DECIMAL(10, 2) NOT NULL,
    payment_method VARCHAR(50),
    order_status VARCHAR(50),
    delivery_name VARCHAR(255),
    delivery_phone VARCHAR(20),
    delivery_address_line1 TEXT,
    delivery_address_line2 TEXT,
    delivery_city VARCHAR(100),
    delivery_state VARCHAR(100),
    delivery_pincode VARCHAR(20),
    delivery_country VARCHAR(100),
    tracking_status VARCHAR(100),
    estimated_delivery_date VARCHAR(50),
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE SET NULL
);

-- 9. Order Items Table
CREATE TABLE order_items (
    order_item_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT,
    variant_id INT,
    quantity INT NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(order_id) ON DELETE CASCADE,
    FOREIGN KEY (variant_id) REFERENCES product_variants(variant_id) ON DELETE SET NULL
);

-- 10. Reviews Table
CREATE TABLE reviews (
    review_id INT AUTO_INCREMENT PRIMARY KEY,
    product_id INT,
    user_id INT,
    rating INT CHECK (rating BETWEEN 1 AND 5),
    comment TEXT,
    review_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (product_id) REFERENCES products(product_id) ON DELETE CASCADE,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE
);

-- 11. Coupons Table
CREATE TABLE coupons (
    coupon_id INT AUTO_INCREMENT PRIMARY KEY,
    code VARCHAR(50) NOT NULL UNIQUE,
    discount_type VARCHAR(20) NOT NULL, -- 'PERCENT' or 'FLAT'
    discount_value DECIMAL(10, 2) NOT NULL,
    expiry_date DATE,
    usage_limit INT,
    used_count INT DEFAULT 0
);

-- 12. Rewards Table
CREATE TABLE rewards (
    reward_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    points INT DEFAULT 0,
    claim_date DATE,
    streak_count INT DEFAULT 0,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE
);

-- 13. Reward History Table
CREATE TABLE reward_history (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    order_id INT DEFAULT 0,
    points INT,
    reward_type VARCHAR(50), -- 'DAILY', 'ORDER', etc.
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE
);

-- 14. Refunds Table
CREATE TABLE refunds (
    refund_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT,
    reason TEXT,
    status VARCHAR(50) DEFAULT 'Requested',
    request_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    processed_date TIMESTAMP,
    FOREIGN KEY (order_id) REFERENCES orders(order_id) ON DELETE CASCADE
);

-- Insert Sample Data
INSERT INTO categories (category_name, description) VALUES 
('Men', 'Men Fashion Collection'),
('Women', 'Women Fashion Collection'),
('Kids', 'Kids Fashion Collection'),
('Accessories', 'Bags, Belts, and more');

INSERT INTO products (category_id, product_name, brand, description, price, image_url, is_active) VALUES
(1, 'Men T-Shirt', 'FashionX', 'Premium cotton t-shirt', 499.00, 'assets/images/men_tshirt.png', 1),
(1, 'Men Jeans', 'DenimPro', 'Classic blue jeans', 1299.00, 'assets/images/men_jeans.png', 1),
(2, 'Women Dress', 'Elegance', 'Summer floral dress', 1599.00, 'assets/images/women_dress.png', 1),
(2, 'Women Kurti', 'EthnicWear', 'Designer kurti', 899.00, 'assets/images/women_kurti.png', 1),
(3, 'Kids Shirt', 'TinyTots', 'Cute cotton shirt', 399.00, 'assets/images/kids_shirt.png', 1),
(4, 'Leather Belt', 'PureLeather', 'Genuine leather belt', 299.00, 'assets/images/leather_belt.png', 1);

INSERT INTO product_variants (product_id, size, color, stock_quantity) VALUES
(1, 'S', 'White', 50), (1, 'M', 'White', 50), (1, 'L', 'White', 50), (1, 'XL', 'White', 50),
(2, '30', 'Blue', 30), (2, '32', 'Blue', 30), (2, '34', 'Blue', 30), (2, '36', 'Blue', 30),
(3, 'S', 'Floral', 20), (3, 'M', 'Floral', 20), (3, 'L', 'Floral', 20),
(4, 'S', 'Pink', 25), (4, 'M', 'Pink', 25), (4, 'L', 'Pink', 25), (4, 'XL', 'Pink', 25),
(5, 'XS', 'Blue', 15), (5, 'S', 'Blue', 15), (5, 'M', 'Blue', 15),
(6, 'S', 'Black', 40), (6, 'M', 'Black', 40), (6, 'L', 'Black', 40), (6, 'XL', 'Black', 40);

INSERT INTO admins (full_name, email, password, phone) VALUES 
('Admin', 'admin@fashionstore.com', 'admin123', '9999999999');
