CREATE DATABASE banhang
ON PRIMARY
(
	NAME = banhang_data1,
	FILENAME = 'D:\QTCSDL\banhang_data1.mdf',
	SiZE = 10MB,
	MAXSIZE = 500MB,
	FILEGROWTH = 5MB
),
(
	NAME = banhang_data2,
	FILENAME = 'D:\QTCSDL\banhang_data2.ndf',
	SIZE = 10MB,
	MAXSIZE = 500MB,
	FILEGROWTH = 5MB
)
LOG ON
(
	NAME = banhang_log,
	FILENAME = 'D:\QTCSDL\banhang_log.ldf',
	SIZE = 5MB,
	MAXSIZE = 200MB,
	FILEGROWTH = 5MB
);
GO

ALTER DATABASE banhang
ADD FILE
(
	NAME = quanly,
	FILENAME = 'D:\QTCSDL\quanly.ndf',
	SIZE = 10MB,
	MAXSIZE = UNLIMITED,
	FILEGROWTH = 5MB
);
GO

ALTER DATABASE banhang
MODIFY FILE
(
	NAME = quanly,
	MAXSIZE = 60MB
);
GO