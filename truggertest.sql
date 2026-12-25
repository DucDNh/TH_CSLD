CREATE DATABASE Lab_Voucher;
GO
USE Lab_Voucher;
GO

-- Bảng 1: Danh sách mã giảm giá
CREATE TABLE MaGiamGia (
    MaCode VARCHAR(20) PRIMARY KEY,
    DonToiThieu INT NOT NULL,     -- Giá trị đơn tối thiểu để được dùng mã (VNĐ)
    NgayHetHan DATE NOT NULL      -- Hạn cuối sử dụng mã
);

-- Bảng 2: Danh sách đơn hàng
CREATE TABLE DonHang (
    MaDH VARCHAR(10) PRIMARY KEY,
    MaCode VARCHAR(20) NOT NULL FOREIGN KEY REFERENCES MaGiamGia(MaCode),
    TongTien INT NOT NULL,
    NgayDat DATE NOT NULL
);

-- Nạp sẵn 2 mã giảm giá mẫu
INSERT INTO MaGiamGia (MaCode, DonToiThieu, NgayHetHan) VALUES
('GIAM50K', 200000, '2026-12-31'), -- Đơn từ 200k trở lên, hạn đến hết năm 2026
('SALE_CU', 100000, '2025-05-01'); -- Mã đã hết hạn từ tháng 5/2025
GO

CREATE OR ALTER TRIGGER trg_DonHang_KiemTraVoucher
ON DonHang 
AFTER INSERT, UPDATE 
AS
BEGIN 
    IF @@ROWCOUNT = 0 RETURN;
    SET NOCOUNT ON;

    IF EXISTS ( 
        SELECT 
            1
        FROM INSERTED I
        INNER JOIN MaGiamGia M ON I.MaCode = M.MaCode
        WHERE (I.TongTien < M.DonToiThieu) 
            OR (I.NgayDat > M.NgayHetHan)
    )
    BEGIN
        ROLLBACK TRANSACTION;
        THROW 50005, N'Không thể áp dụng mã: Đơn chưa đủ giá trị tối thiểu hoặc mã đã hết hạn!', 1;

    END;
END;

-- Test 1 (Hợp lệ): Dùng mã GIAM50K, đơn 250k (>= 200k), ngày đặt trong hạn
-- Kỳ vọng: Thêm thành công!
INSERT INTO DonHang (MaDH, MaCode, TongTien, NgayDat)
VALUES ('DH01', 'GIAM50K', 250000, '2026-06-15');

-- Test 2 (Lỗi thiếu tiền): Dùng mã GIAM50K nhưng đơn chỉ có 150k (< 200k)
-- Kỳ vọng: Bị chặn và hiện lỗi đỏ 50005
INSERT INTO DonHang (MaDH, MaCode, TongTien, NgayDat)
VALUES ('DH02', 'GIAM50K', 150000, '2026-06-15');

-- Test 3 (Lỗi hết hạn): Đơn 300k nhưng dùng mã SALE_CU đã hết hạn từ 2025
-- Kỳ vọng: Bị chặn và hiện lỗi đỏ 50005
INSERT INTO DonHang (MaDH, MaCode, TongTien, NgayDat)
VALUES ('DH03', 'SALE_CU', 300000, '2026-06-15');

-- Kiểm tra lại bảng DonHang: Nếu đúng, bảng chỉ có duy nhất dòng DH01
SELECT * FROM DonHang;



-- PHAN 3 :     
CREATE DATABASE Lab_DatVe;
GO
USE Lab_DatVe;
GO

-- Bảng 1: Danh sách sự kiện và số vé còn lại
CREATE TABLE SuKien (
    MaSK VARCHAR(10) PRIMARY KEY,
    TenSK NVARCHAR(100) NOT NULL,
    SoVeConLai INT NOT NULL CHECK (SoVeConLai >= 0)
);

-- Bảng 2: Đơn đặt vé
CREATE TABLE DatVe (
    MaDon VARCHAR(10) PRIMARY KEY,
    MaSK VARCHAR(10) NOT NULL FOREIGN KEY REFERENCES SuKien(MaSK),
    SoLuongVe INT NOT NULL CHECK (SoLuongVe > 0)
);

-- Nạp dữ liệu mẫu: SK01 còn 10 vé, SK02 còn 5 vé
INSERT INTO SuKien (MaSK, TenSK, SoVeConLai) VALUES
('SK01', N'Đêm nhạc Acoustic', 10),
('SK02', N'Workshop SQL Thực Chiến', 5);
GO

