CREATE DATABASE Lab_De2_CongTy;
GO

USE Lab_De2_CongTy;

CREATE TABLE NHANVIEN (
	MaNV char(5) PRIMARY KEY, 
	HoTen varchar(20) NOT NULL, 
	NgayVL smalldatetime, 
	HSLuong numeric(4,2),
	MaPhong char(5)
);

ALTER TABLE NHANVIEN
ADD CONSTRAINT fg_key_maphong
FOREIGN KEY (MaPhong) REFERENCES PHONGBAN(MaPhong)

CREATE TABLE PHONGBAN (
	MaPhong char(5) PRIMARY KEY,
	TenPhong varchar(25),
	TruongPhong char(5)
);

ALTER TABLE PHONGBAN
ADD CONSTRAINT fg_key_truongphong
FOREIGN KEY (TruongPhong) REFERENCES NHANVIEN(MaNV)

CREATE TABLE XE (
	MaXe char(5) PRIMARY KEY,
	LoaiXe varchar(20),
	SoChoNgoi int,
	NamSX int
);

CREATE TABLE PHANCONG (
	MaPC char(5) PRIMARY KEY,
	MaNV char(5) NOT NULL,
	MaXe char(5) NOT NULL, 
	NgayDi smalldatetime,
	NgayVe smalldatetime,
	NoiDen varchar(25),

	FOREIGN KEY(MaNV) REFERENCES NHANVIEN(MaNV),
	FOREIGN KEY(MaXe) REFERENCES XE(MaXe)
);


GO
CREATE OR ALTER TRIGGER trg_XE_NamSX_Toyota
ON XE
AFTER INSERT, UPDATE
AS
BEGIN
	IF @@ROWCOUNT = 0 RETURN;
	SET NOCOUNT ON;

	IF EXISTS (
		SELECT 
			1
		FROM inserted
		WHERE (LoaiXe = N'Toyota')
			AND (NamSX < 2006)
	)
	BEGIN
		ROLLBACK TRANSACTION;
		THROW 50001, N'Loai xe Toyota phai san xuat sau nam 2006', 1;
	END;
END;

GO
CREATE OR ALTER TRIGGER trg_PHANCONG_NgoaiThanh_Toyota
ON PHANCONG
AFTER INSERT, UPDATE
AS
BEGIN
	IF @@ROWCOUNT = 0 RETURN;
	SET NOCOUNT ON;

	IF EXISTS (
		SELECT 
			1
		FROM inserted I
		INNER JOIN NHANVIEN N ON N.MaNV = I.MaNV
		INNER JOIN PHONGBAN P ON N.MaPhong = P.MaPhong
		INNER JOIN XE X ON X.MaXe = I.MaXe
		WHERE (P.TenPhong = N'Ngoai thanh')
			AND (X.LoaiXe <> N'Toyota')	
	)
	BEGIN
		ROLLBACK TRANSACTION;
		THROW 50002, N'Nhan vien thuoc phong Ngoai thanh phai lai xe Toyota', 1;
	END;
END;

GO
CREATE OR ALTER TRIGGER trg_NHANVIEN_NgoaiThanh_Toyota
ON NHANVIEN
AFTER UPDATE
AS
BEGIN
	IF @@ROWCOUNT = 0 RETURN;
	SET NOCOUNT ON;

	IF EXISTS (
		SELECT 
			1
		FROM inserted I
		INNER JOIN PHANCONG PC ON I.MaNV = PC.MaNV
		INNER JOIN PHONGBAN P ON I.MaPhong = P.MaPhong
		INNER JOIN XE X ON X.MaXe = PC.MaXe
		WHERE (P.TenPhong = N'Ngoai thanh')
			AND (X.LoaiXe <> N'Toyota')	
	)
	BEGIN
		ROLLBACK TRANSACTION;
		THROW 50002, N'Nhan vien thuoc phong Ngoai thanh phai lai xe Toyota', 1;
	END;
END;

GO
CREATE OR ALTER TRIGGER trg_XE_NgoaiThanh_Toyota
ON XE
AFTER UPDATE
AS
BEGIN
	IF @@ROWCOUNT = 0 RETURN;
	SET NOCOUNT ON;

	IF EXISTS (
		SELECT 
			1
		FROM inserted I
		INNER JOIN PHANCONG PC ON PC.MaXe = I.MaXe
		INNER JOIN NHANVIEN N ON N.MaNV = PC.MaNV
		INNER JOIN PHONGBAN P ON P.MaPhong = N.MaPhong
		WHERE (P.TenPhong = N'Ngoai thanh')
			AND (I.LoaiXe <> N'Toyota')	
	)
	BEGIN
		ROLLBACK TRANSACTION;
		THROW 50002, N'Nhan vien thuoc phong Ngoai thanh phai lai xe Toyota', 1;
	END;
END;

GO
CREATE OR ALTER TRIGGER trg_PHONGBAN_NgoaiThanh_Toyota
ON PHONGBAN
AFTER UPDATE
AS
BEGIN
	IF @@ROWCOUNT = 0 RETURN;
	SET NOCOUNT ON;

	IF EXISTS (
		SELECT 
			1
		FROM inserted I
		INNER JOIN NHANVIEN N ON N.MaPhong = I.MaPhong
		INNER JOIN PHANCONG P ON N.MaNV = P.MaNV
		INNER JOIN XE X ON X.MaXe = P.MaXe
		WHERE (I.TenPhong = N'Ngoai thanh')
			AND (X.LoaiXe <> N'Toyota')	
	)
	BEGIN
		ROLLBACK TRANSACTION;
		THROW 50002, N'Nhan vien thuoc phong Ngoai thanh phai lai xe Toyota', 1;
	END;
END;
GO


SELECT DISTINCT
	N.MaNV, HoTen
FROM NHANVIEN N
INNER JOIN PHONGBAN P ON N.MaPhong = P.MaPhong
INNER JOIN PHANCONG PC ON N.MaNV = PC.MaNV
INNER JOIN XE X ON X.MaXe = PC.MaXe
WHERE (P.TenPhong = N'Noi thanh')
	AND (X.LoaiXe = N'Toyota')
	AND (X.SoChoNgoi = 4)
GO

SELECT DISTINCT
	N.MaNV, HoTen
FROM NHANVIEN N
INNER JOIN PHONGBAN P ON N.MaNV = P.TruongPhong
WHERE NOT EXISTS (
	SELECT 
		1
	FROM XE X
	WHERE NOT EXISTS (
		SELECT 
			1
		FROM XE X2
		INNER JOIN PHANCONG PC2 ON PC2.MaXe = X2.MaXe
		INNER JOIN NHANVIEN N2 ON PC2.MaNV = N2.MaNV
		WHERE (N2.MaNV = N.MaNV)
			AND (X2.LoaiXe = X.LoaiXe)
	)
)
GO


SELECT 
	N.MaNV, HoTen, TenPhong
FROM 
	NHANVIEN N
	INNER JOIN PHONGBAN P ON N.MaPhong = P.MaPhong
	INNER JOIN PHANCONG PC ON PC.MaNV = N.MaNV
	INNER JOIN XE X ON PC.MaXe = X.MaXe
WHERE (X.LoaiXe = N'Toyota')
GROUP BY N.MaNV, HoTen, TenPhong, P.MaPhong
HAVING COUNT(PC.MaPC) <= ALL (
	SELECT 
		COUNT(PC2.MaPC)
	FROM 
		NHANVIEN N2
		INNER JOIN PHANCONG PC2 ON PC2.MaNV = N2.MaNV
		INNER JOIN XE X2 ON PC2.MaXe = X2.MaXe
	WHERE (X2.LoaiXe = N'Toyota')
		AND (N2.MaPhong = P.MaPhong)
	GROUP BY N2.MaNV
)
GO

----------------TEST---------------------------

USE Lab_De2_CongTy;
GO

-- 1. Thêm PHONGBAN (tạm để TruongPhong = NULL để tránh vướng khóa ngoại vòng)
INSERT INTO PHONGBAN (MaPhong, TenPhong, TruongPhong) VALUES
('PB001', 'Noi thanh',   NULL),
('PB002', 'Ngoai thanh', NULL),
('PB003', 'Van tai',     NULL);

-- 2. Thêm NHANVIEN
INSERT INTO NHANVIEN (MaNV, HoTen, NgayVL, HSLuong, MaPhong) VALUES
('NV001', 'Nguyen Van An', '20180115', 3.50, 'PB001'),
('NV002', 'Tran Thi Binh', '20200310', 2.80, 'PB001'),
('NV003', 'Le Van Cuong',  '20170601', 4.00, 'PB002'),
('NV004', 'Pham Thi Dung', '20210920', 2.60, 'PB002'),
('NV005', 'Hoang Van Em',  '20190405', 3.20, 'PB003'),
('NV006', 'Vo Thi Phuong', '20220214', 2.50, 'PB003');

-- 3. Cập nhật TruongPhong cho từng phòng ban
UPDATE PHONGBAN SET TruongPhong = 'NV001' WHERE MaPhong = 'PB001';
UPDATE PHONGBAN SET TruongPhong = 'NV003' WHERE MaPhong = 'PB002';
UPDATE PHONGBAN SET TruongPhong = 'NV005' WHERE MaPhong = 'PB003';

-- 4. Thêm XE (gồm 3 loại: Toyota, Honda, Ford; Honda năm 2004 vẫn hợp lệ vì không phải Toyota)
INSERT INTO XE (MaXe, LoaiXe, SoChoNgoi, NamSX) VALUES
('XE001', 'Toyota', 4,  2015),
('XE002', 'Toyota', 7,  2006),
('XE003', 'Honda',  4,  2004),
('XE004', 'Ford',   16, 2018);

-- 5. Thêm PHANCONG
INSERT INTO PHANCONG (MaPC, MaNV, MaXe, NgayDi, NgayVe, NoiDen) VALUES
-- PB001 (Noi thanh): NV001 lái đủ 3 loại xe (2 lần Toyota 4 chỗ); NV002 lái 1 lần Toyota 7 chỗ
('PC001', 'NV001', 'XE001', '20240105', '20240106', 'Quan 1'),
('PC002', 'NV001', 'XE001', '20240110', '20240111', 'Thu Duc'),
('PC003', 'NV001', 'XE003', '20240115', '20240116', 'Quan 7'),
('PC004', 'NV001', 'XE004', '20240120', '20240121', 'Binh Thanh'),
('PC005', 'NV002', 'XE002', '20240112', '20240113', 'Quan 3'),

-- PB002 (Ngoai thanh - chỉ lái Toyota): NV003 và NV004 cùng 2 lần (test đồng hạng ít nhất)
('PC006', 'NV003', 'XE001', '20240201', '20240203', 'Binh Duong'),
('PC007', 'NV003', 'XE002', '20240210', '20240212', 'Dong Nai'),
('PC008', 'NV004', 'XE001', '20240205', '20240206', 'Long An'),
('PC009', 'NV004', 'XE002', '20240215', '20240217', 'Vung Tau'),

-- PB003 (Van tai): NV005 (Trưởng phòng) chỉ lái 2/3 loại xe, 1 lần Toyota; NV006 lái 2 lần Toyota
('PC010', 'NV005', 'XE001', '20240301', '20240302', 'Tay Ninh'),
('PC011', 'NV005', 'XE003', '20240305', '20240306', 'Binh Phuoc'),
('PC012', 'NV006', 'XE002', '20240310', '20240311', 'Tien Giang'),
('PC013', 'NV006', 'XE001', '20240318', '20240319', 'Can Tho');
GO

-- TEST 1 (Trigger 2.1 - XE INSERT): Thêm xe Toyota sản xuất năm 2005
-- Kỳ vọng: Báo lỗi 50001
INSERT INTO XE VALUES ('XE099', 'Toyota', 4, 2005);

-- TEST 1b (Trigger 2.1 - XE UPDATE): Sửa năm sản xuất xe Toyota XE001 về 2003
-- Kỳ vọng: Báo lỗi 50001
UPDATE XE SET NamSX = 2003 WHERE MaXe = 'XE001';

-- TEST 2 (Trigger 2.2 - PHANCONG INSERT): Phân công NV003 (Ngoai thanh) lái xe Honda XE003
-- Kỳ vọng: Báo lỗi 50002
INSERT INTO PHANCONG VALUES ('PC099', 'NV003', 'XE003', '20240401', '20240402', 'Da Lat');

-- TEST 3 (Trigger 2.2 - NHANVIEN UPDATE): Chuyển NV001 (đã lái Honda, Ford) sang phòng Ngoai thanh
-- Kỳ vọng: Báo lỗi 50002
UPDATE NHANVIEN SET MaPhong = 'PB002' WHERE MaNV = 'NV001';

-- TEST 4 (Trigger 2.2 - XE UPDATE): Đổi loại xe XE001 (đang có phòng Ngoai thanh lái) sang Mazda
-- Kỳ vọng: Báo lỗi 50002
UPDATE XE SET LoaiXe = 'Mazda' WHERE MaXe = 'XE001';

-- TEST 5 (Trigger 2.2 - PHONGBAN UPDATE): Đổi tên PB003 (có NV005 lái Honda) thành Ngoai thanh
-- Kỳ vọng: Báo lỗi 50002
UPDATE PHONGBAN SET TenPhong = 'Ngoai thanh' WHERE MaPhong = 'PB003';