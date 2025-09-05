insert into SinhVien(MaSV, TenSV, GioiTinh, NgaySinh, QueQuan, MaLop)
values ('0306241130', N'Trần Văn Ngọc', 'Nam', '2006-10-21', N'Nghệ An', 'CNTT24B'),
values ('0306241131', N'Hồ Ngọc Triệu', 'Nam', '2006-9-9', N'Tây Ninh', 'CNTT24B'),
('0306241132', N'Nguyễn Quốc Đương', 'Nam', '2006-4-5', N'Đồng Tháp', 'CNTT24B');
GO

insert into Diem(MaSV, MaMH, HocKy, DiemLan1, DiemLan2)
values ('0306241130', 'SQL', 1, 7, null),
('0306241131', 'SQL', 1, 2, null),
('0306241132', 'SQL', 1, 9, null);
GO

insert into MonHoc(MaMH, TenMH, SoTinChi)
values ('SQL', 'SQL', 3),
('LTHDT', N'Hướng Đối Tượng', 3),
('LTPHP', N'Lập Trình PHP', 3);
GO

delete from Diem where MaSV = '0306241131';
delete from SinhVien where MaSV = '0306241131';
GO

update Diem set DiemLan2 = 8
where MaSV = '0306241131' and MaMH = 'SQL';