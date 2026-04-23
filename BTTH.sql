CREATE TABLE BOOK (
    MaSach CHAR(5) PRIMARY KEY,               -- Mã sách: 5 ký tự cố định, Khóa chính
    TenSach VARCHAR(200) NOT NULL,            -- Tên sách: Linh hoạt, không để trống
    SoLuong INT CHECK (SoLuong >= 0),         -- Số lượng: Số nguyên, >= 0
    GiaThue DECIMAL(10, 2) DEFAULT 5000.00    -- Giá thuê: Số thập phân, mặc định 5000
);

ALTER TABLE BOOK 
ADD NgayNhap DATE;

CREATE TABLE BORROW_BOOKS (
    MaMuon INT PRIMARY KEY AUTO_INCREMENT,     -- Mã mượn: Số nguyên tự tăng, Khóa chính
    MaSach CHAR(5),                            -- Mã sách: Để liên kết với bảng BOOK
    NgayMuon DATE DEFAULT (CURRENT_DATE),      -- Ngày mượn: Mặc định là ngày hiện tại
    
    -- Thiết lập Khóa ngoại (Anh bảo vệ quan trọng nhất)
    FOREIGN KEY (MaSach) REFERENCES BOOK(MaSach)
);