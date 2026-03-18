-- Legacy Source Schema and Data

CREATE TABLE users (
    id INT PRIMARY KEY,
    username VARCHAR(50),
    email VARCHAR(100),
    created_at TIMESTAMP
);

INSERT INTO users (id, username, email, created_at) VALUES
(1, 'alice_wonder', 'alice@example.com', '2023-01-01 10:00:00'),
(2, 'bob_builder', 'bob@example.com', '2023-01-02 11:00:00'),
(3, 'charlie_chef', 'charlie@example.com', '2023-01-03 12:00:00');

CREATE TABLE categories (
    id INT PRIMARY KEY,
    name VARCHAR(50)
);

INSERT INTO categories (id, name) VALUES
(10, 'Electronics'),
(20, 'Books'),
(30, 'Clothing');

CREATE TABLE products (
    id INT PRIMARY KEY,
    category_id INT,
    name VARCHAR(100),
    price DECIMAL(10, 2),
    FOREIGN KEY (category_id) REFERENCES categories(id)
);

INSERT INTO products (id, category_id, name, price) VALUES
(101, 10, 'Smartphone', 699.99),
(102, 10, 'Laptop', 1299.99),
(103, 20, 'Science Fiction Novel', 19.99),
(104, 30, 'T-Shirt', 25.00);

CREATE TABLE orders (
    id INT PRIMARY KEY,
    user_id INT,
    order_date TIMESTAMP,
    total_amount DECIMAL(10, 2),
    FOREIGN KEY (user_id) REFERENCES users(id)
);

INSERT INTO orders (id, user_id, order_date, total_amount) VALUES
(1001, 1, '2023-02-01 14:30:00', 719.98),
(1002, 2, '2023-02-02 09:15:00', 1299.99),
(1003, 1, '2023-02-03 16:45:00', 25.00);

CREATE TABLE order_items (
    id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    unit_price DECIMAL(10, 2),
    FOREIGN KEY (order_id) REFERENCES orders(id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);

INSERT INTO order_items (id, order_id, product_id, quantity, unit_price) VALUES
(5001, 1001, 101, 1, 699.99),
(5002, 1001, 103, 1, 19.99),
(5003, 1002, 102, 1, 1299.99),
(5004, 1003, 104, 1, 25.00);
