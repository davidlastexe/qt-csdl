insert into LoaiSanPham (MaLoai, TenLoaiSP)
values(N'Nuoc giai khat')
GO

insert into SANPHAM (MaSP, TenSP, MaLoai, DonGia, SoLuong)
values(13, N'CocaCola', 1, 10000, 100)
GO

insert into HOADON (MaHD, MaKH, NgayLapHD, NoiChuyen, MaNV, LoaiHD)
values(2, 'KH001', GETDATE(), N'HCM', '122', '1')
GO

insert into CT_HOADON (MaHD, MaSP, SoLuong, DonGia, ChietKhau)
values(001, 0013, 5, 100000, 0);
GO