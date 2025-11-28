-- Phần I : THIẾT KẾ VÀ KHỞI TẠO CSDL
---- Câu 1 ----
DROP DATABASE LibraryDB;
CREATE DATABASE LibraryDB;
USE LibraryDB;

-- Tạo bảng Readers
CREATE TABLE Readers (
    reader_id INT AUTO_INCREMENT PRIMARY KEY,
    reader_name VARCHAR(100) NOT NULL,
    phone_number VARCHAR(15),
    email VARCHAR(100) UNIQUE,
    address VARCHAR(255)
);

-- Tạo bảng Books
CREATE TABLE Books (
    book_id INT AUTO_INCREMENT PRIMARY KEY,
    book_title VARCHAR(100) NOT NULL,
    author VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2)
);

-- Tạo bảng BorrowRecords
CREATE TABLE BorrowRecords (
    borrow_id INT AUTO_INCREMENT PRIMARY KEY,
    reader_id INT,
    book_id INT,
    borrow_date DATE,
    return_date DATE,
    FOREIGN KEY (reader_id) REFERENCES Readers(reader_id),
    FOREIGN KEY (book_id) REFERENCES Books(book_id)
);

-- Câu 2: Thêm dữ liệu 
INSERT INTO Readers (reader_name, phone_number, email, address) VALUES
('Nguyen Van An', '0901111111', 'an.nguyen@email.com', 'Ha Noi'),
('Tran Thi Binh', '0902222222', 'binh.tran@email.com', 'Hai Phong'),
('Le Van Cuong', '0903333333', 'cuong.le@email.com', 'Da Nang'),
('Pham Thi Dung', '0904444444', 'dung.pham@email.com', 'Ha Noi'),
('Hoang Van Em', '0905555555', 'em.hoang@email.com', 'Can Tho'),
('Do Thi Hoa', '0906666666', 'hoa.do@email.com', 'TP HCM'),
('Vu Van Giang', '0907777777', 'giang.vu@email.com', 'Ha Noi'),
('Bui Thi Hang', '0908888888', 'hang.bui@email.com', 'Nghe An'),
('Ngo Van Hung', '0909999999', 'hung.ngo@email.com', 'Thanh Hoa'),
('Trinh Thi Khoi', '0910000000', 'khoi.trinh@email.com', 'TP HCM');

INSERT INTO Books (book_title, author, category, price) VALUES
('Nha Gia Kim', 'Paulo Coelho', 'Van Hoc', 150000),
('Dac Nhan Tam', 'Dale Carnegie', 'Ky Nang', 120000),
('Tuoi Tre Dang Gia Bao Nhieu', 'Rosie Nguyen', 'Ky Nang', 100000),
('Harry Potter', 'J.K. Rowling', 'Van Hoc', 250000),
('Cha Giau Cha Ngheo', 'Robert Kiyosaki', 'Kinh Te', 180000),
('Code Dao Ky Su', 'Pham Huy Hoang', 'Cong Nghe', 130000),
('Toi Thay Hoa Vang Tren Co Xanh', 'Nguyen Nhat Anh', 'Van Hoc', 110000),
('Clean Code', 'Robert C. Martin', 'Cong Nghe', 300000),
('Giai Thich Ngu Phap', 'Mai Lan Huong', 'Giao Duc', 90000),
('Mat Biec', 'Nguyen Nhat Anh', 'Van Hoc', 100000);

INSERT INTO BorrowRecords (reader_id, book_id, borrow_date, return_date) VALUES
(1, 1, '2024-01-05', '2024-01-12'),
(2, 2, '2024-01-10', '2024-01-17'),
(3, 3, '2024-02-01', '2024-02-08'),
(4, 4, '2024-02-15', '2024-02-22'),
(5, 5, '2024-03-01', '2024-03-08'),
(6, 6, '2024-03-10', '2024-03-17'),
(7, 7, '2024-04-01', '2024-04-08'),
(8, 8, '2024-04-15', '2024-04-22'),
(9, 9, '2024-05-01', '2024-05-08'),
(10, 10, '2023-12-01', '2023-12-08');
SET SQL_SAFE_UPDATES = 0 ;

-- PHẦN 2 – THAO TÁC DỮ LIỆU (DML)
---- Câu 3 ----
-- 1. Cập nhật giá sách "Nha Gia Kim" thành 170000
UPDATE Books
SET price = 170000
WHERE book_title = 'Nha Gia Kim';

-- 2. Cập nhật ngày trả của borrow_id = 1 thành '2024-01-20'
UPDATE BorrowRecords
SET return_date = '2024-01-20'
WHERE borrow_id = 1;

---- Câu 4 ----
-- 1. Xóa phiếu mượn năm 2023
DELETE FROM BorrowRecords
WHERE YEAR(borrow_date) = 2023;

-- 2. Xóa sách "Mat Biec"
DELETE FROM Books
WHERE book_title = 'Mat Biec';

-- PHẦN 3 – TRUY VẤN DỮ LIỆU
	---- Câu 5 ----
-- 1. Bạn đọc sống tại "Ha Noi"
SELECT * FROM Readers
WHERE address = 'Ha Noi';

-- 2. Sách thuộc thể loại "Van Hoc"
SELECT * FROM Books
WHERE category = 'Van Hoc';

-- 3. Sách có giá từ 100000 đến 200000
SELECT * FROM Books
WHERE price BETWEEN 100000 AND 200000;

-- 4. Sách có tên chứa chữ "Code"
SELECT * FROM Books
WHERE book_title LIKE '%Code%';

-- 5. Lấy thông tin 3 bạn đọc đăng ký sớm nhất (reader_id nhỏ nhất)
SELECT *
FROM Readers
ORDER BY reader_id
LIMIT 3;

	---- Câu 6 ----
-- 1. Danh sách: reader_name – book_title – borrow_date
SELECT r.reader_name, b.book_title, br.borrow_date
FROM BorrowRecords br
JOIN Readers r ON br.reader_id = r.reader_id
JOIN Books b ON br.book_id = b.book_id;

-- 2. Sách mà bạn đọc "Nguyen Van An" đã mượn
SELECT b.book_title, b.author
FROM BorrowRecords br
JOIN Readers r ON br.reader_id = r.reader_id
JOIN Books b ON br.book_id = b.book_id
WHERE r.reader_name = 'Nguyen Van An';

-- 3. Những phiếu mượn sau ngày '2024-03-01'
SELECT r.reader_name, b.book_title
FROM BorrowRecords br
JOIN Readers r ON br.reader_id = r.reader_id
JOIN Books b ON br.book_id = b.book_id
WHERE br.borrow_date > '2024-03-01';

-- 4. Sách thuộc thể loại "Cong Nghe" và tên bạn đọc đang mượn
SELECT b.book_title, r.reader_name
FROM BorrowRecords br
JOIN Books b ON br.book_id = b.book_id
JOIN Readers r ON br.reader_id = r.reader_id
WHERE b.category = 'Cong Nghe';

---- Câu 7 ---- 
-- 1.Thống kê số lượng bạn đọc theo từng Tỉnh/Thành phố (address).
