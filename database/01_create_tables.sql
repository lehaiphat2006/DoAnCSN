USE master;
GO

-- Xóa database cũ nếu đã tồn tại để tạo lại sạch sẽ, tránh lỗi trùng lặp
IF DB_ID('DoANCSN') IS NOT NULL
BEGIN
    ALTER DATABASE DoANCSN SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE DoANCSN;
END
GO

CREATE DATABASE DoANCSN;
GO

USE DoANCSN;
GO

-- 1. Bảng NguoiDung
CREATE TABLE NguoiDung (
  MaNguoiDung tinyint NOT NULL PRIMARY KEY,
  TenDangNhap varchar(50) NOT NULL UNIQUE,
  MatKhauMaHoa varchar(255) NOT NULL,
  HoTen nvarchar(100) NOT NULL,
  SoDienThoai varchar(15) NULL,
  Email varchar(100) NULL,
  VaiTro nvarchar(30) NOT NULL
    CHECK (VaiTro IN (N'Quản trị viên', N'Nhân viên mua hàng', N'Nhân viên kho', N'Quản lý cửa hàng')),
  KichHoat bit NOT NULL DEFAULT 1
);

-- 2. Bảng LoaiHang
CREATE TABLE LoaiHang (
  MaLoaiHang tinyint NOT NULL PRIMARY KEY,
  TenLoaiHang nvarchar(100) NOT NULL UNIQUE
);

-- 3. Bảng ThuongHieu
CREATE TABLE ThuongHieu (
  MaThuongHieu tinyint NOT NULL PRIMARY KEY,
  TenThuongHieu nvarchar(100) NOT NULL UNIQUE
);

-- 4. Bảng DonViTinh
CREATE TABLE DonViTinh (
  MaDonViTinh tinyint NOT NULL PRIMARY KEY,
  TenDonViTinh nvarchar(50) NOT NULL UNIQUE
);

-- 5. Bảng NhaCungCap
CREATE TABLE NhaCungCap (
  MaNhaCungCap int NOT NULL PRIMARY KEY,
  TenNhaCungCap nvarchar(150) NOT NULL,
  DiaChi nvarchar(255) NULL,
  SoDienThoai varchar(15) NULL,
  Email varchar(100) NULL,
  NguoiLienHe nvarchar(100) NULL,
  MaSoThue varchar(20) NULL,
  DieuKhoanThanhToan nvarchar(100) NULL,
  TrangThai nvarchar(30) NOT NULL DEFAULT N'Đang hợp tác'
    CHECK (TrangThai IN (N'Đang hợp tác', N'Ngừng hợp tác'))
);

CREATE UNIQUE INDEX UX_NhaCungCap_MaSoThue
  ON NhaCungCap(MaSoThue)
  WHERE MaSoThue IS NOT NULL;

-- 6. Bảng SanPham
CREATE TABLE SanPham (
  MaSanPham int NOT NULL PRIMARY KEY,
  TenSanPham nvarchar(200) NOT NULL,
  MoTa nvarchar(500) NULL,
  GiaNhapThamKhao decimal(18,2) NOT NULL DEFAULT 0 CHECK (GiaNhapThamKhao >= 0),
  SoLuongTon int NOT NULL DEFAULT 0 CHECK (SoLuongTon >= 0),
  MucTonToiThieu int NOT NULL DEFAULT 0 CHECK (MucTonToiThieu >= 0),
  TrangThai nvarchar(30) NOT NULL DEFAULT N'Đang kinh doanh'
    CHECK (TrangThai IN (N'Đang kinh doanh', N'Ngừng kinh doanh')),
  MaLoaiHang tinyint NOT NULL REFERENCES LoaiHang(MaLoaiHang),
  MaThuongHieu tinyint NOT NULL REFERENCES ThuongHieu(MaThuongHieu),
  MaDonViTinh tinyint NOT NULL REFERENCES DonViTinh(MaDonViTinh)
);

-- 7. Bảng DonMua
CREATE TABLE DonMua (
  MaDonMua int NOT NULL PRIMARY KEY,
  NgayLap date NOT NULL,
  NgayDuKienGiao date NULL,
  TrangThai nvarchar(30) NOT NULL DEFAULT N'Nháp'
    CHECK (TrangThai IN (N'Nháp', N'Chờ duyệt', N'Đã duyệt', N'Đang nhận hàng', N'Hoàn tất', N'Đã hủy')),
  TongTien decimal(18,2) NOT NULL DEFAULT 0 CHECK (TongTien >= 0),
  MaNhaCungCap int NOT NULL REFERENCES NhaCungCap(MaNhaCungCap),
  MaNguoiLap tinyint NOT NULL REFERENCES NguoiDung(MaNguoiDung),
  CHECK (NgayDuKienGiao IS NULL OR NgayDuKienGiao >= NgayLap)
);
-- 8. Bảng ChiTietDonMua
CREATE TABLE ChiTietDonMua (
  MaChiTietDonMua int NOT NULL PRIMARY KEY,
  SoLuongDat int NOT NULL CHECK (SoLuongDat > 0),
  DonGia decimal(18,2) NOT NULL CHECK (DonGia >= 0),
  ThanhTien decimal(18,2) NOT NULL CHECK (ThanhTien >= 0),
  SoLuongDaNhan int NOT NULL DEFAULT 0,
  MaDonMua int NOT NULL REFERENCES DonMua(MaDonMua),
  MaSanPham int NOT NULL REFERENCES SanPham(MaSanPham),
  CONSTRAINT UQ_ChiTietDonMua UNIQUE (MaDonMua, MaSanPham),
  CHECK (SoLuongDaNhan >= 0 AND SoLuongDaNhan <= SoLuongDat)
);

-- 9. Bảng PhieuNhap
CREATE TABLE PhieuNhap (
  MaPhieuNhap int NOT NULL PRIMARY KEY,
  NgayNhan date NOT NULL,
  TrangThai nvarchar(30) NOT NULL DEFAULT N'Nháp'
    CHECK (TrangThai IN (N'Nháp', N'Đã xác nhận', N'Đã hủy')),
  MaDonMua int NOT NULL REFERENCES DonMua(MaDonMua),
  MaNguoiNhan tinyint NOT NULL REFERENCES NguoiDung(MaNguoiDung)
);

-- 10. Bảng ChiTietPhieuNhap
CREATE TABLE ChiTietPhieuNhap (
  MaChiTietPhieuNhap int NOT NULL PRIMARY KEY,
  SoLuongNhan int NOT NULL CHECK (SoLuongNhan > 0),
  MaPhieuNhap int NOT NULL REFERENCES PhieuNhap(MaPhieuNhap),
  MaChiTietDonMua int NOT NULL REFERENCES ChiTietDonMua(MaChiTietDonMua),
  CONSTRAINT UQ_ChiTietPhieuNhap UNIQUE (MaPhieuNhap, MaChiTietDonMua)
);

-- 11. Bảng ThanhToan
CREATE TABLE ThanhToan (
  MaThanhToan int NOT NULL PRIMARY KEY,
  NgayTra date NOT NULL,
  SoTien decimal(18,2) NOT NULL CHECK (SoTien > 0),
  HinhThuc nvarchar(30) NOT NULL CHECK (HinhThuc IN (N'Tiền mặt', N'Chuyển khoản')),
  GhiChu nvarchar(255) NULL,
  MaDonMua int NOT NULL REFERENCES DonMua(MaDonMua),
  MaNguoiGhi tinyint NOT NULL REFERENCES NguoiDung(MaNguoiDung)
);
GO