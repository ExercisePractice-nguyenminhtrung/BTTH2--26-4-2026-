-- Tao CSDL
CREATE DATABASE bookworm_db;
USE bookworm_db;

CREATE TABLE authors (
	id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    birth_year DATETIME NOT NULL,
    nationality VARCHAR(100) NOT NULL
);

CREATE TABLE books (
	id INT AUTO_INCREMENT PRIMARY KEY,
    book_name VARCHAR(255) NOT NULL,
    category VARCHAR(100) NOT NULL,
    price DECIMAL(10,2) NOT NULL DEFAULT 0,
    publish_year TIMESTAMP NOT NULL,
    author_id INT,
    FOREIGN KEY (author_id) REFERENCES authors (id)
);

CREATE TABLE customers (
	id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(255),
    email VARCHAR(255) NOT NULL UNIQUE,
    phone VARCHAR(15) NOT NULL UNIQUE,
    registration_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO authors (full_name, birth_year, nationality) VALUES
('Nguyễn Nhật Ánh', '1955-05-07', 'Việt Nam'), ('Agatha Christie', '1890-09-15', 'Anh'), ('Dale Carnegie', '1888-11-24', 'Mỹ');

INSERT INTO books (book_name, category, price, publish_year, author_id) VALUES
('Cho tôi xin một vé đi tuổi thơ', 'Văn học', 85000, '2008-01-01', 1), ('Mắt biếc', 'Văn học', 90000, '1990-01-01', 1),
('Án mạng trên chuyến tàu tốc hành Phương Đông', 'Trinh thám', 120000, '1982-01-01', 2),
('Vụ án bí ẩn ở Styles', 'Trinh thám', 110000, '2022-01-01', 2), ('Cái chết trên sông Nile', 'Trinh thám', 130000, '1975-01-01', 2),
('Đắc nhân tâm', 'Kỹ năng', 100000, '2002-01-01', 3), ('Quẳng gánh lo đi và vui sống', 'Kỹ năng', 95000, '1999-01-01', 3),
('Nghệ thuật nói trước công chúng', 'Kỹ năng', 105000, '2009-01-01', 3);

INSERT INTO customers (full_name, email, phone, registration_date) VALUES
('Trần Minh Trung', 'trung01@gmail.com', '0901234567', CURRENT_TIMESTAMP),
('Nguyễn Văn A', 'vana@gmail.com', '0902345678', CURRENT_TIMESTAMP),
('Lê Thị B', 'thib@gmail.com', '0903456789', CURRENT_TIMESTAMP),
('Phạm Văn C', 'vanc@gmail.com', '0904567890', CURRENT_TIMESTAMP),
('Hoàng Thị D', 'thid@gmail.com', '0905678901', CURRENT_TIMESTAMP);
-- Nếu em dùng email trùng cho dữ liệu ('Nguyễn Phan Trung Hiếu', 'trung01@gmail.com', '06594868156', CURRENT_TIMESTAMP) để nhập vào 
-- thì mySQL sẽ báo lỗi và không cho thực thi đó là lỗi trùng customers.email bởi mySQL check 
-- từng ký tự trong email để cho ra kết quả có trùng hay không