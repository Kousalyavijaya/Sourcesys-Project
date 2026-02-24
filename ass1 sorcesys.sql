CREATE DATABASE Order1DB;
GO

USE Order1DB;
GO

CREATE TABLE customers (
    customer_id INT IDENTITY(1,1) PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    email VARCHAR(100),
    phone VARCHAR(15)
);
CREATE TABLE orders (
    order_id INT IDENTITY(1,1) PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date DATE,
    total_amount DECIMAL(10,2),
    order_status VARCHAR(30),
    CONSTRAINT FK_Orders_Customers
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);
INSERT INTO customers (customer_name, email, phone)
VALUES
('Arun Kumar', 'arun@gmail.com', '9876543210'),
('Divya R', 'divya@gmail.com', '9123456780'),
('Karthik S', 'karthik@gmail.com', '9988776655');
INSERT INTO orders (customer_id, order_date, total_amount, order_status)
VALUES
(1, '2026-02-01', 2500.00, 'Placed'),
(2, '2026-02-02', 1800.00, 'Placed'),
(3, '2026-02-03', 3200.00, 'Placed');

SELECT * FROM customers;
SELECT * FROM orders;
