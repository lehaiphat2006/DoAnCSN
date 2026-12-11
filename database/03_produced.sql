-- ============================================================================
-- 1. NHÓM THỦ TỤC BẢNG NGUOIDUNG
-- ============================================================================
CREATE PROCEDURE NguoiDung_DS
AS
BEGIN
    SET NOCOUNT ON;
    SELECT MaNguoiDung, TenDangNhap, HoTen, SoDienThoai, Email, VaiTro, KichHoat
    FROM NguoiDung
    ORDER BY MaNguoiDung ASC;
END
GO

CREATE PROCEDURE NguoiDung_CT
    @MaNguoiDung tinyint
AS
BEGIN
    SET NOCOUNT ON;
    SELECT MaNguoiDung, TenDangNhap, HoTen, SoDienThoai, Email, VaiTro, KichHoat
    FROM NguoiDung
    WHERE MaNguoiDung = @MaNguoiDung;
END
GO

CREATE PROCEDURE NguoiDung_TheoTen
    @TenDangNhap varchar(50)
AS
BEGIN
    SET NOCOUNT ON;
    SELECT MaNguoiDung, TenDangNhap, MatKhauMaHoa, HoTen, SoDienThoai, Email, VaiTro, KichHoat
    FROM NguoiDung
    WHERE TenDangNhap = @TenDangNhap;
END
GO

CREATE PROCEDURE NguoiDung_Them
    @TenDangNhap varchar(50),
    @MatKhauMaHoa varchar(255),
    @HoTen nvarchar(100),
    @VaiTro nvarchar(30),
    @SoDienThoai varchar(15) = NULL,
    @Email varchar(100) = NULL,
    @KichHoat bit = 1
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @MaNguoiDung tinyint = 1;
    WHILE EXISTS (SELECT 1 FROM NguoiDung WHERE MaNguoiDung = @MaNguoiDung)
        SET @MaNguoiDung = @MaNguoiDung + 1;

    INSERT INTO NguoiDung (MaNguoiDung, TenDangNhap, MatKhauMaHoa, HoTen, SoDienThoai, Email, VaiTro, KichHoat)
    VALUES (@MaNguoiDung, @TenDangNhap, @MatKhauMaHoa, @HoTen, @SoDienThoai, @Email, @VaiTro, @KichHoat);

    SELECT @MaNguoiDung AS MaNguoiDung;
END
GO

CREATE PROCEDURE NguoiDung_Sua
    @MaNguoiDung tinyint,
    @TenDangNhap varchar(50),
    @HoTen nvarchar(100),
    @VaiTro nvarchar(30),
    @KichHoat bit,
    @SoDienThoai varchar(15) = NULL,
    @Email varchar(100) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE NguoiDung
    SET TenDangNhap = @TenDangNhap,
        HoTen = @HoTen,
        SoDienThoai = @SoDienThoai,
        Email = @Email,
        VaiTro = @VaiTro,
        KichHoat = @KichHoat
    WHERE MaNguoiDung = @MaNguoiDung;
END
GO

CREATE PROCEDURE NguoiDung_DoiMatKhau
    @MaNguoiDung tinyint,
    @MatKhauMaHoa varchar(255)
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE NguoiDung
    SET MatKhauMaHoa = @MatKhauMaHoa
    WHERE MaNguoiDung = @MaNguoiDung;
END
GO

CREATE PROCEDURE NguoiDung_Xoa
    @MaNguoiDung tinyint
AS
BEGIN
    SET NOCOUNT ON;
    IF EXISTS (SELECT 1 FROM DonMua WHERE MaNguoiLap = @MaNguoiDung)
    BEGIN
        RAISERROR(N'Không thể xóa: người dùng đã lập đơn mua hàng.', 16, 1);
        RETURN;
    END
    IF EXISTS (SELECT 1 FROM PhieuNhap WHERE MaNguoiNhan = @MaNguoiDung)
    BEGIN
        RAISERROR(N'Không thể xóa: người dùng đã lập phiếu nhập kho.', 16, 1);
        RETURN;
    END
    IF EXISTS (SELECT 1 FROM ThanhToan WHERE MaNguoiGhi = @MaNguoiDung)
    BEGIN
        RAISERROR(N'Không thể xóa: người dùng đã ghi nhận thanh toán.', 16, 1);
        RETURN;
    END

    DELETE FROM NguoiDung WHERE MaNguoiDung = @MaNguoiDung;
END
GO

-- ============================================================================
-- 2. NHÓM THỦ TỤC BẢNG LOAIHANG
-- ============================================================================
CREATE PROCEDURE LoaiHang_DS
AS
BEGIN
    SET NOCOUNT ON;
    SELECT * FROM LoaiHang ORDER BY MaLoaiHang ASC;
END
GO

CREATE PROCEDURE LoaiHang_CT
    @MaLoaiHang tinyint
AS
BEGIN
    SET NOCOUNT ON;
    SELECT * FROM LoaiHang WHERE MaLoaiHang = @MaLoaiHang;
END
GO

CREATE PROCEDURE LoaiHang_Them
    @TenLoaiHang nvarchar(100)
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @MaLoaiHang tinyint = 1;
    WHILE EXISTS (SELECT 1 FROM LoaiHang WHERE MaLoaiHang = @MaLoaiHang)
        SET @MaLoaiHang = @MaLoaiHang + 1;

    INSERT INTO LoaiHang (MaLoaiHang, TenLoaiHang)
    VALUES (@MaLoaiHang, @TenLoaiHang);

    SELECT @MaLoaiHang AS MaLoaiHang;
END
GO

CREATE PROCEDURE LoaiHang_Sua
    @MaLoaiHang tinyint,
    @TenLoaiHang nvarchar(100)
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE LoaiHang
    SET TenLoaiHang = @TenLoaiHang
    WHERE MaLoaiHang = @MaLoaiHang;
END
GO

CREATE PROCEDURE LoaiHang_Xoa
    @MaLoaiHang tinyint
AS
BEGIN
    SET NOCOUNT ON;
    IF EXISTS (SELECT 1 FROM SanPham WHERE MaLoaiHang = @MaLoaiHang)
    BEGIN
        RAISERROR(N'Không thể xóa: loại hàng đang có sản phẩm thuộc danh mục này.', 16, 1);
        RETURN;
    END

    DELETE FROM LoaiHang WHERE MaLoaiHang = @MaLoaiHang;
END
GO

-- ============================================================================
-- 3. NHÓM THỦ TỤC BẢNG THUONGHIEU
-- ============================================================================
CREATE PROCEDURE ThuongHieu_DS
AS
BEGIN
    SET NOCOUNT ON;
    SELECT * FROM ThuongHieu ORDER BY MaThuongHieu ASC;
END
GO

CREATE PROCEDURE ThuongHieu_CT
    @MaThuongHieu tinyint
AS
BEGIN
    SET NOCOUNT ON;
    SELECT * FROM ThuongHieu WHERE MaThuongHieu = @MaThuongHieu;
END
GO

CREATE PROCEDURE ThuongHieu_Them
    @TenThuongHieu nvarchar(100)
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @MaThuongHieu tinyint = 1;
    WHILE EXISTS (SELECT 1 FROM ThuongHieu WHERE MaThuongHieu = @MaThuongHieu)
        SET @MaThuongHieu = @MaThuongHieu + 1;

    INSERT INTO ThuongHieu (MaThuongHieu, TenThuongHieu)
    VALUES (@MaThuongHieu, @TenThuongHieu);

    SELECT @MaThuongHieu AS MaThuongHieu;
END
GO

CREATE PROCEDURE ThuongHieu_Sua
    @MaThuongHieu tinyint,
    @TenThuongHieu nvarchar(100)
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE ThuongHieu
    SET TenThuongHieu = @TenThuongHieu
    WHERE MaThuongHieu = @MaThuongHieu;
END
GO

CREATE PROCEDURE ThuongHieu_Xoa
    @MaThuongHieu tinyint
AS
BEGIN
    SET NOCOUNT ON;
    IF EXISTS (SELECT 1 FROM SanPham WHERE MaThuongHieu = @MaThuongHieu)
    BEGIN
        RAISERROR(N'Không thể xóa: thương hiệu đang được gán cho sản phẩm.', 16, 1);
        RETURN;
    END

    DELETE FROM ThuongHieu WHERE MaThuongHieu = @MaThuongHieu;
END
GO

-- ============================================================================
-- 4. NHÓM THỦ TỤC BẢNG DONVITINH
-- ============================================================================
CREATE PROCEDURE DonViTinh_DS
AS
BEGIN
    SET NOCOUNT ON;
    SELECT * FROM DonViTinh ORDER BY MaDonViTinh ASC;
END
GO

CREATE PROCEDURE DonViTinh_CT
    @MaDonViTinh tinyint
AS
BEGIN
    SET NOCOUNT ON;
    SELECT * FROM DonViTinh WHERE MaDonViTinh = @MaDonViTinh;
END
GO

CREATE PROCEDURE DonViTinh_Them
    @TenDonViTinh nvarchar(50)
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @MaDonViTinh tinyint = 1;
    WHILE EXISTS (SELECT 1 FROM DonViTinh WHERE MaDonViTinh = @MaDonViTinh)
        SET @MaDonViTinh = @MaDonViTinh + 1;

    INSERT INTO DonViTinh (MaDonViTinh, TenDonViTinh)
    VALUES (@MaDonViTinh, @TenDonViTinh);

    SELECT @MaDonViTinh AS MaDonViTinh;
END
GO

CREATE PROCEDURE DonViTinh_Sua
    @MaDonViTinh tinyint,
    @TenDonViTinh nvarchar(50)
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE DonViTinh
    SET TenDonViTinh = @TenDonViTinh
    WHERE MaDonViTinh = @MaDonViTinh;
END
GO

CREATE PROCEDURE DonViTinh_Xoa
    @MaDonViTinh tinyint
AS
BEGIN
    SET NOCOUNT ON;
    IF EXISTS (SELECT 1 FROM SanPham WHERE MaDonViTinh = @MaDonViTinh)
    BEGIN
        RAISERROR(N'Không thể xóa: đơn vị tính đang được sử dụng cho sản phẩm.', 16, 1);
        RETURN;
    END

    DELETE FROM DonViTinh WHERE MaDonViTinh = @MaDonViTinh;
END
GO

-- ============================================================================
-- 5. NHÓM THỦ TỤC BẢNG NHACUNGCAP
-- ============================================================================
CREATE PROCEDURE NhaCungCap_DS
AS
BEGIN
    SET NOCOUNT ON;
    SELECT * FROM NhaCungCap ORDER BY MaNhaCungCap ASC;
END
GO

CREATE PROCEDURE NhaCungCap_CT
    @MaNhaCungCap int
AS
BEGIN
    SET NOCOUNT ON;
    SELECT * FROM NhaCungCap WHERE MaNhaCungCap = @MaNhaCungCap;
END
GO

CREATE PROCEDURE NhaCungCap_Them
    @TenNhaCungCap nvarchar(150),
    @DiaChi nvarchar(255) = NULL,
    @SoDienThoai varchar(15) = NULL,
    @Email varchar(100) = NULL,
    @NguoiLienHe nvarchar(100) = NULL,
    @MaSoThue varchar(20) = NULL,
    @DieuKhoanThanhToan nvarchar(100) = NULL,
    @TrangThai nvarchar(30) = N'Đang hợp tác'
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @MaNhaCungCap int = 1;
    WHILE EXISTS (SELECT 1 FROM NhaCungCap WHERE MaNhaCungCap = @MaNhaCungCap)
        SET @MaNhaCungCap = @MaNhaCungCap + 1;

    INSERT INTO NhaCungCap (MaNhaCungCap, TenNhaCungCap, DiaChi, SoDienThoai, Email, NguoiLienHe, MaSoThue, DieuKhoanThanhToan, TrangThai)
    VALUES (@MaNhaCungCap, @TenNhaCungCap, @DiaChi, @SoDienThoai, @Email, @NguoiLienHe, @MaSoThue, @DieuKhoanThanhToan, @TrangThai);

    SELECT @MaNhaCungCap AS MaNhaCungCap;
END
GO

CREATE PROCEDURE NhaCungCap_Sua
    @MaNhaCungCap int,
    @TenNhaCungCap nvarchar(150),
    @DiaChi nvarchar(255) = NULL,
    @SoDienThoai varchar(15) = NULL,
    @Email varchar(100) = NULL,
    @NguoiLienHe nvarchar(100) = NULL,
    @MaSoThue varchar(20) = NULL,
    @DieuKhoanThanhToan nvarchar(100) = NULL,
    @TrangThai nvarchar(30)
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE NhaCungCap
    SET TenNhaCungCap = @TenNhaCungCap,
        DiaChi = @DiaChi,
        SoDienThoai = @SoDienThoai,
        Email = @Email,
        NguoiLienHe = @NguoiLienHe,
        MaSoThue = @MaSoThue,
        DieuKhoanThanhToan = @DieuKhoanThanhToan,
        TrangThai = @TrangThai
    WHERE MaNhaCungCap = @MaNhaCungCap;
END
GO

CREATE PROCEDURE NhaCungCap_Xoa
    @MaNhaCungCap int
AS
BEGIN
    SET NOCOUNT ON;
    IF EXISTS (SELECT 1 FROM DonMua WHERE MaNhaCungCap = @MaNhaCungCap)
    BEGIN
        RAISERROR(N'Không thể xóa: nhà cung cấp đã phát sinh đơn mua hàng. Hãy chuyển sang Ngừng hợp tác.', 16, 1);
        RETURN;
    END

    DELETE FROM NhaCungCap WHERE MaNhaCungCap = @MaNhaCungCap;
END
GO

-- ============================================================================
-- 6. NHÓM THỦ TỤC BẢNG SANPHAM
-- ============================================================================
CREATE PROCEDURE SanPham_DS
AS
BEGIN
    SET NOCOUNT ON;
    SELECT sp.*, lh.TenLoaiHang, th.TenThuongHieu, dvt.TenDonViTinh
    FROM SanPham sp
    JOIN LoaiHang lh ON lh.MaLoaiHang = sp.MaLoaiHang
    JOIN ThuongHieu th ON th.MaThuongHieu = sp.MaThuongHieu
    JOIN DonViTinh dvt ON dvt.MaDonViTinh = sp.MaDonViTinh
    ORDER BY sp.MaSanPham ASC;
END
GO

CREATE PROCEDURE SanPham_CT
    @MaSanPham int
AS
BEGIN
    SET NOCOUNT ON;
    SELECT sp.*, lh.TenLoaiHang, th.TenThuongHieu, dvt.TenDonViTinh
    FROM SanPham sp
    JOIN LoaiHang lh ON lh.MaLoaiHang = sp.MaLoaiHang
    JOIN ThuongHieu th ON th.MaThuongHieu = sp.MaThuongHieu
    JOIN DonViTinh dvt ON dvt.MaDonViTinh = sp.MaDonViTinh
    WHERE sp.MaSanPham = @MaSanPham;
END
GO

CREATE PROCEDURE SanPham_Them
    @TenSanPham nvarchar(200),
    @MaLoaiHang tinyint,
    @MaThuongHieu tinyint,
    @MaDonViTinh tinyint,
    @MoTa nvarchar(500) = NULL,
    @GiaNhapThamKhao decimal(18,2) = 0,
    @SoLuongTon int = 0,
    @MucTonToiThieu int = 0,
    @TrangThai nvarchar(30) = N'Đang kinh doanh'
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @MaSanPham int = 1;
    WHILE EXISTS (SELECT 1 FROM SanPham WHERE MaSanPham = @MaSanPham)
        SET @MaSanPham = @MaSanPham + 1;

    INSERT INTO SanPham (MaSanPham, TenSanPham, MoTa, GiaNhapThamKhao, SoLuongTon, MucTonToiThieu, TrangThai, MaLoaiHang, MaThuongHieu, MaDonViTinh)
    VALUES (@MaSanPham, @TenSanPham, @MoTa, @GiaNhapThamKhao, @SoLuongTon, @MucTonToiThieu, @TrangThai, @MaLoaiHang, @MaThuongHieu, @MaDonViTinh);

    SELECT @MaSanPham AS MaSanPham;
END
GO

CREATE PROCEDURE SanPham_Sua
    @MaSanPham int,
    @TenSanPham nvarchar(200),
    @MoTa nvarchar(500) = NULL,
    @GiaNhapThamKhao decimal(18,2),
    @SoLuongTon int,
    @MucTonToiThieu int,
    @TrangThai nvarchar(30),
    @MaLoaiHang tinyint,
    @MaThuongHieu tinyint,
    @MaDonViTinh tinyint
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE SanPham
    SET TenSanPham = @TenSanPham,
        MoTa = @MoTa,
        GiaNhapThamKhao = @GiaNhapThamKhao,
        SoLuongTon = @SoLuongTon,
        MucTonToiThieu = @MucTonToiThieu,
        TrangThai = @TrangThai,
        MaLoaiHang = @MaLoaiHang,
        MaThuongHieu = @MaThuongHieu,
        MaDonViTinh = @MaDonViTinh
    WHERE MaSanPham = @MaSanPham;
END
GO

CREATE PROCEDURE SanPham_Xoa
    @MaSanPham int
AS
BEGIN
    SET NOCOUNT ON;
    IF EXISTS (SELECT 1 FROM ChiTietDonMua WHERE MaSanPham = @MaSanPham)
    BEGIN
        RAISERROR(N'Không thể xóa: sản phẩm đã phát sinh trong đơn mua hàng. Hãy chuyển sang Ngừng kinh doanh.', 16, 1);
        RETURN;
    END

    DELETE FROM SanPham WHERE MaSanPham = @MaSanPham;
END
GO

-- ============================================================================
-- 7. NHÓM THỦ TỤC BẢNG DONMUA
-- ============================================================================
CREATE PROCEDURE DonMua_DS
AS
BEGIN
    SET NOCOUNT ON;
    SELECT dm.*, ncc.TenNhaCungCap, nd.HoTen AS TenNguoiLap
    FROM DonMua dm
    JOIN NhaCungCap ncc ON ncc.MaNhaCungCap = dm.MaNhaCungCap
    JOIN NguoiDung nd ON nd.MaNguoiDung = dm.MaNguoiLap
    ORDER BY dm.MaDonMua ASC;
END
GO

CREATE PROCEDURE DonMua_CT
    @MaDonMua int
AS
BEGIN
    SET NOCOUNT ON;
    SELECT dm.*, ncc.TenNhaCungCap, ncc.DieuKhoanThanhToan, nd.HoTen AS TenNguoiLap
    FROM DonMua dm
    JOIN NhaCungCap ncc ON ncc.MaNhaCungCap = dm.MaNhaCungCap
    JOIN NguoiDung nd ON nd.MaNguoiDung = dm.MaNguoiLap
    WHERE dm.MaDonMua = @MaDonMua;
END
GO

CREATE PROCEDURE DonMua_Them
    @NgayLap date,
    @MaNhaCungCap int,
    @MaNguoiLap tinyint,
    @NgayDuKienGiao date = NULL,
    @TrangThai nvarchar(30) = N'Nháp',
    @TongTien decimal(18,2) = 0
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @MaDonMua int = 1;
    WHILE EXISTS (SELECT 1 FROM DonMua WHERE MaDonMua = @MaDonMua)
        SET @MaDonMua = @MaDonMua + 1;

    INSERT INTO DonMua (MaDonMua, NgayLap, NgayDuKienGiao, TrangThai, TongTien, MaNhaCungCap, MaNguoiLap)
    VALUES (@MaDonMua, @NgayLap, @NgayDuKienGiao, @TrangThai, @TongTien, @MaNhaCungCap, @MaNguoiLap);

    SELECT @MaDonMua AS MaDonMua;
END
GO

CREATE PROCEDURE DonMua_Sua
    @MaDonMua int,
    @NgayLap date,
    @NgayDuKienGiao date = NULL,
    @TrangThai nvarchar(30),
    @TongTien decimal(18,2),
    @MaNhaCungCap int,
    @MaNguoiLap tinyint
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE DonMua
    SET NgayLap = @NgayLap,
        NgayDuKienGiao = @NgayDuKienGiao,
        TrangThai = @TrangThai,
        TongTien = @TongTien,
        MaNhaCungCap = @MaNhaCungCap,
        MaNguoiLap = @MaNguoiLap
    WHERE MaDonMua = @MaDonMua;
END
GO

CREATE PROCEDURE DonMua_Xoa
    @MaDonMua int
AS
BEGIN
    SET NOCOUNT ON;
    IF EXISTS (SELECT 1 FROM ChiTietDonMua WHERE MaDonMua = @MaDonMua)
    BEGIN
        RAISERROR(N'Không thể xóa: đơn mua vẫn còn dòng chi tiết sản phẩm.', 16, 1);
        RETURN;
    END
    IF EXISTS (SELECT 1 FROM PhieuNhap WHERE MaDonMua = @MaDonMua)
    BEGIN
        RAISERROR(N'Không thể xóa: đơn mua đã có phiếu nhập kho.', 16, 1);
        RETURN;
    END
    IF EXISTS (SELECT 1 FROM ThanhToan WHERE MaDonMua = @MaDonMua)
    BEGIN
        RAISERROR(N'Không thể xóa: đơn mua đã có lịch sử thanh toán.', 16, 1);
        RETURN;
    END

    DELETE FROM DonMua WHERE MaDonMua = @MaDonMua;
END
GO

-- ============================================================================
-- 8. NHÓM THỦ TỤC BẢNG CHITIETDONMUA (Tự động cập nhật TongTien của DonMua)
-- ============================================================================
CREATE PROCEDURE ChiTietDonMua_DS
AS
BEGIN
    SET NOCOUNT ON;
    SELECT ct.*, sp.TenSanPham, dvt.TenDonViTinh
    FROM ChiTietDonMua ct
    JOIN SanPham sp ON sp.MaSanPham = ct.MaSanPham
    JOIN DonViTinh dvt ON dvt.MaDonViTinh = sp.MaDonViTinh
    ORDER BY ct.MaChiTietDonMua ASC;
END
GO

CREATE PROCEDURE ChiTietDonMua_CT
    @MaChiTietDonMua int
AS
BEGIN
    SET NOCOUNT ON;
    SELECT * FROM ChiTietDonMua WHERE MaChiTietDonMua = @MaChiTietDonMua;
END
GO

CREATE PROCEDURE ChiTietDonMua_Them
    @SoLuongDat int,
    @DonGia decimal(18,2),
    @MaDonMua int,
    @MaSanPham int,
    @SoLuongDaNhan int = 0
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @MaChiTietDonMua int = 1;
    WHILE EXISTS (SELECT 1 FROM ChiTietDonMua WHERE MaChiTietDonMua = @MaChiTietDonMua)
        SET @MaChiTietDonMua = @MaChiTietDonMua + 1;

    INSERT INTO ChiTietDonMua (MaChiTietDonMua, SoLuongDat, DonGia, ThanhTien, SoLuongDaNhan, MaDonMua, MaSanPham)
    VALUES (@MaChiTietDonMua, @SoLuongDat, @DonGia, @SoLuongDat * @DonGia, @SoLuongDaNhan, @MaDonMua, @MaSanPham);

    UPDATE DonMua
    SET TongTien = ISNULL((SELECT SUM(ThanhTien) FROM ChiTietDonMua WHERE MaDonMua = @MaDonMua), 0)
    WHERE MaDonMua = @MaDonMua;

    SELECT @MaChiTietDonMua AS MaChiTietDonMua;
END
GO

CREATE PROCEDURE ChiTietDonMua_Sua
    @MaChiTietDonMua int,
    @SoLuongDat int,
    @DonGia decimal(18,2),
    @SoLuongDaNhan int,
    @MaDonMua int,
    @MaSanPham int
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE ChiTietDonMua
    SET SoLuongDat = @SoLuongDat,
        DonGia = @DonGia,
        ThanhTien = @SoLuongDat * @DonGia,
        SoLuongDaNhan = @SoLuongDaNhan,
        MaDonMua = @MaDonMua,
        MaSanPham = @MaSanPham
    WHERE MaChiTietDonMua = @MaChiTietDonMua;

    UPDATE DonMua
    SET TongTien = ISNULL((SELECT SUM(ThanhTien) FROM ChiTietDonMua WHERE MaDonMua = @MaDonMua), 0)
    WHERE MaDonMua = @MaDonMua;
END
GO

CREATE PROCEDURE ChiTietDonMua_Xoa
    @MaChiTietDonMua int
AS
BEGIN
    SET NOCOUNT ON;
    IF EXISTS (SELECT 1 FROM ChiTietPhieuNhap WHERE MaChiTietDonMua = @MaChiTietDonMua)
    BEGIN
        RAISERROR(N'Không thể xóa: dòng sản phẩm này đã được ghi nhận nhập kho.', 16, 1);
        RETURN;
    END

    DECLARE @MaDonMua int;
    SELECT @MaDonMua = MaDonMua FROM ChiTietDonMua WHERE MaChiTietDonMua = @MaChiTietDonMua;

    DELETE FROM ChiTietDonMua WHERE MaChiTietDonMua = @MaChiTietDonMua;

    IF @MaDonMua IS NOT NULL
    BEGIN
        UPDATE DonMua
        SET TongTien = ISNULL((SELECT SUM(ThanhTien) FROM ChiTietDonMua WHERE MaDonMua = @MaDonMua), 0)
        WHERE MaDonMua = @MaDonMua;
    END
END
GO

-- ============================================================================
-- 9. NHÓM THỦ TỤC BẢNG PHIEUNHAP (Bao gồm Transaction xác nhận nhập kho)
-- ============================================================================
CREATE PROCEDURE PhieuNhap_DS
AS
BEGIN
    SET NOCOUNT ON;
    SELECT pn.*, ncc.TenNhaCungCap, nd.HoTen AS TenNguoiNhan
    FROM PhieuNhap pn
    JOIN DonMua dm ON dm.MaDonMua = pn.MaDonMua
    JOIN NhaCungCap ncc ON ncc.MaNhaCungCap = dm.MaNhaCungCap
    JOIN NguoiDung nd ON nd.MaNguoiDung = pn.MaNguoiNhan
    ORDER BY pn.MaPhieuNhap ASC;
END
GO

CREATE PROCEDURE PhieuNhap_CT
    @MaPhieuNhap int
AS
BEGIN
    SET NOCOUNT ON;
    SELECT * FROM PhieuNhap WHERE MaPhieuNhap = @MaPhieuNhap;
END
GO

CREATE PROCEDURE PhieuNhap_Them
    @NgayNhan date,
    @MaDonMua int,
    @MaNguoiNhan tinyint,
    @TrangThai nvarchar(30) = N'Nháp'
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @MaPhieuNhap int = 1;
    WHILE EXISTS (SELECT 1 FROM PhieuNhap WHERE MaPhieuNhap = @MaPhieuNhap)
        SET @MaPhieuNhap = @MaPhieuNhap + 1;

    INSERT INTO PhieuNhap (MaPhieuNhap, NgayNhan, TrangThai, MaDonMua, MaNguoiNhan)
    VALUES (@MaPhieuNhap, @NgayNhan, @TrangThai, @MaDonMua, @MaNguoiNhan);

    SELECT @MaPhieuNhap AS MaPhieuNhap;
END
GO

CREATE PROCEDURE PhieuNhap_Sua
    @MaPhieuNhap int,
    @NgayNhan date,
    @TrangThai nvarchar(30),
    @MaDonMua int,
    @MaNguoiNhan tinyint
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE PhieuNhap
    SET NgayNhan = @NgayNhan,
        TrangThai = @TrangThai,
        MaDonMua = @MaDonMua,
        MaNguoiNhan = @MaNguoiNhan
    WHERE MaPhieuNhap = @MaPhieuNhap;
END
GO

CREATE PROCEDURE PhieuNhap_XacNhan
    @MaPhieuNhap int
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;
    BEGIN TRY
        BEGIN TRAN;

        DECLARE @TrangThai nvarchar(30), @MaDonMua int;
        SELECT @TrangThai = TrangThai, @MaDonMua = MaDonMua
        FROM PhieuNhap WITH (UPDLOCK, HOLDLOCK)
        WHERE MaPhieuNhap = @MaPhieuNhap;

        IF @TrangThai IS NULL
            RAISERROR(N'Không tìm thấy phiếu nhập.', 16, 1);
        IF @TrangThai <> N'Nháp'
            RAISERROR(N'Chỉ xác nhận được phiếu nhập ở trạng thái Nháp.', 16, 1);
        IF NOT EXISTS (SELECT 1 FROM ChiTietPhieuNhap WHERE MaPhieuNhap = @MaPhieuNhap)
            RAISERROR(N'Phiếu nhập chưa có dòng hàng nào.', 16, 1);
        IF NOT EXISTS (SELECT 1 FROM DonMua WHERE MaDonMua = @MaDonMua AND TrangThai IN (N'Đã duyệt', N'Đang nhận hàng'))
            RAISERROR(N'Đơn mua không ở trạng thái cho phép nhận hàng.', 16, 1);

        -- Kiểm tra số lượng nhận cộng dồn không vượt số lượng đặt
        IF EXISTS (
            SELECT 1
            FROM ChiTietPhieuNhap p
            JOIN ChiTietDonMua d WITH (UPDLOCK) ON d.MaChiTietDonMua = p.MaChiTietDonMua
            WHERE p.MaPhieuNhap = @MaPhieuNhap
              AND d.SoLuongDaNhan + p.SoLuongNhan > d.SoLuongDat
        )
            RAISERROR(N'Số lượng nhận cộng dồn vượt số lượng đặt của đơn mua.', 16, 1);

        -- 1. Cập nhật số lượng đã nhận ở từng dòng đơn mua
        UPDATE d
        SET d.SoLuongDaNhan = d.SoLuongDaNhan + p.SoLuongNhan
        FROM ChiTietDonMua d
        JOIN ChiTietPhieuNhap p ON p.MaChiTietDonMua = d.MaChiTietDonMua
        WHERE p.MaPhieuNhap = @MaPhieuNhap;

        -- 2. Cộng tồn kho thực tế vào bảng SanPham
        UPDATE s
        SET s.SoLuongTon = s.SoLuongTon + x.SoLuong
        FROM SanPham s
        JOIN (
            SELECT d.MaSanPham, SUM(p.SoLuongNhan) AS SoLuong
            FROM ChiTietPhieuNhap p
            JOIN ChiTietDonMua d ON d.MaChiTietDonMua = p.MaChiTietDonMua
            WHERE p.MaPhieuNhap = @MaPhieuNhap
            GROUP BY d.MaSanPham
        ) x ON x.MaSanPham = s.MaSanPham;

        -- 3. Chốt trạng thái phiếu nhập
        UPDATE PhieuNhap
        SET TrangThai = N'Đã xác nhận'
        WHERE MaPhieuNhap = @MaPhieuNhap;

        -- 4. Cập nhật trạng thái đơn mua: Hoàn tất nếu nhận đủ mọi dòng, ngược lại Đang nhận hàng
        UPDATE DonMua
        SET TrangThai = CASE
                WHEN NOT EXISTS (SELECT 1 FROM ChiTietDonMua WHERE MaDonMua = @MaDonMua AND SoLuongDaNhan < SoLuongDat)
                    THEN N'Hoàn tất'
                ELSE N'Đang nhận hàng'
            END
        WHERE MaDonMua = @MaDonMua;

        COMMIT TRAN;
    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT > 0 ROLLBACK TRAN;
        THROW;
    END CATCH
END
GO

CREATE PROCEDURE PhieuNhap_Xoa
    @MaPhieuNhap int
AS
BEGIN
    SET NOCOUNT ON;
    IF EXISTS (SELECT 1 FROM ChiTietPhieuNhap WHERE MaPhieuNhap = @MaPhieuNhap)
    BEGIN
        RAISERROR(N'Không thể xóa: phiếu nhập vẫn còn dòng chi tiết hàng hóa.', 16, 1);
        RETURN;
    END

    DELETE FROM PhieuNhap WHERE MaPhieuNhap = @MaPhieuNhap;
END
GO

-- ============================================================================
-- 10. NHÓM THỦ TỤC BẢNG CHITIETPHIEUNHAP
-- ============================================================================
CREATE PROCEDURE ChiTietPhieuNhap_DS
AS
BEGIN
    SET NOCOUNT ON;
    SELECT * FROM ChiTietPhieuNhap ORDER BY MaChiTietPhieuNhap ASC;
END
GO

CREATE PROCEDURE ChiTietPhieuNhap_CT
    @MaChiTietPhieuNhap int
AS
BEGIN
    SET NOCOUNT ON;
    SELECT * FROM ChiTietPhieuNhap WHERE MaChiTietPhieuNhap = @MaChiTietPhieuNhap;
END
GO

CREATE PROCEDURE ChiTietPhieuNhap_Them
    @SoLuongNhan int,
    @MaPhieuNhap int,
    @MaChiTietDonMua int
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @MaChiTietPhieuNhap int = 1;
    WHILE EXISTS (SELECT 1 FROM ChiTietPhieuNhap WHERE MaChiTietPhieuNhap = @MaChiTietPhieuNhap)
        SET @MaChiTietPhieuNhap = @MaChiTietPhieuNhap + 1;

    INSERT INTO ChiTietPhieuNhap (MaChiTietPhieuNhap, SoLuongNhan, MaPhieuNhap, MaChiTietDonMua)
    VALUES (@MaChiTietPhieuNhap, @SoLuongNhan, @MaPhieuNhap, @MaChiTietDonMua);

    SELECT @MaChiTietPhieuNhap AS MaChiTietPhieuNhap;
END
GO

CREATE PROCEDURE ChiTietPhieuNhap_Sua
    @MaChiTietPhieuNhap int,
    @SoLuongNhan int,
    @MaPhieuNhap int,
    @MaChiTietDonMua int
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE ChiTietPhieuNhap
    SET SoLuongNhan = @SoLuongNhan,
        MaPhieuNhap = @MaPhieuNhap,
        MaChiTietDonMua = @MaChiTietDonMua
    WHERE MaChiTietPhieuNhap = @MaChiTietPhieuNhap;
END
GO

CREATE PROCEDURE ChiTietPhieuNhap_Xoa
    @MaChiTietPhieuNhap int
AS
BEGIN
    SET NOCOUNT ON;
    DELETE FROM ChiTietPhieuNhap WHERE MaChiTietPhieuNhap = @MaChiTietPhieuNhap;
END
GO

-- ============================================================================
-- 11. NHÓM THỦ TỤC BẢNG THANHTOAN
-- ============================================================================
CREATE PROCEDURE ThanhToan_DS
AS
BEGIN
    SET NOCOUNT ON;
    SELECT tt.*, dm.MaNhaCungCap, ncc.TenNhaCungCap, nd.HoTen AS TenNguoiGhi
    FROM ThanhToan tt
    JOIN DonMua dm ON dm.MaDonMua = tt.MaDonMua
    JOIN NhaCungCap ncc ON ncc.MaNhaCungCap = dm.MaNhaCungCap
    JOIN NguoiDung nd ON nd.MaNguoiDung = tt.MaNguoiGhi
    ORDER BY tt.MaThanhToan ASC;
END
GO

CREATE PROCEDURE ThanhToan_CT
    @MaThanhToan int
AS
BEGIN
    SET NOCOUNT ON;
    SELECT * FROM ThanhToan WHERE MaThanhToan = @MaThanhToan;
END
GO

CREATE PROCEDURE ThanhToan_Them
    @NgayTra date,
    @SoTien decimal(18,2),
    @HinhThuc nvarchar(30),
    @MaDonMua int,
    @MaNguoiGhi tinyint,
    @GhiChu nvarchar(255) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @MaThanhToan int = 1;
    WHILE EXISTS (SELECT 1 FROM ThanhToan WHERE MaThanhToan = @MaThanhToan)
        SET @MaThanhToan = @MaThanhToan + 1;

    INSERT INTO ThanhToan (MaThanhToan, NgayTra, SoTien, HinhThuc, GhiChu, MaDonMua, MaNguoiGhi)
    VALUES (@MaThanhToan, @NgayTra, @SoTien, @HinhThuc, @GhiChu, @MaDonMua, @MaNguoiGhi);

    SELECT @MaThanhToan AS MaThanhToan;
END
GO

CREATE PROCEDURE ThanhToan_Sua
    @MaThanhToan int,
    @NgayTra date,
    @SoTien decimal(18,2),
    @HinhThuc nvarchar(30),
    @GhiChu nvarchar(255) = NULL,
    @MaDonMua int,
    @MaNguoiGhi tinyint
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE ThanhToan
    SET NgayTra = @NgayTra,
        SoTien = @SoTien,
        HinhThuc = @HinhThuc,
        GhiChu = @GhiChu,
        MaDonMua = @MaDonMua,
        MaNguoiGhi = @MaNguoiGhi
    WHERE MaThanhToan = @MaThanhToan;
END
GO

CREATE PROCEDURE ThanhToan_Xoa
    @MaThanhToan int
AS
BEGIN
    SET NOCOUNT ON;
    DELETE FROM ThanhToan WHERE MaThanhToan = @MaThanhToan;
END
GO