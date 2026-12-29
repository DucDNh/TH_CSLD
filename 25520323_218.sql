--MSSV : 25520323
--Ho ten : Dinh Minh Duc
--Lop : IT004.R11.2
--Ma de: 218

-- =====================================================================
-- DU LIEU MAU - De thi thuc hanh CSDL "Quan ly san cho thue GPU"
-- Sinh vien chay script nay SAU KHI da tao CSDL QLThueGPU, cac bang,
-- khoa chinh, khoa ngoai, rang buoc CHECK va trigger (Cau 1, Cau 2).
-- Du lieu kiem thu (khong dau). 
-- Ngay gio viet theo dang 'YYYYMMDD hh:mm' de khong phu thuoc DATEFORMAT.
-- =====================================================================

CREATE DATABASE QLTHUEGPU;

USE QLTHUEGPU;
GO

CREATE TABLE NHACUNGCAP (
    MaNCC char(5) PRIMARY KEY,
    TenNCC varchar(50),
    LoaiNCC varchar(20),
    PhiSan float,
    NgayThamGia smalldatetime
);

CREATE TABLE MAYCHU (
    MaMay char(5) PRIMARY KEY,
    MaNCC char(5),
    ViTri varchar(30) ,
    SoKheToiDa int,
    TinhTrangMay varchar(20),
    NgayDangKy smalldatetime,
    
    FOREIGN KEY (MaNCC) REFERENCES NHACUNGCAP(MaNCC)
);

CREATE TABLE MAUGPU (
    MaMau char(5) PRIMARY KEY,
    TenMau varchar(50),
    PhanKhuc varchar(20),
    VRAM int
);

CREATE TABLE GPU (
    MaGPU char(5) PRIMARY KEY,
    MaMay char(5),
    STTKhe int,
    MaMau char(5),
    DonGiaGio money,
    TrangThai varchar(20),
    
    FOREIGN KEY (MaMay) REFERENCES MAYCHU(MaMay),
    FOREIGN KEY (MaMau) REFERENCES MAUGPU(MaMau)
);

CREATE TABLE KHACHTHUE (
    MaKT char(5) PRIMARY KEY,
    HoTen varchar(50),
    LoaiKT varchar(30),
    SoDu money,
    NgayDK smalldatetime
);

CREATE TABLE PHIENTHUE (
	MaGPU char(5),
	GioBD datetime,
	MaKT char(5),
	GioKT datetime,
	DonGiaGio money,
	ThanhTien money,
	TrangThai varchar(20),
	
    FOREIGN KEY (MaGPU) REFERENCES GPU(MaGPU),
    FOREIGN KEY (MaKT) REFERENCES KHACHTHUE(MaKT)
);


INSERT INTO NHACUNGCAP (MaNCC, TenNCC, LoaiNCC, PhiSan, NgayThamGia) VALUES
    ('NCC01', 'Cong ty TNHH Dien toan Sao Mai', 'Trung tam du lieu', 0.1, '20250315'),
    ('NCC02', 'Nguyen Minh Khoa', 'Ca nhan', 0.2, '20250801'),
    ('NCC03', 'Cong ty CP Giai phap AI Phuong Nam', 'Doanh nghiep', 0.15, '20251120'),
    ('NCC04', 'Tran Thu Ha', 'Ca nhan', 0.2, '20260610');

INSERT INTO MAUGPU (MaMau, TenMau, PhanKhuc, VRAM) VALUES
    ('MG001', 'RTX 4090', 'Gaming', 24),
    ('MG002', 'RTX 5090', 'Gaming', 32),
    ('MG003', 'A100 80GB', 'Data Center', 80),
    ('MG004', 'H100', 'Data Center', 80),
    ('MG005', 'RX 7900 XTX', 'Gaming', 24),
    ('MG006', 'MI300X', 'Data Center', 192),
    ('MG007', 'RTX 6000 Ada', 'Workstation', 48),
    ('MG008', 'Arc B580', 'Gaming', 12);

INSERT INTO KHACHTHUE (MaKT, HoTen, LoaiKT, SoDu, NgayDK) VALUES
    ('KT001', 'Le Hoang Nam', 'Ca nhan', 350000, '20250910'),
    ('KT002', 'Cong ty CP Cong nghe Ngon ngu Viet', 'Doanh nghiep', 45000000, '20251001'),
    ('KT003', 'Vien Nghien cuu Tri tue Nhan tao Anh Duong', 'Truong/Vien nghien cuu', 12000000, '20251115'),
    ('KT004', 'Pham Gia Bao', 'Ca nhan', 150000, '20260120'),
    ('KT005', 'Phong thi nghiem Thi giac May tinh Lam Hong', 'Truong/Vien nghien cuu', 8500000, '20260302'),
    ('KT006', 'Do Thuy Linh', 'Ca nhan', 0, '20261005'),
    ('KT007', 'Cong ty TNHH Do hoa Bien Xanh', 'Doanh nghiep', 5000000, '20260401'),
    ('KT008', 'Hoang Minh Duc', 'Ca nhan', 200000, '20250505');

INSERT INTO MAYCHU (MaMay, MaNCC, ViTri, SoKheToiDa, TinhTrangMay, NgayDangKy) VALUES
    ('MM001', 'NCC01', 'Singapore', 8, 'Hoat dong', '20250320'),
    ('MM002', 'NCC01', 'TP.HCM', 8, 'Hoat dong', '20250502'),
    ('MM003', 'NCC02', 'TP.HCM', 8, 'Hoat dong', '20250805'),
    ('MM004', 'NCC03', 'Ha Noi', 8, 'Hoat dong', '20251201'),
    ('MM005', 'NCC03', 'Ha Noi', 2, 'Bao tri', '20260210'),
    ('MM006', 'NCC04', 'Da Nang', 1, 'Hoat dong', '20260615'),
    ('MM007', 'NCC02', 'TP.HCM', 2, 'Hoat dong', '20260915'),
    ('MM008', 'NCC02', 'Da Nang', 4, 'Hoat dong', '20260620');

INSERT INTO GPU (MaGPU, MaMay, STTKhe, MaMau, DonGiaGio, TrangThai) VALUES
    ('GP001', 'MM001', 0, 'MG004', 60000, 'San sang'),
    ('GP002', 'MM001', 1, 'MG004', 60000, 'San sang'),
    ('GP003', 'MM001', 2, 'MG004', 60000, 'San sang'),
    ('GP004', 'MM001', 3, 'MG004', 60000, 'San sang'),
    ('GP005', 'MM001', 4, 'MG004', 60000, 'San sang'),
    ('GP006', 'MM001', 5, 'MG004', 60000, 'San sang'),
    ('GP007', 'MM001', 6, 'MG004', 60000, 'San sang'),
    ('GP008', 'MM001', 7, 'MG006', 60000, 'Bao tri'),
    ('GP009', 'MM002', 0, 'MG003', 30000, 'San sang'),
    ('GP010', 'MM002', 1, 'MG003', 30000, 'Dang cho thue'),
    ('GP011', 'MM002', 2, 'MG003', 30000, 'San sang'),
    ('GP012', 'MM002', 3, 'MG003', 30000, 'Bao tri'),
    ('GP013', 'MM003', 0, 'MG001', 10000, 'San sang'),
    ('GP014', 'MM003', 1, 'MG001', 10000, 'San sang'),
    ('GP015', 'MM003', 2, 'MG002', 18000, 'San sang'),
    ('GP016', 'MM004', 0, 'MG006', 65000, 'San sang'),
    ('GP017', 'MM004', 1, 'MG006', 65000, 'San sang'),
    ('GP018', 'MM005', 0, 'MG007', 25000, 'Bao tri'),
    ('GP019', 'MM005', 1, 'MG007', 25000, 'Ngung cung cap'),
    ('GP020', 'MM006', 0, 'MG005', 8000, 'Dang cho thue'),
    ('GP021', 'MM004', 2, 'MG004', 60000, 'San sang'),
    ('GP022', 'MM003', 3, 'MG004', 55000, 'San sang'),
    ('GP023', 'MM002', 4, 'MG004', 60000, 'San sang'),
    ('GP024', 'MM002', 5, 'MG006', 65000, 'San sang'),
    ('GP025', 'MM003', 4, 'MG006', 65000, 'San sang'),
    ('GP026', 'MM008', 0, 'MG008', 5000, 'San sang'),
    ('GP027', 'MM008', 1, 'MG005', 8000, 'San sang');

INSERT INTO PHIENTHUE (MaGPU, GioBD, MaKT, GioKT, DonGiaGio, ThanhTien, TrangThai) VALUES
    ('GP001', '20260910 08:00', 'KT002', '20260912 08:00', 60000, 2880000, 'Hoan tat'),
    ('GP001', '20260912 08:00', 'KT003', '20260913 08:00', 60000, 1440000, 'Hoan tat'),
    ('GP002', '20260910 08:00', 'KT002', '20260912 08:00', 60000, 2880000, 'Hoan tat'),
    ('GP002', '20261005 13:00', 'KT005', '20261006 19:00', 60000, 1800000, 'Hoan tat'),
    ('GP002', '20261130 23:00', 'KT005', '20261201 01:00', 60000, 120000, 'Hoan tat'),
    ('GP003', '20260910 08:00', 'KT002', '20260912 08:00', 60000, 2880000, 'Hoan tat'),
    ('GP003', '20261215 08:00', 'KT002', '20261215 10:00', 60000, 120000, 'Hoan tat'),
    ('GP004', '20260910 08:00', 'KT002', '20260912 08:00', 60000, 2880000, 'Hoan tat'),
    ('GP005', '20260910 08:00', 'KT002', '20260912 08:00', 60000, 2880000, 'Hoan tat'),
    ('GP006', '20260910 08:00', 'KT002', '20260912 08:00', 60000, 2880000, 'Hoan tat'),
    ('GP007', '20260910 08:00', 'KT002', '20260912 08:00', 60000, 2880000, 'Hoan tat'),
    ('GP008', '20260910 08:00', 'KT002', '20260912 08:00', 60000, 2880000, 'Hoan tat'),
    ('GP009', '20260720 09:00', 'KT003', '20260722 09:00', 32000, 1536000, 'Hoan tat'),
    ('GP010', '20261112 09:00', 'KT005', NULL, 30000, NULL, 'Dang chay'),
    ('GP011', '20261015 09:00', 'KT005', '20261015 14:00', 30000, 150000, 'Hoan tat'),
    ('GP013', '20251224 20:00', 'KT001', '20251224 23:00', 9000, 27000, 'Hoan tat'),
    ('GP013', '20261010 19:00', 'KT001', '20261010 21:30', 10000, 25000, 'Hoan tat'),
    ('GP014', '20260820 09:00', 'KT002', '20260820 09:42', 10000, 7000, 'Hoan tat'),
    ('GP014', '20260901 09:00', 'KT004', '20260901 10:45', 10000, 17500, 'Bi ngat'),
    ('GP015', '20260105 10:00', 'KT003', '20260105 11:00', 18000, 18000, 'Hoan tat'),
    ('GP015', '20260106 10:00', 'KT003', '20260106 11:00', 18000, 18000, 'Hoan tat'),
    ('GP015', '20260107 10:00', 'KT003', '20260107 11:00', 18000, 18000, 'Hoan tat'),
    ('GP015', '20260108 10:00', 'KT003', '20260108 11:00', 18000, 18000, 'Hoan tat'),
    ('GP015', '20260109 10:00', 'KT003', '20260109 11:00', 18000, 18000, 'Hoan tat'),
    ('GP015', '20260110 10:00', 'KT003', '20260110 11:00', 18000, 18000, 'Hoan tat'),
    ('GP015', '20260111 10:00', 'KT003', '20260111 11:00', 18000, 18000, 'Hoan tat'),
    ('GP015', '20261101 20:00', 'KT001', '20261102 02:00', 18000, 108000, 'Hoan tat'),
    ('GP016', '20260801 08:00', 'KT003', '20260817 18:30', 60000, 23670000, 'Hoan tat'),
    ('GP016', '20261020 08:00', 'KT002', '20261021 14:00', 65000, 1950000, 'Hoan tat'),
    ('GP017', '20251231 23:00', 'KT003', '20260101 01:00', 65000, 130000, 'Hoan tat'),
    ('GP017', '20261110 14:00', 'KT003', '20261111 02:00', 65000, 780000, 'Hoan tat'),
    ('GP018', '20260603 08:00', 'KT002', '20260603 18:00', 25000, 250000, 'Hoan tat'),
    ('GP020', '20260815 10:00', 'KT004', '20260815 14:00', 8000, 32000, 'Hoan tat'),
    ('GP020', '20261112 15:00', 'KT004', NULL, 8000, NULL, 'Dang chay'),
    ('GP021', '20261205 08:00', 'KT002', '20261205 10:00', 60000, 120000, 'Bi ngat'),
    ('GP022', '20261210 19:00', 'KT002', '20261210 21:00', 55000, 110000, 'Hoan tat'),
    ('GP021', '20261120 10:00', 'KT006', '20261120 11:00', 60000, 60000, 'Bi ngat'),
    ('GP013', '20261202 09:00', 'KT005', '20261202 10:30', 10000, 15000, 'Bi ngat'),
    ('GP015', '20251220 10:00', 'KT001', '20251220 12:00', 18000, 36000, 'Hoan tat'),
    ('GP023', '20260512 09:00', 'KT002', '20260512 10:00', 60000, 60000, 'Hoan tat'),
    ('GP024', '20260513 09:00', 'KT002', '20260513 10:00', 65000, 65000, 'Hoan tat'),
    ('GP025', '20260514 09:00', 'KT002', '20260514 10:00', 65000, 65000, 'Hoan tat'),
    ('GP015', '20260510 10:00', 'KT002', '20260510 10:15', 18000, 4500, 'Hoan tat'),
    ('GP015', '20260615 14:00', 'KT005', '20260615 14:15', 18000, 4500, 'Hoan tat'),
    ('GP009', '20260305 09:00', 'KT005', '20260305 10:00', 30000, 30000, 'Hoan tat'),
    ('GP017', '20260420 08:00', 'KT005', '20260420 09:00', 65000, 65000, 'Bi ngat'),
    ('GP011', '20260401 09:00', 'KT005', '20260401 10:00', 30000, 30000, 'Bi ngat'),
    ('GP011', '20260402 09:00', 'KT005', '20260402 10:00', 30000, 30000, 'Bi ngat'),
    ('GP011', '20260403 09:00', 'KT005', '20260403 10:00', 30000, 30000, 'Bi ngat'),
    ('GP011', '20260404 09:00', 'KT005', '20260404 10:00', 30000, 30000, 'Bi ngat'),
    ('GP011', '20260405 09:00', 'KT005', '20260405 10:00', 30000, 30000, 'Bi ngat'),
    ('GP011', '20260406 09:00', 'KT005', '20260406 10:00', 30000, 30000, 'Bi ngat'),
    ('GP011', '20260407 09:00', 'KT005', '20260407 10:00', 30000, 30000, 'Bi ngat'),
    ('GP004', '20260520 08:00', 'KT007', '20260520 09:00', 60000, 60000, 'Bi ngat'),
    ('GP005', '20261012 08:00', 'KT007', '20261012 10:00', 60000, 120000, 'Hoan tat'),
    ('GP026', '20260710 09:00', 'KT002', '20260710 11:00', 5000, 10000, 'Hoan tat'),
    ('GP027', '20260711 14:00', 'KT005', '20260711 17:00', 8000, 24000, 'Hoan tat'),
    ('GP011', '20250520 09:00', 'KT008', '20250520 10:00', 30000, 30000, 'Hoan tat');


--2.1
ALTER TABLE KHACHTHUE 
ADD CONSTRAINT SoDuKoAm
CHECK (SoDu >= 0) ;

--2.2
ALTER TABLE GPU
ADD CONSTRAINT TrangThaivaDonGia
CHECK ( 
	(TrangThai IN ('San sang', 'Dang cho thue', 'Bao tri', 'Ngung cung cap')) 
	AND (DonGiaGio > 0)
)

--2.3
CREATE OR ALTER TRIGGER trg_KHACHTHUE_ThoiDiemThue_NgayDK
ON KHACHTHUE
AFTER UPDATE 
AS
BEGIN
	IF @@ROWCOUNT = 0 RETURN;
	SET NOCOUNT ON;

	IF EXISTS ( 
		SELECT 
			1
		FROM 
			inserted I 
			INNER JOIN PHIENTHUE P ON I.MaKT = P.MaKT
		WHERE ( 
			(I.NgayDK < GioBD)
		)
	)
	BEGIN
		ROLLBACK TRANSACTION;
		THROW 500010, N'Thoi diem bat dau phien thue khong duoc truoc ngay dang ky tai khoan', 1;
	END;
END;

--3.1 
SELECT DISTINCT
	G.MaGPU, M.MaMay, N.TenNCC, MG.TenMau
FROM
	GPU G 
	INNER JOIN MAYCHU M ON G.MaMay = M.MaMay
	INNER JOIN NHACUNGCAP N ON M.MaNCC = N.MaNCC
	INNER JOIN MAUGPU MG ON G.MaMau = MG.MaMau
WHERE (
	(G.TrangThai = 'Dang cho thue') 
	AND (M.TinhTrangMay = 'Hoat dong')
)

--3.2
SELECT DISTINCT
	K.MaKT,
	K.HoTen,
	DS.SoPhien
FROM 
	KHACHTHUE K 
	INNER JOIN PHIENTHUE P ON K.MaKT = P.MaKT 
	INNER JOIN (SELECT 
		K2.MaKT,
		COUNT(*) SoPhien
	FROM 
		KHACHTHUE K2
		INNER JOIN PHIENTHUE P2 ON K2.MaKT = P2.MaKT
	WHERE (P2.DonGiaGio >= 50000)
	GROUP BY K2.MaKT
	) DS ON DS.MaKT = K.MaKT
WHERE (DS.SoPhien >= 2)
ORDER BY DS.SoPhien DESC

--3.3
SELECT DISTINCT
	K.MaKT,
	K.HoTen
FROM
	KHACHTHUE K 
	INNER JOIN PHIENTHUE P ON K.MaKT = P.MaKT
	INNER JOIN GPU G ON P.MaGPU = G.MaGPU
	INNER JOIN MAUGPU M ON M.MaMau = G.MaMau
WHERE (
	(M.MaMau = 'MG002')
	AND NOT EXISTS ( 
		SELECT 
			1 
		FROM 
			KHACHTHUE K2 
			INNER JOIN PHIENTHUE P2 ON K2.MaKT = P2.MaKT
			INNER JOIN GPU G2 ON P2.MaGPU = G2.MaGPU
			INNER JOIN MAUGPU M2 ON M2.MaMau = G2.MaMau
		WHERE ( 
			(M2.MaMau = 'MG006')
			AND (K2.MaKT = K.MaKT)
		)
	)
)

--3.4
SELECT 
	N.MaNCC,
	N.TenNCC,
	SUM(P.ThanhTien) TongTienChoThue
FROM --3.4
SELECT 
	N.MaNCC,
	N.TenNCC,
	SUM(P.ThanhTien) TongTienChoThue
FROM 
	PHIENTHUE P
	INNER JOIN GPU G ON G.MaGPU = P.MaGPU
	INNER JOIN MAYCHU M ON G.MaMay = M.MaMay
	INNER JOIN NHACUNGCAP N ON N.MaNCC = M.MaNCC
WHERE (  
	(month(P.GioBD) = 10)
	AND (year(P.GioBD) = 2026)
	AND (P.TrangThai = 'Hoan tat')
	AND(N.LoaiNCC IN ('Ca nhan', 'Doanh nghiep'))
)
GROUP BY N.MaNCC, N.TenNCC
HAVING SUM(P.ThanhTien) >= ALL (
	SELECT 
		SUM(P2.ThanhTien)
	FROM 
		PHIENTHUE P2
		INNER JOIN GPU G2 ON G2.MaGPU = P2.MaGPU
		INNER JOIN MAYCHU M2 ON G2.MaMay = M2.MaMay
		INNER JOIN NHACUNGCAP N2 ON N2.MaNCC = M2.MaNCC
	WHERE (  
		(month(P2.GioBD) = 10)
		AND (year(P2.GioBD) = 2026)
		AND (P2.TrangThai = 'Hoan tat')
		AND(N2.LoaiNCC IN ('Ca nhan', 'Doanh nghiep'))
	)
	GROUP BY N2.MaNCC
)
	PHIENTHUE P
	INNER JOIN GPU G ON G.MaGPU = P.MaGPU
	INNER JOIN MAYCHU M ON G.MaMay = M.MaMay
	INNER JOIN NHACUNGCAP N ON N.MaNCC = M.MaNCC
WHERE (  
	(month(P.GioBD) = 10)
	AND (year(P.GioBD) = 2026)
	AND (P.TrangThai = 'Hoan tat')
	AND(N.LoaiNCC IN ('Ca nhan', 'Doanh nghiep'))
)
GROUP BY N.MaNCC, N.TenNCC
HAVING SUM(P.ThanhTien) >= ALL (
	SELECT 
		SUM(P2.ThanhTien)
	FROM 
		PHIENTHUE P2
		INNER JOIN GPU G2 ON G2.MaGPU = P2.MaGPU
		INNER JOIN MAYCHU M2 ON G2.MaMay = M2.MaMay
		INNER JOIN NHACUNGCAP N2 ON N2.MaNCC = M2.MaNCC
	WHERE (  
		(month(P2.GioBD) = 10)
		AND (year(P2.GioBD) = 2026)
		AND (P2.TrangThai = 'Hoan tat')
		AND(N2.LoaiNCC IN ('Ca nhan', 'Doanh nghiep'))
	)
	GROUP BY N2.MaNCC
)


--3.5
SELECT DISTINCT
	K.MaKT,
	K.HoTen
FROM 
	KHACHTHUE K 
	INNER JOIN (
		SELECT 
			K2.MaKT,
			COUNT(*) SoPhien
		FROM 
			KHACHTHUE K2
			INNER JOIN PHIENTHUE P2 ON K2.MaKT = P2.MaKT
		WHERE (
			(year(P2.GioBD) = 2026)
			AND (P2.TrangThai = 'HoanTat') 
		)
		GROUP BY K2.MaKT
	) DS ON DS.MaKT = K.MaKT
WHERE (
	(DS.SoPhien >= 3)
	AND NOT EXISTS (  
		SELECT 
			1
		FROM 
			MAUGPU M 
		WHERE NOT EXISTS (
			SELECT 
				1 
			FROM 
				KHACHTHUE K3 
				INNER JOIN PHIENTHUE P3 ON K3.MaKT = P3.MaKT
				INNER JOIN GPU G3 ON P3.MaGPU = G3.MaGPU
				INNER JOIN MAUGPU M3 ON M3.MaMau = G3.MaMau
			WHERE (M3.MaMau = M.MaMau AND K3.MaKT = K.MaKT)
		)
	)
)



































