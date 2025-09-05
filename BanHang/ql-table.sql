--use banhang
--GO

create table LoaiSanPham (
	MaLoai int identity(1,1) primary key,
	TenLoaiSP nvarchar(50) not null
);
GO

create table SANPHAM (
	MaSP int not null primary key,
	TenSP nvarchar(30) not null,
	MoTa nvarchar(255),
	DonViTinh nvarchar(20),
	SoLuong int default 0,
	DonGia numeric(18, 2) default 0,
	MaNCC nchar(10),

	MaLoai int,
	constraint FK_SANPHAM_LoaiSanPham foreign key (MaLoai) references  LoaiSanPham(MaLoai),

	-- 1 La con hang, 2 la het hang
	TrangThai int constraint DF_TrangThai default 1
);
GO

create table HOADON (
	MaHD int not null primary key,
	NgayLapHD date constraint DF_NgayLapHD default getdate(),
	MaNV  nvarchar(5),
	NoiChuyen nvarchar(100),
	MaKH nvarchar(5),
	LoaiHD nvarchar(10),
	ThanhTien numeric(18, 2)
);
GO

create table CT_HOADON (
	MaHD int not null,
	MaSP int not null,
	SoLuong int,
	DonGia numeric(18, 2),
	ChietKhau numeric(18, 2) default 0,
	primary key (MaHD, MaSP),
	foreign key (MaHD) references HOADON(MaHD),
	foreign key (MaSP) references SANPHAM(MaSP),
);
GO