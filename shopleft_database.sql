CREATE DATABASE shopleft_database;

USE shopleft_database;

CREATE TABLE users (user_id INT auto_increment PRIMARY KEY,
first_name VARCHAR(50),
last_name VARCHAR(50),
email VARCHAR(100),
password VARCHAR(100)
);

CREATE TABLE products (
product_id INT auto_increment PRIMARY KEY,
product_name VARCHAR(100),
category VARCHAR(100),
price DECIMAL(10,2),
stock INT
);

INSERT INTO users (first_name, last_name, email, password)
VALUES
('John', 'Doe', 'john@gmail.com', '12345'),
('Jane', 'Smith', 'jane@gmail.com', '12345'),
('Mike', 'Brown', 'mike@gmail.com', '12345');

INSERT INTO users (first_name, last_name, email, password)
VALUES
('Imaan','Abrahams','imaan@gmail.com','12345');

INSERT INTO products(product_name,category,price,stock)
VALUES
('Bread','Food',18.99,20),
('Milk','Dairy',22.50,15),
('Baro','Snacks',14.99,25),
('Eggs','Dairy',49.99,30);

INSERT INTO products(product_name,category,price,stock)
VALUES
('Pizza','Food',95.00,10),
('Burger','Food',70.00,8),
('Chocolate','Snacks',30.00,50);



