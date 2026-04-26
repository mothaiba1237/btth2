CREATE DATABASE book_worm;
USE book_worm;

CREATE TABLE authors (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(150) NOT NULL,
    birth_year INT,
    nationality VARCHAR(100)
);

CREATE TABLE books (
    id INT AUTO_INCREMENT PRIMARY KEY,
    book_name VARCHAR(200) NOT NULL,
    category VARCHAR(100),
    author_id INT,
    price DECIMAL(10,2) NOT NULL DEFAULT 0 CHECK (price >= 0),
    publish_year INT,
    FOREIGN KEY (author_id) REFERENCES authors(id)
);

CREATE TABLE customers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(150) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    phone VARCHAR(20) NOT NULL UNIQUE,
    registration_date DATE DEFAULT (CURRENT_DATE)
);

INSERT INTO authors (full_name, birth_year, nationality) VALUES
('Nguyen Nhat Anh', 1955, 'Vietnam'),
('Agatha Christie', 1890, 'UK'),
('Dale Carnegie', 1888, 'USA');

INSERT INTO books (book_name, category, author_id, price, publish_year) VALUES
('Cho toi xin mot ve di tuoi tho', 'Van hoc', 1, 50000, 2008),
('Mat biec', 'Van hoc', 1, 60000, 1990),
('Toi thay hoa vang tren co xanh', 'Van hoc', 1, 55000, 2010),
('Murder on the Orient Express', 'Trinh tham', 2, 80000, 1934),
('And Then There Were None', 'Trinh tham', 2, 85000, 1939),
('The ABC Murders', 'Trinh tham', 2, 75000, 1936),
('How to Win Friends and Influence People', 'Ky nang', 3, 90000, 1936),
('How to Stop Worrying and Start Living', 'Ky nang', 3, 88000, 1948);

INSERT INTO customers (full_name, email, phone) VALUES
('Tran Van A', 'a@gmail.com', '0900000001'),
('Le Thi B', 'b@gmail.com', '0900000002'),
('Pham Van C', 'c@gmail.com', '0900000003'),
('Hoang Thi D', 'd@gmail.com', '0900000004'),
('Nguyen Van E', 'e@gmail.com', '0900000005');


-- Trung email
INSERT INTO customers (full_name, email, phone) VALUES
('Test Trung Email', 'a@gmail.com', '0999999999');

-- Ket qua: LOI
-- Duplicate entry 'a@gmail.com' for key 'customers.email'
-- Giai thich: email co UNIQUE nen khong duoc trung
