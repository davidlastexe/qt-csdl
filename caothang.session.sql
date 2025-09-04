CREATE DATABASE IF NOT EXISTS caothang CHARACTER
SET
  utf8mb4 COLLATE utf8mb4_unicode_ci;

USE caothang;

CREATE TABLE
  LoaiSanPham (
    MaLoai INT AUTO_INCREMENT PRIMARY KEY,
    TenLoaiSP VARCHAR(50) NOT NULL
  );

INSERT INTO
  LoaiSanPham (TenLoaiSP)
VALUES
  ('Nước giải khát');