CREATE DATABASE SalesManagement;
USE SalesManagement;

CREATE TABLE Product (
	MaSP VARCHAR(10) PRIMARY KEY,
    TenSP VARCHAR(255) NOT NULL,
    HangSanXuat VARCHAR(100),
    DonGia DECIMAL(12,2) CHECK (DonGia >= 0),
    SoLuongTon INT CHECK (SoLuongTon >= 0)
);

CREATE TABLE Customer (
	MaKH VARCHAR(10) PRIMARY KEY,
    HoTen VARCHAR(255) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    SoDienThoai VARCHAR(20),
    DiaChi VARCHAR(255)
);

CREATE TABLE Orders (
	MaDon VARCHAR(10) PRIMARY KEY,
    NgayDat DATE NOT NULL,
    TongTien DECIMAL(12,2) CHECK (TongTien >= 0),
    MaKH VARCHAR(10),
    FOREIGN KEY (MaKH) REFERENCES Customer(MaKH)
);

CREATE TABLE Order_Detail (
	MaDon VARCHAR(10),
    MaSP VARCHAR(10),
    SoLuong INT CHECK (SoLuong >0),
    GiaBan decimal(12,2) CHECK (GiaBan >=0),
    PRIMARY KEY (MaDon, MaSP),
    FOREIGN KEY (MaDon) REFERENCES Orders(MaDon),
    FOREIGN KEY (MaSP) REFERENCES Product(MaSP)
);

ALTER TABLE Orders
ADD GhiChu TEXT;

ALTER TABLE Product
CHANGE HangSanXuat NhaSanXuat VARCHAR(100);

DROP TABLE Order_Detail;
DROP TABLE Orders;

INSERT INTO Product value
('SP01','MacBook Air M2','Apple',25000000,10),
('SP02','iphone 15','apple',20000000,15),
('SP03','SamSung s22','SamSung',23000000,50),
('SP04','DELL XPS 13','DELL',28000000,8),
('SP05','Ram 16gb','Kingston',1500000,30);

INSERT INTO Customer VALUE 
('KH01','Nguyen Van A','a@gmail.com','0901234567','HCM'),
('KH02','Tran Thi B','b@gmail.com','0912345678','HCM'),
('KH03','Doan Van C','c@gmail.com',NULL,'HCM'),
('KH04','Le Van D','d@gmail.com','0923456781','HCM'),
('KH05','Hoang Van E','e@gmail.com','0123456798','HCM');

INSERT INTO Orders VALUES
('DH001','2026-03-05',45000000,'KH01',NULL),
('DH002','2026-03-10',20000000,'KH02',NULL),
('DH003','2026-04-01',30000000,'KH01',NULL),
('DH004','2026-03-15',28000000,'KH04',NULL),
('DH005','2026-02-20',15000000,'KH05',NULL);

INSERT INTO Order_Detail VALUES
('DH001','SP01',1,25000000),
('DH001','SP02',1,20000000),
('DH002','SP02',1,20000000),
('DH003','SP03',1,30000000),
('DH004','SP04',1,28000000);

UPDATE Product 
SET DonGia = DonGia * 1.1
WHERE NhaSanXuat = 'Apple';

DELETE FROM Customer
WHERE SoDienThoai IS NULL;

SELECT *
FROM Product 
WHERE DonGia BETWEEN 10000000 AND 20000000;

SELECT CONCAT('TenSP: ', TenSP) AS TenSanPham
FROM Product 
WHERE MaSP IN (
	SELECT MaSP 
    FROM Order_Detail
    where MaDon = 'DH001'
);

SELECT CONCAT(HoTen, '-', IFNULL(Email,'Khong Co Email')) AS ThongTinKhacHang
FROM Customer 
WHERE MaKH IN (
	SELECT MaKH 
    FROM Orders 
    WHERE MaDon IN (
		SELECT MaDon 
        from Order_Detail
        WHERE MaSP = (
			SELECT MaSP
            FROM Product
            WHERE TenSP = 'MacBook Air M2'
		)
	)
);