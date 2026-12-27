--DE 4
--BAI 1

CREATE DATABASE Lab_De4_ThueDia;
GO

USE Lab_De4_ThueDia;
GO

CREATE TABLE KHACHHANG (
	MaKH char(5) PRIMARY KEY,
	HoTen varchar(30),
	DiaChi varchar(30),
	SoDT varchar(15),
	LoaiKH varchar(10)	
);

CREATE TABLE BANG_DIA (
	MaBD char(5) PRIMARY KEY,
	TenBD varchar(25),
	TheLoai varchar(25) 
);

CREATE TABLE PHIEUTHUE (
	MaPT char(5) PRIMARY KEY,
	MaKH char(5),
	NgayThue smalldatetime,
	NgayTra smalldatetime,
	Soluongthue int,

	FOREIGN KEY (MaKH) REFERENCES KHACHHANG(MaKH),
);

CREATE TABLE CHITIET_PM (
	MaPT char(5),
	MaBD char(5),

	PRIMARY KEY (MaPT, MaBD),

	FOREIGN KEY (MaPT) REFERENCES PHIEUTHUE(MaPT),
	FOREIGN KEY (MaBD) REFERENCES BANG_DIA(MaBD)
);

USE Lab_De4_ThueDia;
GO

-- Dọn dữ liệu cũ (nếu có) theo đúng thứ tự khóa ngoại
DELETE FROM CHITIET_PM;
DELETE FROM PHIEUTHUE;
DELETE FROM BANG_DIA;
DELETE FROM KHACHHANG;
GO

-- 1. Bảng KHACHHANG (4 khách VIP, 4 khách Thuong; KH008 chưa từng thuê đĩa)
INSERT INTO KHACHHANG (MaKH, HoTen, DiaChi, SoDT, LoaiKH) VALUES
('KH001', 'Nguyen Van An',   'TP HCM',     '0901111111', 'VIP'),
('KH002', 'Tran Thi Binh',   'Ha Noi',     '0902222222', 'VIP'),
('KH003', 'Le Van Cuong',    'Da Nang',    '0903333333', 'VIP'),
('KH004', 'Pham Thi Dung',   'Can Tho',    '0904444444', 'Thuong'),
('KH005', 'Hoang Van Em',    'Hai Phong',  '0905555555', 'Thuong'),
('KH006', 'Vo Thi Phuong',   'Hue',        '0906666666', 'Thuong'),
('KH007', 'Dang Minh Giang', 'Dong Nai',   '0907777777', 'VIP'),
('KH008', 'Bui Quoc Huy',    'Binh Duong', '0908888888', 'Thuong');

-- 2. Bảng BANG_DIA (12 đĩa thuộc đủ 4 thể loại hợp lệ của câu 2.1)
INSERT INTO BANG_DIA (MaBD, TenBD, TheLoai) VALUES
('BD001', 'Nhac Trinh Cong Son',     'ca nhac'),
('BD002', 'Nhac Vang Chon Loc',      'ca nhac'),
('BD003', 'Pop Ballad 2024',         'ca nhac'),

('BD004', 'Diep Vien 007',           'phim hanh dong'),
('BD005', 'Nhiem Vu Bat Kha Thi',    'phim hanh dong'),
('BD006', 'Qua Nhanh Qua Nguy Hiem', 'phim hanh dong'),

('BD007', 'Titanic',                 'phim tinh cam'),
('BD008', 'Ban Tinh Ca Mua Dong',    'phim tinh cam'),
('BD009', 'Mua Thu Ha Noi',          'phim tinh cam'),

('BD010', 'Doraemon Tap 1',          'phim hoat hinh'),
('BD011', 'Tham Tu Conan',           'phim hoat hinh'),
('BD012', 'Vua Su Tu',               'phim hoat hinh');

-- 3. Bảng PHIEUTHUE (14 phiếu; khách Thuong đều <= 5, khách VIP có phiếu > 5)
INSERT INTO PHIEUTHUE (MaPT, MaKH, NgayThue, NgayTra, Soluongthue) VALUES
-- KH001 (VIP): Tổng 13 đĩa
('PT001', 'KH001', '20240105', '20240110', 7),
('PT002', 'KH001', '20240201', '20240205', 6),

-- KH002 (VIP): Tổng 13 đĩa (đồng hạng nhất VIP với KH001)
('PT003', 'KH002', '20240112', '20240116', 8),
('PT004', 'KH002', '20240210', '20240214', 5),

-- KH003 (VIP): Tổng 9 đĩa
('PT005', 'KH003', '20240120', '20240125', 6),
('PT006', 'KH003', '20240301', '20240304', 3),

-- KH007 (VIP): Tổng 7 đĩa
('PT007', 'KH007', '20240215', '20240220', 7),

-- KH004 (Thuong - BẪY): Thuê 4 lần lẻ, tổng 15 đĩa (nhiều hơn cả VIP!)
('PT008', 'KH004', '20240108', '20240111', 4),
('PT009', 'KH004', '20240205', '20240208', 4),
('PT010', 'KH004', '20240305', '20240309', 4),
('PT011', 'KH004', '20240320', '20240323', 3),

-- KH005 (Thuong): Tổng 8 đĩa (PT013 = 5 test đúng giá trị biên của Trigger 2.2)
('PT012', 'KH005', '20240118', '20240120', 3),
('PT013', 'KH005', '20240222', '20240225', 5),

-- KH006 (Thuong): Tổng 2 đĩa
('PT014', 'KH006', '20240310', '20240312', 2);

-- 4. Bảng CHITIET_PM (67 lượt đĩa, số đĩa mỗi phiếu khớp đúng Soluongthue)
INSERT INTO CHITIET_PM (MaPT, MaBD) VALUES
-- PT001 (KH001, 7 đĩa: 2 ca nhac, 2 hanh dong, 2 tinh cam, 1 hoat hinh)
('PT001', 'BD001'), ('PT001', 'BD002'), ('PT001', 'BD004'), ('PT001', 'BD005'),
('PT001', 'BD007'), ('PT001', 'BD008'), ('PT001', 'BD010'),

-- PT002 (KH001, 6 đĩa: 1 ca nhac, 3 hanh dong, 1 tinh cam, 1 hoat hinh)
('PT002', 'BD003'), ('PT002', 'BD004'), ('PT002', 'BD005'), ('PT002', 'BD006'),
('PT002', 'BD009'), ('PT002', 'BD011'),

-- PT003 (KH002, 8 đĩa: 3 ca nhac, 3 hanh dong, 0 tinh cam, 2 hoat hinh)
('PT003', 'BD001'), ('PT003', 'BD002'), ('PT003', 'BD003'), ('PT003', 'BD004'),
('PT003', 'BD005'), ('PT003', 'BD006'), ('PT003', 'BD010'), ('PT003', 'BD012'),

-- PT004 (KH002, 5 đĩa: 2 ca nhac, 3 tinh cam)
('PT004', 'BD001'), ('PT004', 'BD002'), ('PT004', 'BD007'), ('PT004', 'BD008'),
('PT004', 'BD009'),

-- PT005 (KH003, 6 đĩa: 2 ca nhac, 3 hanh dong, 1 hoat hinh -> không có tinh cam)
('PT005', 'BD001'), ('PT005', 'BD002'), ('PT005', 'BD004'), ('PT005', 'BD005'),
('PT005', 'BD006'), ('PT005', 'BD011'),

-- PT006 (KH003, 3 đĩa: 3 tinh cam -> Soluongthue = 3, biên loại trừ câu 3.1)
('PT006', 'BD007'), ('PT006', 'BD008'), ('PT006', 'BD009'),

-- PT007 (KH007, 7 đĩa: 3 ca nhac, 3 hanh dong, 1 hoat hinh -> không có tinh cam)
('PT007', 'BD001'), ('PT007', 'BD002'), ('PT007', 'BD003'), ('PT007', 'BD004'),
('PT007', 'BD005'), ('PT007', 'BD006'), ('PT007', 'BD012'),

-- PT008 (KH004, 4 đĩa: 2 tinh cam, 2 hoat hinh)
('PT008', 'BD007'), ('PT008', 'BD008'), ('PT008', 'BD010'), ('PT008', 'BD011'),

-- PT009 (KH004, 4 đĩa: 1 tinh cam, 3 hoat hinh)
('PT009', 'BD009'), ('PT009', 'BD010'), ('PT009', 'BD011'), ('PT009', 'BD012'),

-- PT010 (KH004, 4 đĩa: 3 ca nhac, 1 tinh cam)
('PT010', 'BD001'), ('PT010', 'BD002'), ('PT010', 'BD003'), ('PT010', 'BD007'),

-- PT011 (KH004, 3 đĩa: 2 ca nhac, 1 hanh dong)
('PT011', 'BD001'), ('PT011', 'BD002'), ('PT011', 'BD004'),

-- PT012 (KH005, 3 đĩa: 2 tinh cam, 1 hoat hinh -> Soluongthue = 3, bị loại ở 3.1)
('PT012', 'BD007'), ('PT012', 'BD008'), ('PT012', 'BD010'),

-- PT013 (KH005, 5 đĩa: 3 hanh dong, 2 hoat hinh -> Soluongthue > 3 nhưng không có tinh cam)
('PT013', 'BD004'), ('PT013', 'BD005'), ('PT013', 'BD006'), ('PT013', 'BD011'),
('PT013', 'BD012'),

-- PT014 (KH006, 2 đĩa: 1 tinh cam, 1 hoat hinh)
('PT014', 'BD009'), ('PT014', 'BD012');
GO

--2.1
ALTER TABLE BANG_DIA
ADD CONSTRAINT trg_BANG_DIA_TheLoai
CHECK (TheLoai IN (N'ca nhac', N'phim hanh dong', N'phim tinh cam', N'phim hoat hinh'))
GO

GO
--2.2
CREATE OR ALTER TRIGGER trg_CHITIET_PM_VIP_Soluongthue 
ON CHITIET_PM
AFTER INSERT, UPDATE
AS
BEGIN
	IF @@ROWCOUNT = 0 RETURN;
	SET NOCOUNT ON;

	IF EXISTS (
		SELECT 
			1
		FROM 
			inserted I
			INNER JOIN PHIEUTHUE P ON P.MaPT = I.MaPT
			INNER JOIN KHACHHANG K ON K.MaKH = P.MaKH
		WHERE (K.LoaiKH <> N'VIP')
			AND (P.Soluongthue > 5)
	)
	BEGIN
		ROLLBACK TRANSACTION;
		THROW 50001, N'Chi khach hang VIP moi duoc thue tren 5 dia', 1;
	END;
END;

GO
CREATE OR ALTER TRIGGER trg_PHIEUTHUE_VIP_Soluongthue 
ON PHIEUTHUE
AFTER INSERT, UPDATE
AS
BEGIN
	IF @@ROWCOUNT = 0 RETURN;
	SET NOCOUNT ON;

	IF EXISTS (
		SELECT 
			1
		FROM 
			inserted I 
			INNER JOIN KHACHHANG K ON K.MaKH = I.MaKH
		WHERE (K.LoaiKH <> N'VIP')
			AND (I.Soluongthue > 5)
	)
	BEGIN
		ROLLBACK TRANSACTION;
		THROW 50001, N'Chi khach hang VIP moi duoc thue tren 5 dia', 1;
	END;
END;
GO

GO
CREATE OR ALTER TRIGGER trg_KACHHANG_VIP_Soluongthue 
ON KHACHHANG
AFTER INSERT, UPDATE
AS
BEGIN
	IF @@ROWCOUNT = 0 RETURN;
	SET NOCOUNT ON;

	IF EXISTS (
		SELECT 
			1
		FROM 
			inserted I 
			INNER JOIN PHIEUTHUE P ON I.MaKH = P.MaKH 
		WHERE (I.LoaiKH <> N'VIP')
			AND (P.Soluongthue > 5)
	)
	BEGIN
		ROLLBACK TRANSACTION;
		THROW 50001, N'Chi khach hang VIP moi duoc thue tren 5 dia', 1;
	END;
END;
GO

-- TEST 1 (CHECK 2.1): Thêm thể loại ngoài danh sách cho phép
-- Kỳ vọng: Báo lỗi vi phạm CHECK constraint
INSERT INTO BANG_DIA VALUES ('BD099', 'Am Anh Kinh Hoang', 'phim kinh di');

-- TEST 2 (Trigger 2.2 - PHIEUTHUE INSERT): Khách Thuong (KH006) thuê 6 đĩa (> 5)
-- Kỳ vọng: Báo lỗi 50001
INSERT INTO PHIEUTHUE VALUES ('PT099', 'KH006', '20240401', '20240405', 6);

-- TEST 3 (Trigger 2.2 - PHIEUTHUE UPDATE): Sửa phiếu PT014 của KH006 (Thuong) lên 6 đĩa
-- Kỳ vọng: Báo lỗi 50001
UPDATE PHIEUTHUE SET Soluongthue = 6 WHERE MaPT = 'PT014';

-- TEST 4 (Trigger 2.2 - KHACHHANG UPDATE): Hạ hạng KH001 (đang có phiếu 7 đĩa) từ VIP xuống Thuong
-- Kỳ vọng: Báo lỗi 50001
UPDATE KHACHHANG SET LoaiKH = 'Thuong' WHERE MaKH = 'KH001';

--3.1
SELECT DISTINCT
	K.MaKH,
	K.HoTen
FROM 
	KHACHHANG K
	INNER JOIN PHIEUTHUE P ON K.MaKH = P.MaKH
	INNER JOIN CHITIET_PM C ON C.MaPT = P.MaPT
	INNER JOIN BANG_DIA B ON B.MaBD = C.MaBD
WHERE (B.TheLoai = N'phim tinh cam') AND (P.Soluongthue > 3)

--3.2
SELECT 
	K.MaKH,
	K.HoTen
FROM 
	KHACHHANG K
	INNER JOIN PHIEUTHUE P ON K.MaKH = P.MaKH
WHERE 
	K.LoaiKH = N'VIP'
GROUP BY 
	K.MaKH, K.HoTen
HAVING 
	SUM(P.Soluongthue) >= ALL (
		SELECT 
			SUM(P.Soluongthue)
		FROM 
			KHACHHANG K
			INNER JOIN PHIEUTHUE P ON K.MaKH = P.MaKH
		WHERE 
			K.LoaiKH = N'VIP'
		GROUP BY 
			K.MaKH
	)

--3.3
SELECT 
	K.HoTen,
	B.TheLoai
FROM 
	KHACHHANG K 
	INNER JOIN PHIEUTHUE P ON P.MaKH = K.MaKH
	INNER JOIN CHITIET_PM C ON C.MaPT = P.MaPT
	INNER JOIN BANG_DIA B ON B.MaBD = C.MaBD
GROUP BY 
	K.MaKH, K.HoTen, B.TheLoai
HAVING 
	COUNT(B.MaBD) >= ALL (
		SELECT 
			COUNT(B2.MaBD)
		FROM 
			PHIEUTHUE P2 
			INNER JOIN CHITIET_PM C2 ON C2.MaPT = P2.MaPT
			INNER JOIN BANG_DIA B2 ON B2.MaBD = C2.MaBD
		WHERE B.TheLoai = B2.TheLoai
		GROUP BY (P2.MaKH)
	)
