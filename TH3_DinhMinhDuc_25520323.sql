/*
	Tên : Đinh Minh Đức
	MSSV : 25520323
*/

--BUOI THUC HANH 1 :

--I. CSDL QUAN LY BAN HANG : 

-- CAU 1 : 

CREATE DATABASE QuanLyBanHang;

USE QuanLyBanHang;

CREATE TABLE KHACHHANG
(
	MAKH char(4) PRIMARY KEY, 
	HOTEN varchar(40),
	DIACHI varchar(50),
	SODT varchar(20),
	NGSINH smalldatetime,
	NGDK smalldatetime,
	DOANHSO money
)

CREATE TABLE NHANVIEN
(
	MANV char(4) PRIMARY KEY, 
	HOTEN varchar(20),
	SODT varchar(20),
	NGVL smalldatetime
)

CREATE TABLE SANPHAM
( 
	MASP char(4) PRIMARY KEY, 
	TENSP varchar(20),
	DVT varchar(20),
	NUOCSX varchar(40),
	GIA money
)

CREATE TABLE HOADON
( 
	SOHD int PRIMARY KEY,
	NGHD smalldatetime, 
	MAKH char(4),
	MANV char(4),
	TRIGIA money	
)

ALTER TABLE 
	HOADON
ADD CONSTRAINT 
	FK_HOADON_KH
FOREIGN KEY (MAKH) REFERENCES KHACHHANG(MAKH);

ALTER TABLE 
	HOADON
ADD CONSTRAINT 
	FK_HOADON_NV
FOREIGN KEY (MANV) REFERENCES NHANVIEN(MANV);

CREATE TABLE CTHD 
( 
	SOHD int, 
	MASP char(4)
)

ALTER TABLE 
	CTHD
ADD 
	SL int;

ALTER TABLE 
	CTHD
ADD CONSTRAINT 
	FK_CTHD_SP
FOREIGN KEY (MASP) REFERENCES SANPHAM(MASP);

ALTER TABLE 
	CTHD
ADD CONSTRAINT 
	FK_HOADON_SOHD
FOREIGN KEY (SOHD) REFERENCES HOADON(SOHD);

--CAU 2 : 
ALTER TABLE 
	SANPHAM 
ADD 
	GHICHU varchar(20);

--CAU 3 : 
ALTER TABLE 
	KHACHHANG
ADD 
	LOAIKH tinyint;

--CAU 4 : 
ALTER TABLE 
	SANPHAM 
ALTER COLUMN 
	GHICHU varchar(100);

--CAU 5 :
ALTER TABLE 
	SANPHAM 
DROP COLUMN
	GHICHU;

--CAU 6 : 
ALTER TABLE 
	KHACHHANG
ALTER COLUMN
	LOAIKH varchar(20);

--CAU 7 :
ALTER TABLE 
	SANPHAM 
ADD CONSTRAINT
	CK_DVT
CHECK (DVT IN ('cay', 'hop', 'cai', 'quyen', 'chuc'));

--CAU 8 : 
ALTER TABLE 
	SANPHAM 
ADD CONSTRAINT 
	CK_GIA
	CHECK(GIA >= 500) ;

--CAU 9 : 
ALTER TABLE 
	HOADON
ADD CONSTRAINT 
	CK_TRIGIA
	CHECK(TRIGIA >= 500) ;

ALTER TABLE 
	CTHD 
ADD CONSTRAINT
	CK_SL
	CHECK(SL > 0);

--CAU 10 : 
ALTER TABLE 
	KHACHHANG
ADD CONSTRAINT 
	CK_NGSINH_NGDK
	CHECK (NGDK > NGSINH);

--II. CSDL QUAN LY GIAO VU
CREATE DATABASE QuanLyGiaoVu;

USE QuanLyGiaoVu;

CREATE TABLE KHOA
(
	MAKHOA varchar(4) PRIMARY KEY, 
	TENKHOA	varchar(40) NOT NULL, 
	NGTLAP smalldatetime NOT NULL,
	TRGKHOA char(4)
)

CREATE TABLE MONHOC 
(
	MAMH varchar(10) PRIMARY KEY, 
	TENMH varchar(40) NOT NULL, 
	TCTL tinyint, 
	TCTH tinyint, 
	MAKHOA varchar(4),

	FOREIGN KEY (MAKHOA) REFERENCES KHOA(MAKHOA)
)

CREATE TABLE DIEUKIEN
(
	MAMH varchar(10), 
	MAMH_TRUOC varchar(10),

	PRIMARY KEY(MAMH, MAMH_TRUOC), 

	FOREIGN KEY (MAMH) REFERENCES MONHOC(MAMH), 
	FOREIGN KEY (MAMH_TRUOC) REFERENCES MONHOC(MAMH)
)

CREATE TABLE GIAOVIEN
(
	MAGV char(4) PRIMARY KEY, 
	HOTEN varchar(40) NOT NULL, 
	HOCVI varchar(10),
	HOCHAM varchar(10), 
	GIOITINH varchar(3), 
	NGSINH smalldatetime,
	NGVL smalldatetime, 
	HESO numeric(4,2),
	MUCLUONG money,
	MAKHOA varchar(4),

	FOREIGN KEY (MAKHOA) REFERENCES KHOA(MAKHOA)
)

CREATE TABLE LOP 
(
	MALOP char(3) PRIMARY KEY, 
	TENLOP varchar(40), 
	TRGLOP char(5), 
	SISO tinyint, 
	MAGVCN char(4), 

	FOREIGN KEY (MAGVCN) REFERENCES GIAOVIEN(MAGV)
)

CREATE TABLE HOCVIEN
(
	MAHV char(5) PRIMARY KEY,
	HO varchar(40),
	TEN varchar(10),
	NGSINH smalldatetime,
	GIOITINH varchar(3),
	NOISINH varchar(40), 
	MALOP char(3), 

	FOREIGN KEY (MALOP) REFERENCES LOP(MALOP)
)

ALTER TABLE 
	LOP
ADD CONSTRAINT 
	FK_TRGLOP
	FOREIGN KEY (TRGLOP) REFERENCES HOCVIEN(MAHV);

CREATE TABLE GIANGDAY
(
	MALOP char(3), 
	MAMH varchar(10),
	MAGV char(4), 
	HOCKY tinyint, 
	NAM smallint, 
	TUNGAY smalldatetime, 
	DENNGAY smalldatetime, 

	PRIMARY KEY (MALOP, MAMH), 

	FOREIGN KEY (MAGV) REFERENCES GIAOVIEN(MAGV), 
	FOREIGN KEY (MAMH) REFERENCES MONHOC(MAMH),
	FOREIGN KEY (MALOP) REFERENCES LOP(MALOP)
)

CREATE TABLE KETQUATHI 
(
	MAHV char(5), 
	MAMH varchar(10), 
	LANTHI tinyint NOT NULL,
	NGTHI smalldatetime, 
	DIEM numeric(4,2), 
	KQUA varchar(10), 

	PRIMARY KEY (MAHV, MAMH, LANTHI),

	FOREIGN KEY (MAHV) REFERENCES HOCVIEN(MAHV), 
	FOREIGN KEY (MAMH) REFERENCES MONHOC(MAMH), 
)

ALTER TABLE 
	HOCVIEN
ADD 
	GHICHU varchar(40), 
	DIEMTB numeric(4,2),
	XEPLOAI varchar(10);

-- CAU 3 : 
ALTER TABLE 
	GIAOVIEN 
ADD CONSTRAINT 
	CK_GIOITINH
	CHECK(GIOITINH IN ('Nam', 'Nu'));

ALTER TABLE 
	HOCVIEN
ADD CONSTRAINT
	HV_CK_GIOITINH
	CHECK(GIOITINH IN ('Nam', 'Nu'));

-- CAU 4 :
ALTER TABLE 
	KETQUATHI
ADD CONSTRAINT 
	CK_DIEM
	CHECK(DIEM <= 10 AND DIEM >=0)

-- CAU 5 : 
ALTER TABLE 
	KETQUATHI
DROP COLUMN 
	KQUA;

ALTER TABLE 
	KETQUATHI
ADD KQUA AS 
	CASE 
		WHEN DIEM >= 5 THEN 'Dat'
		ELSE 'Khong dat'
	END;

-- CAU 6 :
ALTER TABLE 
	KETQUATHI
ADD CONSTRAINT 
	CK_LANTHI
	CHECK(LANTHI <= 3 AND LANTHI >=0);

-- CAU 7 :
ALTER TABLE
	GIANGDAY
ADD CONSTRAINT 
	CK_HOCKY
	CHECK(HOCKY IN (1, 2, 3));

-- CAU 8 : 
ALTER TABLE 
	GIAOVIEN 
ADD CONSTRAINT
	CK_HOCVI
	CHECK(HOCVI IN ('CN', 'KS', 'Ths', 'TS', 'PTS'));


-- THỰC HÀNH 2

SET DATEFORMAT dmy;

-- Bài tập 1

USE QuanLyBanHang;

ALTER TABLE NHANVIEN ALTER COLUMN HOTEN varchar(40);

INSERT INTO KHACHHANG (MAKH, HOTEN, DIACHI, SODT, NGSINH, DOANHSO, NGDK) VALUES
('KH01', 'Nguyen Van A', '731 Tran Hung Dao, Q5, TpHCM', '08823451', '22/10/1960', 13060000, '22/07/2006'),
('KH02', 'Tran Ngoc Han', '23/5 Nguyen Trai, Q5, TpHCM', '0908256478', '3/4/1974', 280000, '30/07/2006'),
('KH03', 'Tran Ngoc Linh', '45 Nguyen Canh Chan, Q1, TpHCM', '0938776266', '12/6/1980', 3860000, '05/08/2006'),
('KH04', 'Tran Minh Long', '50/34 Le Dai Hanh, Q10, TpHCM', '0917325476', '9/3/1965', 250000, '02/10/2006'),
('KH05', 'Le Nhat Minh', '34 Truong Dinh, Q3, TpHCM', '08246108', '10/3/1950', 21000, '28/10/2006'),
('KH06', 'Le Hoai Thuong', '227 Nguyen Van Cu, Q5, TpHCM', '08631738', '31/12/1981', 915000, '24/11/2006'),
('KH07', 'Nguyen Van Tam', '32/3 Tran Binh Trong, Q5, TpHCM', '0916783565', '6/4/1971', 12500, '01/12/2006'),
('KH08', 'Phan Thi Thanh', '45/2 An Duong Vuong, Q5, TpHCM', '0938435756', '10/1/1971', 365000, '13/12/2006'),
('KH09', 'Le Ha Vinh', '873 Le Hong Phong, Q5, TpHCM', '08654763', '3/9/1979', 70000, '14/01/2007'),
('KH10', 'Ha Duy Lap', '34/34B Nguyen Trai, Q1, TpHCM', '08768904', '2/5/1983', 67500, '16/01/2007');


INSERT INTO NHANVIEN (MANV, HOTEN, SODT, NGVL) VALUES
('NV01', 'Nguyen Nhu Nhut', '0927345678', '13/4/2006'),
('NV02', 'Le Thi Phi Yen', '0987567390', '21/4/2006'),
('NV03', 'Nguyen Van B', '0997047382', '27/4/2006'),
('NV04', 'Ngo Thanh Tuan', '0913758498', '24/6/2006'),
('NV05', 'Nguyen Thi Truc Thanh', '0918590387', '20/7/2006');

INSERT INTO SANPHAM (MASP, TENSP, DVT, NUOCSX, GIA) VALUES
('BC01', 'But chi', 'cay', 'Singapore', 3000),
('BC02', 'But chi', 'cay', 'Singapore', 5000),
('BC03', 'But chi', 'cay', 'Viet Nam', 3500),
('BC04', 'But chi', 'hop', 'Viet Nam', 30000),
('BB01', 'But bi', 'cay', 'Viet Nam', 5000),
('BB02', 'But bi', 'cay', 'Trung Quoc', 7000),
('BB03', 'But bi', 'hop', 'Thai Lan', 100000),
('TV01', 'Tap 100 giay mong', 'quyen', 'Trung Quoc', 2500),
('TV02', 'Tap 200 giay mong', 'quyen', 'Trung Quoc', 4500),
('TV03', 'Tap 100 giay tot', 'quyen', 'Viet Nam', 3000),
('TV04', 'Tap 200 giay tot', 'quyen', 'Viet Nam', 5500),
('TV05', 'Tap 100 trang', 'chuc', 'Viet Nam', 23000),
('TV06', 'Tap 200 trang', 'chuc', 'Viet Nam', 53000),
('TV07', 'Tap 100 trang', 'chuc', 'Trung Quoc', 34000),
('ST01', 'So tay 500 trang', 'quyen', 'Trung Quoc', 40000),
('ST02', 'So tay loai 1', 'quyen', 'Viet Nam', 55000),
('ST03', 'So tay loai 2', 'quyen', 'Viet Nam', 51000),
('ST04', 'So tay', 'quyen', 'Thai Lan', 55000),
('ST05', 'So tay mong', 'quyen', 'Thai Lan', 20000),
('ST06', 'Phan viet bang', 'hop', 'Viet Nam', 5000),
('ST07', 'Phan khong bui', 'hop', 'Viet Nam', 7000),
('ST08', 'Bong bang', 'cai', 'Viet Nam', 1000),
('ST09', 'But long', 'cay', 'Viet Nam', 5000),
('ST10', 'But long', 'cay', 'Trung Quoc', 7000);

INSERT INTO HOADON (SOHD, NGHD, MAKH, MANV, TRIGIA) VALUES
(1001, '23/07/2006', 'KH01', 'NV01', 320000),
(1002, '12/08/2006', 'KH01', 'NV02', 840000),
(1003, '23/08/2006', 'KH02', 'NV01', 100000),
(1004, '01/09/2006', 'KH02', 'NV01', 180000),
(1005, '20/10/2006', 'KH01', 'NV02', 3800000),
(1006, '16/10/2006', 'KH01', 'NV03', 2430000),
(1007, '28/10/2006', 'KH03', 'NV03', 510000),
(1008, '28/10/2006', 'KH01', 'NV03', 440000),
(1009, '28/10/2006', 'KH03', 'NV04', 200000),
(1010, '01/11/2006', 'KH01', 'NV01', 5200000),
(1011, '04/11/2006', 'KH04', 'NV03', 250000),
(1012, '30/11/2006', 'KH05', 'NV03', 21000),
(1013, '12/12/2006', 'KH06', 'NV01', 5000),
(1014, '31/12/2006', 'KH03', 'NV02', 3150000),
(1015, '01/01/2007', 'KH06', 'NV01', 910000),
(1016, '01/01/2007', 'KH07', 'NV02', 12500),
(1017, '02/01/2007', 'KH08', 'NV03', 35000),
(1018, '13/01/2007', 'KH08', 'NV03', 330000),
(1019, '13/01/2007', 'KH01', 'NV03', 30000),
(1020, '14/01/2007', 'KH09', 'NV04', 70000),
(1021, '16/01/2007', 'KH10', 'NV03', 67500),
(1022, '16/01/2007', NULL, 'NV03', 7000),
(1023, '17/01/2007', NULL, 'NV01', 330000);

INSERT INTO CTHD (SOHD, MASP, SL) VALUES
(1001, 'TV02', 10), (1001, 'ST01', 5), (1001, 'BC01', 5), (1001, 'BC02', 10), (1001, 'ST08', 10),
(1002, 'BC04', 20), (1002, 'BB01', 20), (1002, 'BB02', 20),
(1003, 'BB03', 10),
(1004, 'TV01', 20), (1004, 'TV02', 10), (1004, 'TV03', 10), (1004, 'TV04', 10),
(1005, 'TV05', 50), (1005, 'TV06', 50),
(1006, 'TV07', 20), (1006, 'ST01', 30), (1006, 'ST02', 10),
(1007, 'ST03', 10),
(1008, 'ST04', 8),   
(1009, 'ST05', 10),
(1010, 'TV07', 50), (1010, 'ST07', 50), (1010, 'ST08', 100), (1010, 'ST04', 50), (1010, 'TV03', 100),
(1011, 'ST06', 50),
(1012, 'ST07', 3),
(1013, 'ST08', 5),
(1014, 'BC02', 80), (1014, 'BB02', 100), (1014, 'BC04', 60), (1014, 'BB01', 50),
(1015, 'BB02', 30), (1015, 'BB03', 7),
(1016, 'TV01', 5),
(1017, 'TV02', 1), (1017, 'TV03', 1), (1017, 'TV04', 5),
(1018, 'ST04', 6),
(1019, 'ST05', 1), (1019, 'ST06', 2),
(1020, 'ST07', 10),
(1021, 'ST08', 5), (1021, 'TV01', 7), (1021, 'TV02', 10),
(1022, 'ST07', 1),
(1023, 'ST04', 6);


-- Bài tập 2

USE QuanLyGiaoVu;

INSERT INTO KHOA (MAKHOA, TENKHOA, NGTLAP, TRGKHOA) VALUES
('KHMT', 'Khoa hoc may tinh', '7/6/2005', 'GV01'),
('HTTT', 'He thong thong tin', '7/6/2005', 'GV02'),
('CNPM', 'Cong nghe phan mem', '7/6/2005', 'GV04'),
('MTT', 'Mang va truyen thong', '20/10/2005', 'GV03'),
('KTMT', 'Ky thuat may tinh', '20/12/2005', NULL);

INSERT INTO GIAOVIEN (MAGV, HOTEN, HOCVI, HOCHAM, GIOITINH, NGSINH, NGVL, HESO, MUCLUONG, MAKHOA) VALUES
('GV01', 'Ho Thanh Son', 'PTS', 'GS', 'Nam', '2/5/1950', '11/1/2004', 5.00, 2250000, 'KHMT'),
('GV02', 'Tran Tam Thanh', 'TS', 'PGS', 'Nam', '17/12/1965', '20/4/2004', 4.50, 2025000, 'HTTT'),
('GV03', 'Do Nghiem Phung', 'TS', 'GS', 'Nu', '1/8/1950', '23/9/2004', 4.00, 1800000, 'CNPM'),
('GV04', 'Tran Nam Son', 'TS', 'PGS', 'Nam', '22/2/1961', '12/1/2005', 4.50, 2025000, 'KTMT'),
('GV05', 'Mai Thanh Danh', 'ThS', 'GV', 'Nam', '12/3/1958', '12/1/2005', 3.00, 1350000, 'HTTT'),
('GV06', 'Tran Doan Hung', 'TS', 'GV', 'Nam', '11/3/1953', '12/1/2005', 4.50, 2025000, 'KHMT'),
('GV07', 'Nguyen Minh Tien', 'ThS', 'GV', 'Nam', '23/11/1971', '1/3/2005', 4.00, 1800000, 'KHMT'),
('GV08', 'Le Thi Tran', 'KS', NULL, 'Nu', '26/3/1974', '1/3/2005', 1.69, 760500, 'KHMT'),
('GV09', 'Nguyen To Lan', 'ThS', 'GV', 'Nu', '31/12/1966', '1/3/2005', 4.00, 1800000, 'HTTT'),
('GV10', 'Le Tran Anh Loan', 'KS', NULL, 'Nu', '17/7/1972', '1/3/2005', 1.86, 837000, 'CNPM'),
('GV11', 'Ho Thanh Tung', 'CN', 'GV', 'Nam', '12/1/1980', '15/5/2005', 2.67, 1201500, 'MTT'),
('GV12', 'Tran Van Anh', 'CN', NULL, 'Nu', '29/3/1981', '15/5/2005', 1.69, 760500, 'CNPM'),
('GV13', 'Nguyen Linh Dan', 'CN', NULL, 'Nu', '23/5/1980', '15/5/2005', 1.69, 760500, 'KTMT'),
('GV14', 'Truong Minh Chau', 'ThS', 'GV', 'Nu', '30/11/1976', '15/5/2005', 3.00, 1350000, 'MTT'),
('GV15', 'Le Ha Thanh', 'ThS', 'GV', 'Nam', '4/5/1978', '15/5/2005', 3.00, 1350000, 'KHMT');

INSERT INTO LOP (MALOP, TENLOP, TRGLOP, SISO, MAGVCN) VALUES
('K11', 'Lop 1 khoa 1', NULL, 11, 'GV07'),
('K12', 'Lop 2 khoa 1', NULL, 12, 'GV09'),
('K13', 'Lop 3 khoa 1', NULL, 12, 'GV14');

INSERT INTO HOCVIEN (MAHV, HO, TEN, NGSINH, GIOITINH, NOISINH, MALOP) VALUES
('K1101', 'Nguyen Van', 'A', '27/1/1986', 'Nam', 'TpHCM', 'K11'),
('K1102', 'Tran Ngoc', 'Han', '14/3/1986', 'Nu', 'Kien Giang', 'K11'),
('K1103', 'Ha Duy', 'Lap', '18/4/1986', 'Nam', 'Nghe An', 'K11'),
('K1104', 'Tran Ngoc', 'Linh', '30/3/1986', 'Nu', 'Tay Ninh', 'K11'),
('K1105', 'Tran Minh', 'Long', '27/2/1986', 'Nam', 'TpHCM', 'K11'),
('K1106', 'Le Nhat', 'Minh', '24/1/1986', 'Nam', 'TpHCM', 'K11'),
('K1107', 'Nguyen Nhu', 'Nhut', '27/1/1986', 'Nam', 'Ha Noi', 'K11'),
('K1108', 'Nguyen Manh', 'Tam', '27/2/1986', 'Nam', 'Kien Giang', 'K11'),
('K1109', 'Phan Thi Thanh', 'Tam', '27/1/1986', 'Nu', 'Vinh Long', 'K11'),
('K1110', 'Le Hoai', 'Thuong', '5/2/1986', 'Nu', 'Can Tho', 'K11'),
('K1111', 'Le Ha', 'Vinh', '25/12/1986', 'Nam', 'Vinh Long', 'K11'),
('K1201', 'Nguyen Van', 'B', '11/2/1986', 'Nam', 'TpHCM', 'K12'),
('K1202', 'Nguyen Thi Kim', 'Duyen', '18/1/1986', 'Nu', 'TpHCM', 'K12'),
('K1203', 'Tran Thi Kim', 'Duyen', '17/9/1986', 'Nu', 'TpHCM', 'K12'),
('K1204', 'Truong My', 'Hanh', '19/5/1986', 'Nu', 'Dong Nai', 'K12'),
('K1205', 'Nguyen Thanh', 'Nam', '17/4/1986', 'Nam', 'TpHCM', 'K12'),
('K1206', 'Nguyen Thi Truc', 'Thanh', '4/3/1986', 'Nu', 'Kien Giang', 'K12'),
('K1207', 'Tran Thi Bich', 'Thuy', '8/2/1986', 'Nu', 'Nghe An', 'K12'),
('K1208', 'Huynh Thi Kim', 'Trieu', '8/4/1986', 'Nu', 'Tay Ninh', 'K12'),
('K1209', 'Pham Thanh', 'Trieu', '23/2/1986', 'Nam', 'TpHCM', 'K12'),
('K1210', 'Ngo Thanh', 'Tuan', '14/2/1986', 'Nam', 'TpHCM', 'K12'),
('K1211', 'Do Thi', 'Xuan', '9/3/1986', 'Nu', 'Ha Noi', 'K12'),
('K1212', 'Le Thi Phi', 'Yen', '12/3/1986', 'Nu', 'TpHCM', 'K12'),
('K1301', 'Nguyen Thi Kim', 'Cuc', '9/6/1986', 'Nu', 'Kien Giang', 'K13'),
('K1302', 'Truong Thi My', 'Hien', '18/3/1986', 'Nu', 'Nghe An', 'K13'),
('K1303', 'Le Duc', 'Hien', '21/3/1986', 'Nam', 'Tay Ninh', 'K13'),
('K1304', 'Le Quang', 'Hien', '18/4/1986', 'Nam', 'TpHCM', 'K13'),
('K1305', 'Le Thi', 'Huong', '27/3/1986', 'Nu', 'TpHCM', 'K13'),
('K1306', 'Nguyen Thai', 'Huu', '30/3/1986', 'Nam', 'Ha Noi', 'K13'),
('K1307', 'Tran Minh', 'Man', '28/5/1986', 'Nam', 'TpHCM', 'K13'),
('K1308', 'Nguyen Hieu', 'Nghia', '8/4/1986', 'Nam', 'Kien Giang', 'K13'),
('K1309', 'Nguyen Trung', 'Nghia', '18/1/1987', 'Nam', 'Nghe An', 'K13'),
('K1310', 'Tran Thi Hong', 'Tham', '22/4/1986', 'Nu', 'Tay Ninh', 'K13'),
('K1311', 'Tran Minh', 'Thuc', '4/4/1986', 'Nam', 'TpHCM', 'K13'),
('K1312', 'Nguyen Thi Kim', 'Yen', '7/9/1986', 'Nu', 'TpHCM', 'K13');

UPDATE LOP SET TRGLOP = 'K1108' WHERE MALOP = 'K11';
UPDATE LOP SET TRGLOP = 'K1205' WHERE MALOP = 'K12';
UPDATE LOP SET TRGLOP = 'K1305' WHERE MALOP = 'K13';

INSERT INTO MONHOC (MAMH, TENMH, TCTL, TCTH, MAKHOA) VALUES
('THDC', 'Tin hoc dai cuong', 4, 1, 'KHMT'),
('CTRR', 'Cau truc roi rac', 5, 2, 'KHMT'),
('CSDL', 'Co so du lieu', 3, 1, 'HTTT'),
('CTDLGT', 'Cau truc du lieu va giai thuat', 3, 1, 'KHMT'),
('PTTKTT', 'Phan tich thiet ke thuat toan', 3, 0, 'KHMT'),
('DHMT', 'Do hoa may tinh', 3, 1, 'KHMT'),
('KTMT', 'Kien truc may tinh', 3, 0, 'KTMT'),
('TKCSDL', 'Thiet ke co so du lieu', 3, 1, 'HTTT'),
('PTTKHTTT', 'Phan tich thiet ke he thong thong tin', 4, 1, 'HTTT'),
('HDH', 'He dieu hanh', 4, 1, 'KTMT'),
('NMCNPM', 'Nhap mon cong nghe phan mem', 3, 0, 'CNPM'),
('LTCFW', 'Lap trinh C for win', 3, 1, 'CNPM'),
('LTHDT', 'Lap trinh huong doi tuong', 3, 1, 'CNPM');

INSERT INTO DIEUKIEN (MAMH, MAMH_TRUOC) VALUES
('CSDL', 'CTRR'),
('CSDL', 'CTDLGT'),
('CTDLGT', 'THDC'),
('PTTKTT', 'THDC'),
('PTTKTT', 'CTDLGT'),
('DHMT', 'THDC'),
('LTHDT', 'THDC'),
('PTTKHTTT', 'CSDL');

INSERT INTO GIANGDAY (MALOP, MAMH, MAGV, HOCKY, NAM, TUNGAY, DENNGAY) VALUES
('K11', 'THDC', 'GV07', 1, 2006, '2/1/2006', '12/5/2006'),
('K12', 'THDC', 'GV06', 1, 2006, '2/1/2006', '12/5/2006'),
('K13', 'THDC', 'GV15', 1, 2006, '2/1/2006', '12/5/2006'),
('K11', 'CTRR', 'GV02', 1, 2006, '9/1/2006', '17/5/2006'),
('K12', 'CTRR', 'GV02', 1, 2006, '9/1/2006', '17/5/2006'),
('K13', 'CTRR', 'GV08', 1, 2006, '9/1/2006', '17/5/2006'),
('K11', 'CSDL', 'GV05', 2, 2006, '1/6/2006', '15/7/2006'),
('K12', 'CSDL', 'GV09', 2, 2006, '1/6/2006', '15/7/2006'),
('K13', 'CTDLGT', 'GV15', 2, 2006, '1/6/2006', '15/7/2006'),
('K13', 'CSDL', 'GV05', 3, 2006, '1/8/2006', '15/12/2006'),
('K13', 'DHMT', 'GV07', 3, 2006, '1/8/2006', '15/12/2006'),
('K11', 'CTDLGT', 'GV15', 3, 2006, '1/8/2006', '15/12/2006'),
('K12', 'CTDLGT', 'GV15', 3, 2006, '1/8/2006', '15/12/2006'),
('K11', 'HDH', 'GV04', 1, 2007, '2/1/2007', '18/2/2007'),
('K12', 'HDH', 'GV04', 1, 2007, '2/1/2007', '20/3/2007'),
('K11', 'DHMT', 'GV07', 1, 2007, '18/2/2007', '20/3/2007');

INSERT INTO KETQUATHI (MAHV, MAMH, LANTHI, NGTHI, DIEM) VALUES
('K1101', 'CSDL', 1, '20/7/2006', 10.00),
('K1101', 'CTDLGT', 1, '28/12/2006', 9.00),
('K1101', 'THDC', 1, '20/5/2006', 9.00),
('K1101', 'CTRR', 1, '13/5/2006', 9.50),
('K1102', 'CSDL', 1, '20/7/2006', 4.00),
('K1102', 'CSDL', 2, '27/7/2006', 4.25),
('K1102', 'CSDL', 3, '10/8/2006', 4.50),
('K1102', 'CTDLGT', 1, '28/12/2006', 4.50),
('K1102', 'CTDLGT', 2, '5/1/2007', 4.00),
('K1102', 'CTDLGT', 3, '15/1/2007', 6.00),
('K1102', 'THDC', 1, '20/5/2006', 5.00),
('K1102', 'CTRR', 1, '13/5/2006', 7.00),
('K1103', 'CSDL', 1, '20/7/2006', 3.50),
('K1103', 'CSDL', 2, '27/7/2006', 8.25),
('K1103', 'CTDLGT', 1, '28/12/2006', 7.00),
('K1103', 'THDC', 1, '20/5/2006', 8.00),
('K1103', 'CTRR', 1, '13/5/2006', 6.50),
('K1104', 'CSDL', 1, '20/7/2006', 3.75),
('K1104', 'CTDLGT', 1, '28/12/2006', 4.00),
('K1104', 'THDC', 1, '20/5/2006', 4.00),
('K1104', 'CTRR', 1, '13/5/2006', 4.00),
('K1104', 'CTRR', 2, '20/5/2006', 3.50),
('K1104', 'CTRR', 3, '30/6/2006', 4.00),
('K1201', 'CSDL', 1, '20/7/2006', 6.00),
('K1201', 'CTDLGT', 1, '28/12/2006', 5.00),
('K1201', 'THDC', 1, '20/5/2006', 8.50),
('K1201', 'CTRR', 1, '13/5/2006', 9.00),
('K1202', 'CSDL', 1, '20/7/2006', 8.00),
('K1202', 'CTDLGT', 1, '28/12/2006', 4.00),
('K1202', 'CTDLGT', 2, '5/1/2007', 5.00),
('K1202', 'THDC', 1, '20/5/2006', 4.00),
('K1202', 'THDC', 2, '27/5/2006', 4.00),
('K1202', 'CTRR', 1, '13/5/2006', 3.00),
('K1202', 'CTRR', 2, '20/5/2006', 4.00),
('K1202', 'CTRR', 3, '30/6/2006', 6.25),
('K1203', 'CSDL', 1, '20/7/2006', 9.25),
('K1203', 'CTDLGT', 1, '28/12/2006', 9.50),
('K1203', 'THDC', 1, '20/5/2006', 10.00),
('K1203', 'CTRR', 1, '13/5/2006', 10.00),
('K1204', 'CSDL', 1, '20/7/2006', 8.50),
('K1204', 'CTDLGT', 1, '28/12/2006', 6.75),
('K1204', 'THDC', 1, '20/5/2006', 4.00),
('K1204', 'CTRR', 1, '13/5/2006', 6.00),
('K1301', 'CSDL', 1, '20/12/2006', 4.25),
('K1301', 'CTDLGT', 1, '25/7/2006', 8.00),
('K1301', 'THDC', 1, '20/5/2006', 7.75),
('K1301', 'CTRR', 1, '13/5/2006', 8.00),
('K1302', 'CSDL', 1, '20/12/2006', 6.75),
('K1302', 'CTDLGT', 1, '25/7/2006', 5.00),
('K1302', 'THDC', 1, '20/5/2006', 8.00),
('K1302', 'CTRR', 1, '13/5/2006', 8.50),
('K1303', 'CSDL', 1, '20/12/2006', 4.00),
('K1303', 'CTDLGT', 1, '25/7/2006', 4.50),
('K1303', 'CTDLGT', 2, '7/8/2006', 4.00),
('K1303', 'CTDLGT', 3, '15/8/2006', 4.25),
('K1303', 'THDC', 1, '20/5/2006', 4.50),
('K1303', 'CTRR', 1, '13/5/2006', 3.25),
('K1303', 'CTRR', 2, '20/5/2006', 5.00),
('K1304', 'CSDL', 1, '20/12/2006', 7.75),
('K1304', 'CTDLGT', 1, '25/7/2006', 9.75),
('K1304', 'THDC', 1, '20/5/2006', 5.50),
('K1304', 'CTRR', 1, '13/5/2006', 5.00),
('K1305', 'CSDL', 1, '20/12/2006', 9.25),
('K1305', 'CTDLGT', 1, '25/7/2006', 10.00),
('K1305', 'THDC', 1, '20/5/2006', 8.00),
('K1305', 'CTRR', 1, '13/5/2006', 10.00);

-- Bài tập 3

-- Câu 2:
USE QuanLyBanHang;
GO
SELECT * INTO SANPHAM1 FROM SANPHAM;
SELECT * INTO KHACHHANG1 FROM KHACHHANG;
GO

-- Câu 3:
UPDATE SANPHAM1
SET GIA = GIA * 1.05
WHERE NUOCSX = 'Thai Lan';

-- Câu 4:
UPDATE SANPHAM1
SET GIA = GIA * 0.95
WHERE NUOCSX = 'Trung Quoc' AND GIA <= 10000;

-- Câu 5:
UPDATE KHACHHANG1
SET LOAIKH = 'Vip'
WHERE (NGDK < '20070101' AND DOANHSO >= 10000000)
   OR (NGDK >= '20070101' AND DOANHSO >= 2000000);


-- Bài tập 4

USE QuanLyGiaoVu;

-- Câu 11:
ALTER TABLE HOCVIEN
ADD CONSTRAINT CHK_Tuoi_HocVien CHECK (YEAR(GETDATE()) - YEAR(NGSINH) >= 18);

-- Câu 12:
ALTER TABLE GIANGDAY
ADD CONSTRAINT CHK_GiangDay_Ngay CHECK (TUNGAY < DENNGAY);

-- Câu 13:
ALTER TABLE GIAOVIEN
ADD CONSTRAINT CHK_Tuoi_GiaoVien CHECK (YEAR(NGVL) - YEAR(NGSINH) >= 22);

-- Câu 14: 
ALTER TABLE MONHOC
ADD CONSTRAINT CHK_ChenhLech_TinChi CHECK (ABS(TCTL - TCTH) <= 3);

-- Bài tập 5

USE QuanLyBanHang;

-- Câu 1:
SELECT MASP, TENSP
FROM SANPHAM
WHERE NUOCSX = 'Trung Quoc';

-- Câu 2:
SELECT MASP, TENSP
FROM SANPHAM
WHERE DVT IN ('cay', 'quyen');

-- Câu 3:
SELECT MASP, TENSP
FROM SANPHAM
WHERE MASP LIKE 'B%01';

-- Câu 4:
SELECT MASP, TENSP
FROM SANPHAM
WHERE NUOCSX = 'Trung Quoc' AND GIA BETWEEN 30000 AND 40000;

-- Câu 5:
SELECT MASP, TENSP
FROM SANPHAM
WHERE NUOCSX IN ('Trung Quoc', 'Thai Lan') AND GIA BETWEEN 30000 AND 40000;

-- Câu 6:
SELECT SOHD, TRIGIA
FROM HOADON
WHERE NGHD IN ('20070101', '20070102');

-- Câu 7:
SELECT SOHD, TRIGIA
FROM HOADON
WHERE MONTH(NGHD) = 1 AND YEAR(NGHD) = 2007
ORDER BY NGHD ASC, TRIGIA DESC;

-- Câu 8:
SELECT DISTINCT KH.MAKH, KH.HOTEN
FROM KHACHHANG KH JOIN HOADON HD ON KH.MAKH = HD.MAKH
WHERE HD.NGHD = '20070101';

-- Câu 9:
SELECT HD.SOHD, HD.TRIGIA
FROM HOADON HD JOIN NHANVIEN NV ON HD.MANV = NV.MANV
WHERE NV.HOTEN = 'Nguyen Van B' AND HD.NGHD = '20061028';

-- Câu 10:
SELECT DISTINCT SP.MASP, SP.TENSP
FROM SANPHAM SP
JOIN CTHD CT ON SP.MASP = CT.MASP
JOIN HOADON HD ON CT.SOHD = HD.SOHD
JOIN KHACHHANG KH ON HD.MAKH = KH.MAKH
WHERE KH.HOTEN = 'Nguyen Van A' AND MONTH(HD.NGHD) = 10 AND YEAR(HD.NGHD) = 2006;

-- Câu 11:
SELECT DISTINCT SOHD
FROM CTHD
WHERE MASP IN ('BB01', 'BB02');


-- Bài tập 6

USE QuanLyGiaoVu;

-- Câu 1:
SELECT HV.MAHV, HV.HO + ' ' + HV.TEN AS HOTEN, HV.NGSINH, HV.MALOP
FROM HOCVIEN HV JOIN LOP L ON HV.MAHV = L.TRGLOP;

-- Câu 2:
SELECT HV.MAHV, HV.HO + ' ' + HV.TEN AS HOTEN, KQ.LANTHI, KQ.DIEM
FROM HOCVIEN HV JOIN KETQUATHI KQ ON HV.MAHV = KQ.MAHV
WHERE KQ.MAMH = 'CTRR' AND HV.MALOP = 'K12'
ORDER BY HV.TEN ASC, HV.HO ASC;

-- Câu 3:
SELECT HV.MAHV, HV.HO + ' ' + HV.TEN AS HOTEN, MH.TENMH
FROM HOCVIEN HV
JOIN KETQUATHI KQ ON HV.MAHV = KQ.MAHV
JOIN MONHOC MH ON KQ.MAMH = MH.MAMH
WHERE KQ.LANTHI = 1 AND KQ.KQUA = 'Dat';

-- Câu 4: 
SELECT HV.MAHV, HV.HO + ' ' + HV.TEN AS HOTEN
FROM HOCVIEN HV JOIN KETQUATHI KQ ON HV.MAHV = KQ.MAHV
WHERE HV.MALOP = 'K11' AND KQ.MAMH = 'CTRR' AND KQ.LANTHI = 1 AND KQ.KQUA = 'Khong dat';

-- Câu 5:
SELECT DISTINCT HV.MAHV, HV.HO + ' ' + HV.TEN AS HOTEN
FROM HOCVIEN HV JOIN KETQUATHI KQ ON HV.MAHV = KQ.MAHV
WHERE HV.MALOP LIKE 'K%' AND KQ.MAMH = 'CTRR'
EXCEPT
SELECT DISTINCT HV.MAHV, HV.HO + ' ' + HV.TEN AS HOTEN
FROM HOCVIEN HV JOIN KETQUATHI KQ ON HV.MAHV = KQ.MAHV
WHERE HV.MALOP LIKE 'K%' AND KQ.MAMH = 'CTRR' AND KQ.KQUA = 'Dat';

-- THUC HANH 3 

-- I. CSDL QuanLyBanHang

USE QuanLyBanHang;

-- Câu 13: 
SELECT SOHD
FROM CTHD
WHERE MASP = 'BB01' AND SL BETWEEN 10 AND 20
INTERSECT
SELECT SOHD
FROM CTHD
WHERE MASP = 'BB02' AND SL BETWEEN 10 AND 20;

-- Câu 17: 
SELECT SP.MASP, SP.TENSP
FROM SANPHAM SP
WHERE SP.NUOCSX = 'Trung Quoc'
  AND NOT EXISTS (
        SELECT 1
        FROM CTHD CT JOIN HOADON HD ON CT.SOHD = HD.SOHD
        WHERE CT.MASP = SP.MASP AND YEAR(HD.NGHD) = 2006
  );

-- Câu 18: 
SELECT HD.SOHD
FROM HOADON HD
WHERE YEAR(HD.NGHD) = 2006
  AND NOT EXISTS (
        SELECT 1
        FROM SANPHAM SP
        WHERE SP.NUOCSX = 'Singapore'
          AND NOT EXISTS (
                SELECT 1
                FROM CTHD CT
                WHERE CT.SOHD = HD.SOHD AND CT.MASP = SP.MASP
          )
  );


-- II. CSDL QuanLyGiaoVu

USE QuanLyGiaoVu;

-- Câu 2: 
UPDATE HOCVIEN
SET DIEMTB = (
        SELECT AVG(KQ.DIEM)
        FROM KETQUATHI KQ
        WHERE KQ.MAHV = HOCVIEN.MAHV
          AND KQ.LANTHI = (
                SELECT MAX(KQ2.LANTHI)
                FROM KETQUATHI KQ2
                WHERE KQ2.MAHV = KQ.MAHV AND KQ2.MAMH = KQ.MAMH
          )
);

-- Câu 3: 
UPDATE HOCVIEN
SET GHICHU = 'Cam thi'
WHERE MAHV IN (
        SELECT MAHV
        FROM KETQUATHI
        WHERE LANTHI = 3 AND DIEM < 5
);

-- Câu 4: 
UPDATE HOCVIEN
SET XEPLOAI = CASE
        WHEN DIEMTB >= 9   THEN 'XS'
        WHEN DIEMTB >= 8   THEN 'G'
        WHEN DIEMTB >= 6.5 THEN 'K'
        WHEN DIEMTB >= 5   THEN 'TB'
        ELSE 'Y'
    END
WHERE DIEMTB IS NOT NULL;

SELECT MAHV, HO, TEN, DIEMTB, XEPLOAI, GHICHU FROM HOCVIEN;

-- Câu 12: 
SELECT HV.MAHV, HV.HO + ' ' + HV.TEN AS HOTEN
FROM HOCVIEN HV JOIN KETQUATHI KQ ON HV.MAHV = KQ.MAHV
WHERE KQ.MAMH = 'CSDL' AND KQ.LANTHI = 1 AND KQ.KQUA = 'Khong dat'
  AND NOT EXISTS (
        SELECT 1
        FROM KETQUATHI KQ2
        WHERE KQ2.MAHV = HV.MAHV AND KQ2.MAMH = 'CSDL' AND KQ2.LANTHI > 1
  );

-- Câu 14: 
SELECT GV.MAGV, GV.HOTEN
FROM GIAOVIEN GV
WHERE NOT EXISTS (
        SELECT 1
        FROM GIANGDAY GD JOIN MONHOC MH ON GD.MAMH = MH.MAMH
        WHERE GD.MAGV = GV.MAGV AND MH.MAKHOA = GV.MAKHOA
  );

-- Câu 17: 
SELECT HV.MAHV, HV.HO + ' ' + HV.TEN AS HOTEN, KQ.DIEM
FROM HOCVIEN HV JOIN KETQUATHI KQ ON HV.MAHV = KQ.MAHV
WHERE KQ.MAMH = 'CSDL'
  AND KQ.LANTHI = (
        SELECT MAX(KQ2.LANTHI)
        FROM KETQUATHI KQ2
        WHERE KQ2.MAHV = KQ.MAHV AND KQ2.MAMH = 'CSDL'
  );

-- Câu 18: 
SELECT HV.MAHV, HV.HO + ' ' + HV.TEN AS HOTEN, MAX(KQ.DIEM) AS DIEMCAONHAT
FROM HOCVIEN HV JOIN KETQUATHI KQ ON HV.MAHV = KQ.MAHV
WHERE KQ.MAMH = 'CSDL'
GROUP BY HV.MAHV, HV.HO, HV.TEN;

-- THUC HANH 4

