create database QLBenhVien
go
use QLBenhVien
go

use master;
go
drop database QLBenhVien;
go

create table BenhNhan (
	MaBN int identity primary key,
	TenBN nvarchar(50),
	NgaySinh date,
	DiaChi nvarchar(100),
	Phone varchar(15),
	TrangThai nvarchar(50) default N'Đang điều trị',
	constraint CK_Tuoi
	check (datediff(year, NgaySinh, getdate()) > 0),
);
go

create table Khoa (
	MaKhoa int identity primary key,
	TenKhoa nvarchar(100) -- check (in (string[]))
);
go

create table BacSi (
	MaBS int identity primary key,
	TenBS nvarchar(50),
	ChuyenKhoa nvarchar(50),
	Phone varchar(15),
	MaKhoa int,
	constraint FK_BacSi_Khoa
	foreign key (MaKhoa) references Khoa(MaKhoa)
);
go

create table PhieuKham (
	MaPK int identity primary key,
	MaBN int,
	MaBS int,
	NgayKham date,
	ChuanDoan nvarchar(200),
	KetQua nvarchar(200) default N'Chưa có',
	constraint FK_PhieuKham_BenhNhan
	foreign key (MaBN) references BenhNhan(MaBN) on delete set null,
	constraint FK_PhieuKham_BacSi
	foreign key (MaBS) references BacSi(MaBS) on delete set null,
);
go

create table DonThuoc (
	MaDon int identity primary key,
	MaPK int,
	NgayKe date,
	constraint FK_DonThuoc_PhieuKham
	foreign key (MaPK) references PhieuKham(MaPK) on delete cascade
);
go

create table CTDonThuoc (
	MaDon int,
	Thuoc nvarchar(50),
	SoLuong int,
	primary key (MaDon, Thuoc),
	constraint FK_CTDonThuoc_DonThuoc
	foreign key (MaDon) references DonThuoc(MaDon) on delete cascade
);
go

insert into BenhNhan (TenBN, NgaySinh, DiaChi, Phone) values
(N'Lê Nguyễn Minh Khoa', '1990-01-15', N'Hà Nội', '0912345678'),
(N'Trương Đăng Huy', '1985-05-20', N'Hồ Chí Minh', '0987654321'),
(N'Phạm Gia Kiệt', '2000-09-10', N'Đà Nẵng', '0909123456'),
(N'Ngô Minh Hải', '1995-12-01', N'Hà Nội', '0912345679');
go

insert into BacSi (TenBS, ChuyenKhoa, Phone) values
(N'BS. Phạm Thiên Quốc', N'Nội tổng quát', '0901112222'),
(N'BS. Nguyễn Hoa', N'Nhi khoa', '0933334444'),
(N'BS. Lê Hải', N'Ngoại khoa', '0977778888');
go

insert into PhieuKham (MaBN, MaBS, NgayKham, ChuanDoan) values
(1, 1, '2024-09-01', N'Cảm cúm'),
(2, 2, '2024-09-02', N'Viêm họng'),
(3, 3, '2024-09-03', N'Đau bụng'),
(4, 1, getdate(), N'Khám sức khỏe tổng quát');
go

insert into DonThuoc (MaPK, NgayKe) values
(1, '2024-09-01'),
(2, '2024-09-02'),
(3, '2024-09-03');
go

insert into CTDonThuoc (MaDon, Thuoc, SoLuong) values
(1, N'Paracetamol', 10),
(2, N'Amoxicillin', 15),
(3, N'Omeprazole', 7);
go

delete from BenhNhan where MaBN = 2;
go

update PhieuKham set KetQua = N'Khỏi bệnh'
where MaPK = 101;
go