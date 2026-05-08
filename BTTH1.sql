CREATE DATABASE sales_managements;
USE sales_managements;

CREATE TABLE customers (
    cus_id VARCHAR(100) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    gender CHAR(1) NOT NULL CHECK (gender IN ('M','F')),
    birth_of_date DATE NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(20)
);

CREATE TABLE categories (
    cat_id VARCHAR(100) PRIMARY KEY,
    cat_name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE products (
    pro_id VARCHAR(100) PRIMARY KEY,
    pro_name VARCHAR(100) NOT NULL,
    pro_price DECIMAL(10,2) NOT NULL,
    cat_id VARCHAR(100),
    FOREIGN KEY (cat_id) REFERENCES categories(cat_id)
);

CREATE TABLE orders (
    or_id INT PRIMARY KEY AUTO_INCREMENT,
    cus_id VARCHAR(100),
    or_date DATE NOT NULL,
    status VARCHAR(20) DEFAULT 'Pending',
    FOREIGN KEY (cus_id) REFERENCES customers(cus_id)
);

CREATE TABLE order_details (
    ord_id INT PRIMARY KEY AUTO_INCREMENT,
    or_id INT,
    pro_id VARCHAR(100),
    quantity INT NOT NULL CHECK (quantity > 0),
    FOREIGN KEY (or_id) REFERENCES orders(or_id),
    FOREIGN KEY (pro_id) REFERENCES products(pro_id)
);

-- Insert dữ liệu
INSERT INTO customers (cus_id, full_name, gender, birth_of_date, email, phone)
VALUES 
('C001','Nguyen Van A','M','1995-05-20','a@gmail.com','0759234567'),
('C002','Tran Thi B','F','2002-05-26','b@gmail.com','0904515678'),
('C003','Le Van C','M','2002-02-18','c@gmail.com','0903478389'),
('C004','Pham Thi D','F','1992-12-01','d@gmail.com','0908137890'),
('C005','Hoang Van E','M','1999-07-07','e@gmail.com','0945678901');

INSERT INTO categories (cat_id, cat_name)
VALUES
('CA001','Điện tử'),
('CA002','Thời trang'),
('CA003','Gia dụng'),
('CA004','Sách'),
('CA005','Thực phẩm');

INSERT INTO products (pro_id, pro_name, pro_price, cat_id)
VALUES
('P001','Laptop Dell',1500,'CA001'),
('P002','Áo sơ mi',25,'CA002'),
('P003','Nồi cơm điện',50,'CA003'),
('P004','Tiểu thuyết',10,'CA004'),
('P005','Bánh quy',5,'CA005');

INSERT INTO orders (cus_id, or_date, status)
VALUES
('C001','2024-01-10','Completed'),
('C002','2024-02-15','Pending'),
('C003','2024-03-20','Completed'),
('C004','2024-04-05','Cancelled'),
('C005','2024-05-01','Completed');

INSERT INTO order_details (or_id, pro_id, quantity)
VALUES
(1,'P001',1),
(1,'P002',2),
(2,'P003',1),
(3,'P004',3),
(5,'P005',5);

UPDATE products
SET pro_price = 1600
WHERE pro_id = 'P001';

UPDATE customers 
SET email = 'new_a@gmail.com' 
WHERE cus_id = 'C001';

DELETE FROM order_details 
WHERE ord_id = 4;

DELETE FROM orders
WHERE status = 'Cancelled';

SELECT full_name AS HoTen, email AS Email,
       CASE gender 
       WHEN 'M' THEN 'Nam' 
       ELSE 'Nữ' 
       END AS GioiTinh
FROM customers;