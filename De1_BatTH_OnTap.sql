CREATE DATABASE Lab_XuatBanSach;
GO

USE Lab_XuatBanSach;
GO

DROP TABLE IF EXISTS TACGIA;
CREATE TABLE TACGIA (
	MaTG char(5) PRIMARY KEY, 
	HoTen varchar(20),
	DiaChi varchar(50),
	NgSinh smalldatetime,
	SoDT varchar(15)
);

DROP TABLE IF EXISTS SACH;
CREATE TABLE SACH (
	MaSach char(5) PRIMARY KEY,
	TenSach varchar(25),
	TheLoai varchar(25)
);

DROP TABLE IF EXISTS TACGIA_SACH;
CREATE TABLE TACGIA_SACH (
	MaTG char(5),
	MaSach char(5),

	PRIMARY KEY (MaTG, MaSach),
	CONSTRAINT cons_tg_sach FOREIGN KEY(MaTG) REFERENCES TACGIA(MaTG),
	CONSTRAINT cons_ma_sach FOREIGN KEY(MaSach) REFERENCES SACH(MaSach)
);

DROP TABLE IF EXISTS PHATHANH;
CREATE TABLE PHATHANH (
	MaPH char(5) PRIMARY KEY, 
	MaSach char(5) NOT NULL,
	NgayPH smalldatetime,
	SoLuong int,
	NhaXuatBan varchar(20), 

	CONSTRAINT cons_ph_ma_sach 
	FOREIGN KEY (MaSach) REFERENCES SACH(MaSach)
);
GO

CREATE OR ALTER TRIGGER nph_lonhon_ngsinh_tgia 
ON PHATHANH
AFTER INSERT, UPDATE
AS
BEGIN
	IF @@ROWCOUNT=0 RETURN;
	SET NOCOUNT ON;

	IF EXISTS (
		SELECT 
			1
		FROM ((inserted I 
		INNER JOIN TACGIA_SACH T ON T.MaSach = I.MaSach) 
		INNER JOIN TACGIA TG ON TG.MaTG = T.MaTG)
		WHERE I.NgayPH <= TG.NgSinh 
	)
	BEGIN
		ROLLBACK TRANSACTION;
		THROW 50001, N'Ngay phat hanh sach khong the nho hon ngay sinh tac gia', 1;
	END;
END;

GO
CREATE OR ALTER TRIGGER trg_TACGIA_nph_lonhon_ngsinh_tgia
ON TACGIA
AFTER UPDATE
AS
BEGIN
	IF @@ROWCOUNT = 0 RETURN;
	SET NOCOUNT ON;

	IF EXISTS (
		SELECT 
			1
		FROM ((inserted I 
		INNER JOIN TACGIA_SACH T ON T.MaTG = I.MaTG) 
		INNER JOIN PHATHANH P ON T.MaSach = P.MaSach)
		WHERE P.NgayPH <= I.NgSinh 
	)
	BEGIN
		ROLLBACK TRANSACTION;
		THROW 50002, N'Ngay phat hanh sach khong the nho hon ngay sinh tac gia', 1;
	END;
END;

GO
CREATE OR ALTER TRIGGER trg_TACGIA_SACH_nph_lonhon_ngsinh_tgia
ON TACGIA_SACH
AFTER INSERT, UPDATE
AS
BEGIN
	IF @@ROWCOUNT = 0 RETURN;
	SET NOCOUNT ON;

	IF EXISTS (
		SELECT 
			1
		FROM ((inserted I 
		INNER JOIN TACGIA T ON T.MaTG = I.MaTG) 
		INNER JOIN PHATHANH P ON I.MaSach = P.MaSach)
		WHERE P.NgayPH <= T.NgSinh 
	)
	BEGIN
		ROLLBACK TRANSACTION;
		THROW 50002, N'Ngay phat hanh sach khong the nho hon ngay sinh tac gia', 1;
	END;
END;

GO
CREATE OR ALTER TRIGGER trg_SACH_GiaoKhoa_GiaoDucPhatHanh
ON SACH
AFTER INSERT, UPDATE
AS
BEGIN
	IF @@ROWCOUNT = 0 RETURN;
	SET NOCOUNT ON;

	IF EXISTS (
		SELECT 
			1
		FROM inserted I 
		INNER JOIN PHATHANH P ON I.MaSach = P.MaSach 
		WHERE (I.TheLoai = N'Giao khoa') 
			AND (P.NhaXuatBan <> N'Giao Duc')
	)
	BEGIN
		ROLLBACK TRANSACTION;
		THROW 50003, N'Sach giao khoa phai do nha xuat ban Giao duc phat hanh', 1;
	END;
END;

GO
CREATE OR ALTER TRIGGER trg_PHATHANH_GiaoKhoa_GiaoDucPhatHanh
ON PHATHANH
AFTER INSERT, UPDATE
AS
BEGIN
	IF @@ROWCOUNT = 0 RETURN;
	SET NOCOUNT ON;

	IF EXISTS (
		SELECT 
			1
		FROM inserted I 
		INNER JOIN SACH S ON I.MaSach = S.MaSach 
		WHERE (S.TheLoai = N'Giao khoa') 
			AND (I.NhaXuatBan <> N'Giao Duc')
	)
	BEGIN
		ROLLBACK TRANSACTION;
		THROW 50003, N'Sach giao khoa phai do nha xuat ban Giao duc phat hanh', 1;
	END;
END;

USE Lab_XuatBanSach;
GO

-- 1. Bảng TACGIA
INSERT INTO TACGIA (MaTG, HoTen, DiaChi, NgSinh, SoDT) VALUES
('TG001', 'Nguyen Nhat Anh', 'TP HCM',  '19550507', '0901111111'),
('TG002', 'To Hoai',         'Ha Noi',  '19200927', '0902222222'),
('TG003', 'Tran Van Nam',    'Da Nang', '19800315', '0903333333'),
('TG004', 'Le Thi Hoa',      'Can Tho', '20000820', '0904444444');

-- 2. Bảng SACH
INSERT INTO SACH (MaSach, TenSach, TheLoai) VALUES
('S0001', 'Mat Biec',            'Van hoc'),
('S0002', 'Kinh Van Hoa',        'Thieu nhi'),
('S0003', 'De Men Phieu Luu Ky', 'Van hoc'),
('S0004', 'Toan 12',             'Giao khoa'),
('S0005', 'Vat Ly Vui',          'Khoa hoc'),
('S0006', 'Kinh Te Vi Mo',       'Kinh te');

-- 3. Bảng TACGIA_SACH
INSERT INTO TACGIA_SACH (MaTG, MaSach) VALUES
('TG001', 'S0001'),
('TG001', 'S0002'),
('TG002', 'S0003'),
('TG003', 'S0004'),
('TG003', 'S0005'),
('TG004', 'S0006');

-- 4. Bảng PHATHANH
INSERT INTO PHATHANH (MaPH, MaSach, NgayPH, SoLuong, NhaXuatBan) VALUES
-- NXB Tre: 3 thể loại (Van hoc, Thieu nhi, Kinh te) | TG001: 3 lần, TG002: 1 lần, TG004: 1 lần
('PH001', 'S0001', '20100110', 5000, 'Tre'),
('PH002', 'S0001', '20150620', 3000, 'Tre'),
('PH003', 'S0002', '20120315', 4000, 'Tre'),
('PH004', 'S0003', '19950501', 2000, 'Tre'),
('PH005', 'S0006', '20200901', 1500, 'Tre'),

-- NXB Giao Duc: 3 thể loại (Giao khoa, Khoa hoc, Kinh te) | TG003: 2 lần, TG004: 2 lần (đồng hạng)
('PH006', 'S0004', '20180801', 10000, 'Giao Duc'),
('PH007', 'S0005', '20190910', 2000,  'Giao Duc'),
('PH008', 'S0006', '20210412', 1000,  'Giao Duc'),
('PH009', 'S0006', '20220515', 1200,  'Giao Duc'),

-- NXB Kim Dong: 2 thể loại (Thieu nhi, Van hoc) | TG001: 2 lần, TG002: 1 lần
('PH010', 'S0002', '20160701', 6000, 'Kim Dong'),
('PH011', 'S0002', '20170701', 5000, 'Kim Dong'),
('PH012', 'S0003', '20140202', 3000, 'Kim Dong');
GO

-- TEST 1 (Trigger 1 - PHATHANH INSERT): S0006 của TG004 (sinh năm 2000), phát hành năm 1999
-- Kỳ vọng: Báo lỗi 50001
INSERT INTO PHATHANH VALUES ('PH099', 'S0006', '19990101', 500, 'Tre');

-- TEST 2 (Trigger 2 - TACGIA UPDATE): Đổi ngày sinh TG001 lên năm 2015 (sau đợt PH001 năm 2010)
-- Kỳ vọng: Báo lỗi 50002
UPDATE TACGIA SET NgSinh = '20150101' WHERE MaTG = 'TG001';

-- TEST 3 (Trigger 3 - TACGIA_SACH INSERT): Gán TG004 (sinh năm 2000) vào S0003 (đã phát hành năm 1995)
-- Kỳ vọng: Báo lỗi 50002
INSERT INTO TACGIA_SACH VALUES ('TG004', 'S0003');

-- TEST 4 (Trigger 4 - SACH UPDATE): Đổi S0001 (đang do NXB Tre phát hành) sang thể loại Giao khoa
-- Kỳ vọng: Báo lỗi 50003
UPDATE SACH SET TheLoai = 'Giao khoa' WHERE MaSach = 'S0001';

-- TEST 5 (Trigger 5 - PHATHANH INSERT): Cho NXB Tre phát hành sách Giao khoa S0004
-- Kỳ vọng: Báo lỗi 50003
INSERT INTO PHATHANH VALUES ('PH098', 'S0004', '20230101', 1000, 'Tre');

GO
SELECT DISTINCT
	T.MaTG, HoTen, SoDT
FROM TACGIA T
INNER JOIN TACGIA_SACH TG ON T.MaTG = TG.MaTG
INNER JOIN 
(	
	SELECT 
		S.MaSach
	FROM PHATHANH P
	INNER JOIN SACH S ON P.MaSach = S.MaSach
	WHERE (S.TheLoai = N'Van hoc') 
		AND (P.NhaXuatBan = N'Tre')
) DS ON TG.MaSach = DS.MaSach


GO

SELECT 
	NhaXuatBan
FROM PHATHANH P2
INNER JOIN SACH S2 ON P2.MaSach = S2.MaSach
GROUP BY P2.NhaXuatban
HAVING (COUNT (DISTINCT S2.TheLoai)) >= ALL(
	SELECT 
		COUNT (DISTINCT TheLoai)
	FROM SACH S
	INNER JOIN PHATHANH P ON S.MaSach = P.MaSach
	GROUP BY P.NhaXuatBan
) 

SELECT DISTINCT
	T.MaTG, T.HoTen, P.NhaXuatBan
FROM TACGIA T
INNER JOIN TACGIA_SACH TG ON T.MaTG = TG.MaTG
INNER JOIN PHATHANH P ON TG.MaSach = P.MaSach
GROUP BY T.MaTG, T.HoTen, P.NhaXuatBan
HAVING COUNT(P.MaPH) >= ALL (
	SELECT 
		COUNT(P2.MaPH)
	FROM TACGIA T2
	INNER JOIN TACGIA_SACH TG2 ON T2.MaTG = TG2.MaTG
	INNER JOIN PHATHANH P2 ON TG2.MaSach = P2.MaSach
	WHERE P.NhaXuatBan = P2.NhaXuatBan
	GROUP BY T2.MaTG
)