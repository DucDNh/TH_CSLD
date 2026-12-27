CREATE DATABASE Lab_De3_ThueSach
GO

USE Lab_De3_ThueSach
GO

CREATE TABLE DOCGIA (
	MaDG char(5) PRIMARY KEY,
	HoTen varchar(30),
	NgaySinh smalldatetime,
	DiaChi varchar(30),
	SoDT varchar(15)
);
GO

CREATE TABLE SACH (
	MaSach char(5) PRIMARY KEY,
	TenSach varchar(25),
	TheLoai varchar(25),
	NhaXuatBan varchar(30)
);
GO

CREATE TABLE PHIEUTHUE (
	MaPT char(5) PRIMARY KEY,
	MaDG char(5) NOT NULL,
	NgayThue smalldatetime,
	NgayTra smalldatetime,
	SoSachThue int,

	FOREIGN KEY (MaDG) REFERENCES DOCGIA(MaDG)
);
GO

CREATE TABLE CHITIET_PT (
	MaPT char(5),
	MaSach char(5),

	PRIMARY KEY (MaPT, MaSach),

	FOREIGN KEY (MaPT) REFERENCES PHIEUTHUE(MaPT),
	FOREIGN KEY (MaSach) REFERENCES SACH(MaSach)
);
GO


--2.1
ALTER TABLE PHIEUTHUE
ADD CONSTRAINT cons_PHIEUTHUE_SoNgayThue
CHECK (NgayTra - NgayThue < 11);
GO


-- Thêm độc giả mẫu
INSERT INTO DOCGIA (MaDG, HoTen, NgaySinh, DiaChi, SoDT) VALUES
('DG001', 'Nguyen Van An', '19950510', 'TP HCM', '0901111111'),
('DG002', 'Tran Thi Binh', '19980820', 'Ha Noi', '0902222222');

-- Thêm sách mẫu
INSERT INTO SACH (MaSach, TenSach, TheLoai, NhaXuatBan) VALUES
('S0001', 'Co So Du Lieu',   'Tin hoc', 'NXB Giao Duc'),
('S0002', 'Lap Trinh C++',    'Tin hoc', 'NXB Tre'),
('S0003', 'Kinh Te Vi Mo',    'Kinh te', 'NXB Thong Ke'),
('S0004', 'Dac Nhan Tam',     'Ky nang', 'NXB Tong Hop');
GO

--2.2
CREATE OR ALTER TRIGGER trg_PHIEUTHUE_SoSachThue
ON PHIEUTHUE
AFTER INSERT, UPDATE
AS
BEGIN
	IF @@ROWCOUNT = 0 OR TRIGGER_NESTLEVEL() > 1 RETURN;
	SET NOCOUNT ON;

	UPDATE P
	SET 
		SoSachThue = (
			SELECT 
				count(MaSach)
			FROM CHITIET_PT C
			WHERE P.MaPT = C.MaPT
		)
	FROM PHIEUTHUE P
	INNER JOIN inserted I ON I.MaPT = P.MaPT
END;
GO

CREATE OR ALTER TRIGGER trg_CHITIET_PT_SoSachThue
ON CHITIET_PT
AFTER INSERT, UPDATE, DELETE
AS
BEGIN
	IF @@ROWCOUNT = 0 OR TRIGGER_NESTLEVEL() > 1 RETURN;
	SET NOCOUNT ON;

	UPDATE P
	SET 
		SoSachThue = (
			SELECT 
				count(MaSach)
			FROM CHITIET_PT C
			WHERE P.MaPT = C.MaPT
		)
	FROM PHIEUTHUE P
	INNER JOIN (
	SELECT MaPT FROM inserted
	UNION 
	SELECT MaPT FROM deleted 
	) DS ON P.MaPT = DS.MaPT
END;
GO


-- =================================================================
-- TEST 1 (Trigger PHIEUTHUE - INSERT): Cố tình nhập sai số lượng (99 và NULL)
-- Kỳ vọng: Cả PT001 và PT002 đều tự động chuyển về SoSachThue = 0
-- =================================================================
INSERT INTO PHIEUTHUE (MaPT, MaDG, NgayThue, NgayTra, SoSachThue) VALUES
('PT001', 'DG001', '20070501', '20070508', 99),
('PT002', 'DG002', '20070610', '20070615', NULL);

SELECT MaPT, SoSachThue FROM PHIEUTHUE;
GO

-- =================================================================
-- TEST 2 (Trigger CHITIET_PT - INSERT nhiều dòng cùng lúc):
-- Thêm 2 sách cho PT001 và 1 sách cho PT002
-- Kỳ vọng: PT001 = 2 | PT002 = 1
-- =================================================================
INSERT INTO CHITIET_PT (MaPT, MaSach) VALUES
('PT001', 'S0001'),
('PT001', 'S0002'),
('PT002', 'S0003');

SELECT MaPT, SoSachThue FROM PHIEUTHUE;
GO

-- =================================================================
-- TEST 3 (Trigger PHIEUTHUE - UPDATE): Cố tình sửa tay SoSachThue thành 50
-- Kỳ vọng: PT001 tự động trả về đúng bằng 2
-- =================================================================
UPDATE PHIEUTHUE
SET SoSachThue = 50
WHERE MaPT = 'PT001';

SELECT MaPT, SoSachThue FROM PHIEUTHUE;
GO

-- =================================================================
-- TEST 4 (Trigger CHITIET_PT - UPDATE đổi mã phiếu):
-- Chuyển cuốn S0002 từ phiếu PT001 sang phiếu PT002 (test đoạn UNION inserted & deleted)
-- Kỳ vọng: PT001 giảm còn 1 | PT002 tăng lên 2
-- =================================================================
UPDATE CHITIET_PT
SET MaPT = 'PT002'
WHERE MaPT = 'PT001' AND MaSach = 'S0002';

SELECT MaPT, SoSachThue FROM PHIEUTHUE;
GO

-- =================================================================
-- TEST 5 (Trigger CHITIET_PT - DELETE): Xóa bớt 1 cuốn sách ở PT002
-- Kỳ vọng: PT001 = 1 | PT002 giảm còn 1
-- =================================================================
DELETE FROM CHITIET_PT
WHERE MaPT = 'PT002' AND MaSach = 'S0003';

SELECT MaPT, SoSachThue FROM PHIEUTHUE;
GO

-- =================================================================
-- TEST 6 (Trigger CHITIET_PT - DELETE hết sách của 1 phiếu): Xóa cuốn cuối của PT001
-- Kỳ vọng: PT001 giảm về 0 | PT002 = 1
-- =================================================================
DELETE FROM CHITIET_PT
WHERE MaPT = 'PT001' AND MaSach = 'S0001';

SELECT MaPT, SoSachThue FROM PHIEUTHUE;
GO

-- Xóa dữ liệu test cũ (nếu có) theo đúng thứ tự khóa ngoại để tránh trùng khóa chính
DELETE FROM CHITIET_PT;
DELETE FROM PHIEUTHUE;
DELETE FROM SACH;
DELETE FROM DOCGIA;
GO

-- 1. Bảng DOCGIA (8 độc giả, trong đó DG008 chưa từng thuê sách)
INSERT INTO DOCGIA (MaDG, HoTen, NgaySinh, DiaChi, SoDT) VALUES
('DG001', 'Nguyen Van An',   '19950510', 'TP HCM',   '0901111111'),
('DG002', 'Tran Thi Binh',   '19980820', 'Ha Noi',   '0902222222'),
('DG003', 'Le Van Cuong',    '19940315', 'Da Nang',  '0903333333'),
('DG004', 'Pham Thi Dung',   '19991102', 'Can Tho',  '0904444444'),
('DG005', 'Hoang Van Em',    '19970725', 'Hai Phong','0905555555'),
('DG006', 'Vo Thi Phuong',   '20000112', 'Hue',      '0906666666'),
('DG007', 'Dang Minh Giang', '19960930', 'Dong Nai', '0907777777'),
('DG008', 'Bui Quoc Huy',    '20010418', 'Binh Duong','0908888888');

-- 2. Bảng SACH (13 đầu sách thuộc 5 thể loại; S0009 chưa từng được thuê)
INSERT INTO SACH (MaSach, TenSach, TheLoai, NhaXuatBan) VALUES
('S0001', 'Co So Du Lieu',          'Tin hoc',  'NXB Giao Duc'),
('S0002', 'Lap Trinh C++',          'Tin hoc',  'NXB Tre'),
('S0003', 'Mang May Tinh',          'Tin hoc',  'NXB Thong Tin'),

('S0004', 'Kinh Te Vi Mo',          'Kinh te',  'NXB Thong Ke'),
('S0005', 'Quan Tri Kinh Doanh',    'Kinh te',  'NXB Kinh Te'),
('S0006', 'Tai Chinh Doanh Nghiep', 'Kinh te',  'NXB Tai Chinh'),

('S0007', 'De Men Phieu Luu Ky',    'Van hoc',  'NXB Kim Dong'),
('S0008', 'Tat Den',                'Van hoc',  'NXB Van Hoc'),
('S0009', 'So Do',                  'Van hoc',  'NXB Van Hoc'),

('S0010', 'Vu Tru Trong Vo Hat De', 'Khoa hoc', 'NXB Tre'),
('S0011', 'Luoc Su Thoi Gian',      'Khoa hoc', 'NXB Tre'),

('S0012', 'Dac Nhan Tam',           'Ky nang',  'NXB Tong Hop'),
('S0013', 'Nha Gia Kim',            'Ky nang',  'NXB Van Hoc');

-- 3. Bảng PHIEUTHUE (15 phiếu, trải đều từ 2006 đến 2008, tất cả <= 10 ngày)
INSERT INTO PHIEUTHUE (MaPT, MaDG, NgayThue, NgayTra, SoSachThue) VALUES
('PT001', 'DG001', '20070301', '20070308', 0),
('PT002', 'DG001', '20070610', '20070615', 0),
('PT003', 'DG001', '20080201', '20080209', 0),
('PT004', 'DG002', '20070512', '20070520', 0),
('PT005', 'DG003', '20061101', '20061107', 0),
('PT006', 'DG003', '20080410', '20080418', 0),
('PT007', 'DG003', '20080701', '20080705', 0),
('PT008', 'DG004', '20070805', '20070812', 0),
('PT009', 'DG004', '20080115', '20080122', 0),
('PT010', 'DG005', '20071228', '20080104', 0), -- Thuê cuối 2007, trả đầu 2008
('PT011', 'DG006', '20070901', '20070906', 0),
('PT012', 'DG006', '20080501', '20080510', 0),
('PT013', 'DG007', '20070415', '20070422', 0),
('PT014', 'DG007', '20080901', '20080907', 0),
('PT015', 'DG002', '20081001', '20081005', 0);

-- 4. Bảng CHITIET_PT (26 lượt thuê sách)
INSERT INTO CHITIET_PT (MaPT, MaSach) VALUES
-- DG001: 4 thể loại (Tin hoc, Kinh te, Van hoc, Khoa hoc), thuê Tin hoc 2 lần năm 2007
('PT001', 'S0001'), ('PT001', 'S0004'),
('PT002', 'S0001'), ('PT002', 'S0007'),
('PT003', 'S0010'),

-- DG002: 3 thể loại (Tin hoc, Kinh te, Ky nang), có thuê Tin hoc năm 2007
('PT004', 'S0002'), ('PT004', 'S0005'),
('PT015', 'S0012'),

-- DG003 (BẪY): Thuê tận 7 lượt sách nhưng chỉ có 2 thể loại (Tin hoc, Kinh te) và đều ngoài năm 2007
('PT005', 'S0001'), ('PT005', 'S0002'), ('PT005', 'S0004'),
('PT006', 'S0003'), ('PT006', 'S0005'),
('PT007', 'S0004'), ('PT007', 'S0006'),

-- DG004: 4 thể loại (Kinh te, Van hoc, Khoa hoc, Ky nang) -> đồng hạng nhất với DG001; năm 2007 không thuê Tin hoc
('PT008', 'S0005'), ('PT008', 'S0007'),
('PT009', 'S0010'), ('PT009', 'S0012'),

-- DG005: 2 thể loại, thuê Tin hoc ngày 28/12/2007 (trả 04/01/2008)
('PT010', 'S0001'), ('PT010', 'S0008'),

-- DG006: 3 thể loại, năm 2007 không thuê Tin hoc
('PT011', 'S0007'), ('PT011', 'S0011'),
('PT012', 'S0013'),

-- DG007: 2 thể loại, năm 2007 thuê Ky nang, sang 2008 mới thuê Tin hoc
('PT013', 'S0012'),
('PT014', 'S0002');
GO

-- Kiểm tra nhanh cột SoSachThue đã tự nhảy chuẩn chưa
SELECT MaPT, MaDG, NgayThue, SoSachThue FROM PHIEUTHUE;


--3.1
SELECT DISTINCT 
	D.MaDG, D.HoTen
FROM 
	DOCGIA D
	INNER JOIN PHIEUTHUE P ON D.MaDG = P.MaDG
	INNER JOIN CHITIET_PT C ON P.MaPT = C.MaPT
	INNER JOIN SACH S ON C.MaSach = S.MaSach
WHERE (S.TheLoai = N'Tin hoc')
	AND (year(P.NgayThue) = 2007);
GO	


--3.2
SELECT DISTINCT 
	D.MaDG, D.HoTen
FROM 
	DOCGIA D
	INNER JOIN PHIEUTHUE P ON D.MaDG = P.MaDG
	INNER JOIN CHITIET_PT C ON P.MaPT = C.MaPT
	INNER JOIN SACH S ON C.MaSach = S.MaSach
GROUP BY
	D.MaDG, D.HoTen
HAVING COUNT (DISTINCT S.TheLoai) >= ALL (
	SELECT 
		COUNT(DISTINCT S2.THELOAI)
	FROM 
		DOCGIA D2
		INNER JOIN PHIEUTHUE P2 ON D2.MaDG = P2.MaDG
		INNER JOIN CHITIET_PT C2 ON P2.MaPT = C2.MaPT
		INNER JOIN SACH S2 ON C2.MaSach = S2.MaSach
	GROUP BY D2.MaDG
)

--3.3
SELECT
	S.TenSach, 
	S.TheLoai
FROM
	SACH S
	INNER JOIN CHITIET_PT C ON S.MaSach = C.MaSach
GROUP BY
	S.MaSach, TenSach, S.TheLoai
HAVING 
	COUNT(C.MaPT) >= ALL (
		SELECT 
			COUNT(C2.MaPT)
		FROM
			SACH S2
			INNER JOIN CHITIET_PT C2 ON S2.MaSach = C2.MaSach
		WHERE S2.TheLoai = S.TheLoai
		GROUP BY S2.MaSach
	)
GO