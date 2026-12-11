USE [master]
GO
/****** Объект:  Database [UP02_01_ToysDB]    Дата создания скрипта: 12.12.2026 2:51:59 ******/ 
CREATE DATABASE [UP02_01_ToysDB]
 CONTAINMENT = NONE
 ON  PRIMARY 
( NAME = N'UP02_01_ToysDB', FILENAME = N'C:\Program Files\Microsoft SQL Server\MSSQL16.SQLEXPRESS\MSSQL\DATA\UP02_01_ToysDB.mdf' , SIZE = 8192KB , MAXSIZE = UNLIMITED, FILEGROWTH = 65536KB )
 LOG ON 
( NAME = N'UP02_01_ToysDB_log', FILENAME = N'C:\Program Files\Microsoft SQL Server\MSSQL16.SQLEXPRESS\MSSQL\DATA\UP02_01_ToysDB_log.ldf' , SIZE = 8192KB , MAXSIZE = 2048GB , FILEGROWTH = 65536KB )
 WITH CATALOG_COLLATION = DATABASE_DEFAULT, LEDGER = OFF
GO
ALTER DATABASE [UP02_01_ToysDB] SET COMPATIBILITY_LEVEL = 160
GO
IF (1 = FULLTEXTSERVICEPROPERTY('IsFullTextInstalled'))
begin
EXEC [UP02_01_ToysDB].[dbo].[sp_fulltext_database] @action = 'enable'
end
GO
ALTER DATABASE [UP02_01_ToysDB] SET ANSI_NULL_DEFAULT OFF 
GO
ALTER DATABASE [UP02_01_ToysDB] SET ANSI_NULLS OFF 
GO
ALTER DATABASE [UP02_01_ToysDB] SET ANSI_PADDING OFF 
GO
ALTER DATABASE [UP02_01_ToysDB] SET ANSI_WARNINGS OFF 
GO
ALTER DATABASE [UP02_01_ToysDB] SET ARITHABORT OFF 
GO
ALTER DATABASE [UP02_01_ToysDB] SET AUTO_CLOSE OFF 
GO
ALTER DATABASE [UP02_01_ToysDB] SET AUTO_SHRINK OFF 
GO
ALTER DATABASE [UP02_01_ToysDB] SET AUTO_UPDATE_STATISTICS ON 
GO
ALTER DATABASE [UP02_01_ToysDB] SET CURSOR_CLOSE_ON_COMMIT OFF 
GO
ALTER DATABASE [UP02_01_ToysDB] SET CURSOR_DEFAULT  GLOBAL 
GO
ALTER DATABASE [UP02_01_ToysDB] SET CONCAT_NULL_YIELDS_NULL OFF 
GO
ALTER DATABASE [UP02_01_ToysDB] SET NUMERIC_ROUNDABORT OFF 
GO
ALTER DATABASE [UP02_01_ToysDB] SET QUOTED_IDENTIFIER OFF 
GO
ALTER DATABASE [UP02_01_ToysDB] SET RECURSIVE_TRIGGERS OFF 
GO
ALTER DATABASE [UP02_01_ToysDB] SET  DISABLE_BROKER 
GO
ALTER DATABASE [UP02_01_ToysDB] SET AUTO_UPDATE_STATISTICS_ASYNC OFF 
GO
ALTER DATABASE [UP02_01_ToysDB] SET DATE_CORRELATION_OPTIMIZATION OFF 
GO
ALTER DATABASE [UP02_01_ToysDB] SET TRUSTWORTHY OFF 
GO
ALTER DATABASE [UP02_01_ToysDB] SET ALLOW_SNAPSHOT_ISOLATION OFF 
GO
ALTER DATABASE [UP02_01_ToysDB] SET PARAMETERIZATION SIMPLE 
GO
ALTER DATABASE [UP02_01_ToysDB] SET READ_COMMITTED_SNAPSHOT OFF 
GO
ALTER DATABASE [UP02_01_ToysDB] SET HONOR_BROKER_PRIORITY OFF 
GO
ALTER DATABASE [UP02_01_ToysDB] SET RECOVERY SIMPLE 
GO
ALTER DATABASE [UP02_01_ToysDB] SET  MULTI_USER 
GO
ALTER DATABASE [UP02_01_ToysDB] SET PAGE_VERIFY CHECKSUM  
GO
ALTER DATABASE [UP02_01_ToysDB] SET DB_CHAINING OFF 
GO
ALTER DATABASE [UP02_01_ToysDB] SET FILESTREAM( NON_TRANSACTED_ACCESS = OFF ) 
GO
ALTER DATABASE [UP02_01_ToysDB] SET TARGET_RECOVERY_TIME = 60 SECONDS 
GO
ALTER DATABASE [UP02_01_ToysDB] SET DELAYED_DURABILITY = DISABLED 
GO
ALTER DATABASE [UP02_01_ToysDB] SET ACCELERATED_DATABASE_RECOVERY = OFF  
GO
ALTER DATABASE [UP02_01_ToysDB] SET QUERY_STORE = ON
GO
ALTER DATABASE [UP02_01_ToysDB] SET QUERY_STORE (OPERATION_MODE = READ_WRITE, CLEANUP_POLICY = (STALE_QUERY_THRESHOLD_DAYS = 30), DATA_FLUSH_INTERVAL_SECONDS = 900, INTERVAL_LENGTH_MINUTES = 60, MAX_STORAGE_SIZE_MB = 1000, QUERY_CAPTURE_MODE = AUTO, SIZE_BASED_CLEANUP_MODE = AUTO, MAX_PLANS_PER_QUERY = 200, WAIT_STATS_CAPTURE_MODE = ON)
GO
USE [UP02_01_ToysDB]
GO
/****** Объект:  Table [dbo].[Categories]    Дата создания скрипта: 12.12.2026 2:52:00 ******/ 
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Categories](
	[CategoryID] [int] IDENTITY(1,1) NOT NULL,
	[CategoryName] [nvarchar](150) NOT NULL,
 CONSTRAINT [PK_Categories] PRIMARY KEY CLUSTERED 
(
	[CategoryID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Объект:  Table [dbo].[Manufacturers]    Дата создания скрипта: 12.12.2026 2:52:00 ******/ 
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Manufacturers](
	[ManufacturerID] [int] IDENTITY(1,1) NOT NULL,
	[ManufacturerName] [nvarchar](150) NOT NULL,
 CONSTRAINT [PK_Manufacturers] PRIMARY KEY CLUSTERED 
(
	[ManufacturerID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Объект:  Table [dbo].[OrderItems]    Дата создания скрипта: 12.12.2026 2:52:00 ******/ 
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[OrderItems](
	[OrderItemID] [int] IDENTITY(1,1) NOT NULL,
	[OrderID] [int] NOT NULL,
	[ProductID] [int] NOT NULL,
	[Quantity] [int] NOT NULL,
 CONSTRAINT [PK_OrderItems] PRIMARY KEY CLUSTERED 
(
	[OrderItemID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Объект:  Table [dbo].[Orders]    Дата создания скрипта: 12.12.2026 2:52:00 ******/ 
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Orders](
	[OrderID] [int] IDENTITY(1,1) NOT NULL,
	[UserID] [int] NOT NULL,
	[PickupPointID] [int] NOT NULL,
	[ReceiptCode] [nvarchar](20) NOT NULL,
	[OrderStatusID] [int] NOT NULL,
	[OrderDate] [date] NOT NULL,
	[DeliveryDate] [date] NOT NULL,
 CONSTRAINT [PK_Orders] PRIMARY KEY CLUSTERED 
(
	[OrderID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Объект:  Table [dbo].[OrderStatuses]    Дата создания скрипта: 12.12.2026 2:52:00 ******/ 
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[OrderStatuses](
	[OrderStatusID] [int] IDENTITY(1,1) NOT NULL,
	[StatusName] [nvarchar](50) NOT NULL,
 CONSTRAINT [PK_OrderStatuses] PRIMARY KEY CLUSTERED 
(
	[OrderStatusID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Объект:  Table [dbo].[PickupPoints]    Дата создания скрипта: 12.12.2026 2:52:00 ******/ 
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[PickupPoints](
	[PickupPointID] [int] IDENTITY(1,1) NOT NULL,
	[Address] [nvarchar](300) NOT NULL,
 CONSTRAINT [PK_PickupPoints] PRIMARY KEY CLUSTERED 
(
	[PickupPointID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Объект:  Table [dbo].[Products]    Дата создания скрипта: 12.12.2026 2:52:00 ******/ 
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Products](
	[ProductID] [int] IDENTITY(1,1) NOT NULL,
	[Article] [nvarchar](20) NOT NULL,
	[ProductName] [nvarchar](300) NOT NULL,
	[UnitID] [int] NOT NULL,
	[Price] [decimal](18, 2) NOT NULL,
	[SupplierID] [int] NOT NULL,
	[ManufacturerID] [int] NOT NULL,
	[CategoryID] [int] NOT NULL,
	[Discount] [decimal](5, 2) NOT NULL,
	[StockQuantity] [int] NOT NULL,
	[Description] [nvarchar](max) NULL,
	[PhotoPath] [nvarchar](260) NULL,
 CONSTRAINT [PK_Products] PRIMARY KEY CLUSTERED 
(
	[ProductID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Объект:  Table [dbo].[Roles]    Дата создания скрипта: 12.12.2026 2:52:00 ******/ 
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Roles](
	[RoleID] [int] IDENTITY(1,1) NOT NULL,
	[RoleName] [nvarchar](50) NOT NULL,
 CONSTRAINT [PK_Roles] PRIMARY KEY CLUSTERED 
(
	[RoleID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Объект:  Table [dbo].[Suppliers]    Дата создания скрипта: 12.12.2026 2:52:00 ******/ 
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Suppliers](
	[SupplierID] [int] IDENTITY(1,1) NOT NULL,
	[SupplierName] [nvarchar](150) NOT NULL,
 CONSTRAINT [PK_Suppliers] PRIMARY KEY CLUSTERED 
(
	[SupplierID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Объект:  Table [dbo].[Units]    Дата создания скрипта: 12.12.2026 2:52:00 ******/ 
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Units](
	[UnitID] [int] IDENTITY(1,1) NOT NULL,
	[UnitName] [nvarchar](30) NOT NULL,
 CONSTRAINT [PK_Units] PRIMARY KEY CLUSTERED 
(
	[UnitID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Объект:  Table [dbo].[Users]    Дата создания скрипта: 12.12.2026 2:52:00 ******/ 
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Users](
	[UserID] [int] IDENTITY(1,1) NOT NULL,
	[RoleID] [int] NOT NULL,
	[FullName] [nvarchar](150) NOT NULL,
	[Login] [nvarchar](100) NOT NULL,
	[Password] [nvarchar](100) NOT NULL,
 CONSTRAINT [PK_Users] PRIMARY KEY CLUSTERED 
(
	[UserID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
SET IDENTITY_INSERT [dbo].[Categories] ON 

INSERT [dbo].[Categories] ([CategoryID], [CategoryName]) VALUES (3, N'Детский музыкальный инструмент')
INSERT [dbo].[Categories] ([CategoryID], [CategoryName]) VALUES (1, N'Игровой набор')
INSERT [dbo].[Categories] ([CategoryID], [CategoryName]) VALUES (2, N'Конструктор')
INSERT [dbo].[Categories] ([CategoryID], [CategoryName]) VALUES (4, N'Машинка')
SET IDENTITY_INSERT [dbo].[Categories] OFF
GO
SET IDENTITY_INSERT [dbo].[Manufacturers] ON 

INSERT [dbo].[Manufacturers] ([ManufacturerID], [ManufacturerName]) VALUES (1, N'ABSпластик')
INSERT [dbo].[Manufacturers] ([ManufacturerID], [ManufacturerName]) VALUES (2, N'BambiniFelici')
INSERT [dbo].[Manufacturers] ([ManufacturerID], [ManufacturerName]) VALUES (3, N'Junion')
SET IDENTITY_INSERT [dbo].[Manufacturers] OFF
GO
SET IDENTITY_INSERT [dbo].[OrderItems] ON 

INSERT [dbo].[OrderItems] ([OrderItemID], [OrderID], [ProductID], [Quantity]) VALUES (1, 1, 1, 2)
INSERT [dbo].[OrderItems] ([OrderItemID], [OrderID], [ProductID], [Quantity]) VALUES (2, 1, 2, 2)
INSERT [dbo].[OrderItems] ([OrderItemID], [OrderID], [ProductID], [Quantity]) VALUES (3, 2, 3, 1)
INSERT [dbo].[OrderItems] ([OrderItemID], [OrderID], [ProductID], [Quantity]) VALUES (4, 2, 4, 1)
INSERT [dbo].[OrderItems] ([OrderItemID], [OrderID], [ProductID], [Quantity]) VALUES (5, 3, 5, 10)
INSERT [dbo].[OrderItems] ([OrderItemID], [OrderID], [ProductID], [Quantity]) VALUES (6, 3, 6, 10)
INSERT [dbo].[OrderItems] ([OrderItemID], [OrderID], [ProductID], [Quantity]) VALUES (7, 4, 7, 5)
INSERT [dbo].[OrderItems] ([OrderItemID], [OrderID], [ProductID], [Quantity]) VALUES (8, 4, 8, 4)
INSERT [dbo].[OrderItems] ([OrderItemID], [OrderID], [ProductID], [Quantity]) VALUES (9, 5, 9, 2)
INSERT [dbo].[OrderItems] ([OrderItemID], [OrderID], [ProductID], [Quantity]) VALUES (10, 5, 10, 2)
INSERT [dbo].[OrderItems] ([OrderItemID], [OrderID], [ProductID], [Quantity]) VALUES (11, 6, 1, 2)
INSERT [dbo].[OrderItems] ([OrderItemID], [OrderID], [ProductID], [Quantity]) VALUES (12, 6, 2, 2)
INSERT [dbo].[OrderItems] ([OrderItemID], [OrderID], [ProductID], [Quantity]) VALUES (13, 7, 3, 1)
INSERT [dbo].[OrderItems] ([OrderItemID], [OrderID], [ProductID], [Quantity]) VALUES (14, 7, 4, 1)
INSERT [dbo].[OrderItems] ([OrderItemID], [OrderID], [ProductID], [Quantity]) VALUES (15, 8, 5, 10)
INSERT [dbo].[OrderItems] ([OrderItemID], [OrderID], [ProductID], [Quantity]) VALUES (16, 8, 6, 10)
INSERT [dbo].[OrderItems] ([OrderItemID], [OrderID], [ProductID], [Quantity]) VALUES (17, 9, 7, 5)
INSERT [dbo].[OrderItems] ([OrderItemID], [OrderID], [ProductID], [Quantity]) VALUES (18, 9, 8, 4)
INSERT [dbo].[OrderItems] ([OrderItemID], [OrderID], [ProductID], [Quantity]) VALUES (19, 10, 9, 2)
INSERT [dbo].[OrderItems] ([OrderItemID], [OrderID], [ProductID], [Quantity]) VALUES (20, 10, 10, 2)
SET IDENTITY_INSERT [dbo].[OrderItems] OFF
GO
SET IDENTITY_INSERT [dbo].[Orders] ON 

INSERT [dbo].[Orders] ([OrderID], [UserID], [PickupPointID], [ReceiptCode], [OrderStatusID], [OrderDate], [DeliveryDate]) VALUES (1, 7, 1, N'901', 2, CAST(N'2025-02-27' AS Date), CAST(N'2025-04-20' AS Date))
INSERT [dbo].[Orders] ([OrderID], [UserID], [PickupPointID], [ReceiptCode], [OrderStatusID], [OrderDate], [DeliveryDate]) VALUES (2, 8, 11, N'902', 2, CAST(N'2024-09-28' AS Date), CAST(N'2025-04-21' AS Date))
INSERT [dbo].[Orders] ([OrderID], [UserID], [PickupPointID], [ReceiptCode], [OrderStatusID], [OrderDate], [DeliveryDate]) VALUES (3, 9, 2, N'903', 2, CAST(N'2025-03-21' AS Date), CAST(N'2025-04-22' AS Date))
INSERT [dbo].[Orders] ([OrderID], [UserID], [PickupPointID], [ReceiptCode], [OrderStatusID], [OrderDate], [DeliveryDate]) VALUES (4, 10, 11, N'904', 2, CAST(N'2025-02-20' AS Date), CAST(N'2025-04-23' AS Date))
INSERT [dbo].[Orders] ([OrderID], [UserID], [PickupPointID], [ReceiptCode], [OrderStatusID], [OrderDate], [DeliveryDate]) VALUES (5, 7, 2, N'905', 2, CAST(N'2025-03-17' AS Date), CAST(N'2025-04-24' AS Date))
INSERT [dbo].[Orders] ([OrderID], [UserID], [PickupPointID], [ReceiptCode], [OrderStatusID], [OrderDate], [DeliveryDate]) VALUES (6, 8, 15, N'906', 2, CAST(N'2025-03-01' AS Date), CAST(N'2025-04-25' AS Date))
INSERT [dbo].[Orders] ([OrderID], [UserID], [PickupPointID], [ReceiptCode], [OrderStatusID], [OrderDate], [DeliveryDate]) VALUES (7, 9, 3, N'907', 2, CAST(N'2025-02-28' AS Date), CAST(N'2025-04-26' AS Date))
INSERT [dbo].[Orders] ([OrderID], [UserID], [PickupPointID], [ReceiptCode], [OrderStatusID], [OrderDate], [DeliveryDate]) VALUES (8, 10, 19, N'908', 1, CAST(N'2025-03-31' AS Date), CAST(N'2025-04-27' AS Date))
INSERT [dbo].[Orders] ([OrderID], [UserID], [PickupPointID], [ReceiptCode], [OrderStatusID], [OrderDate], [DeliveryDate]) VALUES (9, 9, 5, N'909', 1, CAST(N'2025-04-02' AS Date), CAST(N'2025-04-28' AS Date))
INSERT [dbo].[Orders] ([OrderID], [UserID], [PickupPointID], [ReceiptCode], [OrderStatusID], [OrderDate], [DeliveryDate]) VALUES (10, 10, 19, N'910', 1, CAST(N'2025-04-03' AS Date), CAST(N'2025-04-29' AS Date))
SET IDENTITY_INSERT [dbo].[Orders] OFF
GO
SET IDENTITY_INSERT [dbo].[OrderStatuses] ON 

INSERT [dbo].[OrderStatuses] ([OrderStatusID], [StatusName]) VALUES (2, N'Завершен')
INSERT [dbo].[OrderStatuses] ([OrderStatusID], [StatusName]) VALUES (1, N'Новый')
SET IDENTITY_INSERT [dbo].[OrderStatuses] OFF
GO
SET IDENTITY_INSERT [dbo].[PickupPoints] ON 

INSERT [dbo].[PickupPoints] ([PickupPointID], [Address]) VALUES (2, N'125061, г. Лесной, ул. Подгорная, 8')
INSERT [dbo].[PickupPoints] ([PickupPointID], [Address]) VALUES (29, N'125703, г. Лесной, ул. Партизанская, 49')
INSERT [dbo].[PickupPoints] ([PickupPointID], [Address]) VALUES (28, N'125837, г. Лесной, ул. Шоссейная, 40')
INSERT [dbo].[PickupPoints] ([PickupPointID], [Address]) VALUES (36, N'190949, г. Лесной, ул. Мичурина, 26')
INSERT [dbo].[PickupPoints] ([PickupPointID], [Address]) VALUES (24, N'344288, г. Лесной, ул. Чехова, 1')
INSERT [dbo].[PickupPoints] ([PickupPointID], [Address]) VALUES (16, N'394060, г.Лесной, ул. Фрунзе, 43')
INSERT [dbo].[PickupPoints] ([PickupPointID], [Address]) VALUES (26, N'394242, г. Лесной, ул. Коммунистическая, 43')
INSERT [dbo].[PickupPoints] ([PickupPointID], [Address]) VALUES (21, N'394782, г. Лесной, ул. Чехова, 3')
INSERT [dbo].[PickupPoints] ([PickupPointID], [Address]) VALUES (4, N'400562, г. Лесной, ул. Зеленая, 32')
INSERT [dbo].[PickupPoints] ([PickupPointID], [Address]) VALUES (11, N'410172, г. Лесной, ул. Северная, 13')
INSERT [dbo].[PickupPoints] ([PickupPointID], [Address]) VALUES (6, N'410542, г. Лесной, ул. Светлая, 46')
INSERT [dbo].[PickupPoints] ([PickupPointID], [Address]) VALUES (17, N'410661, г. Лесной, ул. Школьная, 50')
INSERT [dbo].[PickupPoints] ([PickupPointID], [Address]) VALUES (1, N'420151, г. Лесной, ул. Вишневая, 32')
INSERT [dbo].[PickupPoints] ([PickupPointID], [Address]) VALUES (32, N'426030, г. Лесной, ул. Маяковского, 44')
INSERT [dbo].[PickupPoints] ([PickupPointID], [Address]) VALUES (8, N'443890, г. Лесной, ул. Коммунистическая, 1')
INSERT [dbo].[PickupPoints] ([PickupPointID], [Address]) VALUES (33, N'450375, г. Лесной ул. Клубная, 44')
INSERT [dbo].[PickupPoints] ([PickupPointID], [Address]) VALUES (23, N'450558, г. Лесной, ул. Набережная, 30')
INSERT [dbo].[PickupPoints] ([PickupPointID], [Address]) VALUES (20, N'450983, г.Лесной, ул. Комсомольская, 26')
INSERT [dbo].[PickupPoints] ([PickupPointID], [Address]) VALUES (13, N'454311, г.Лесной, ул. Новая, 19')
INSERT [dbo].[PickupPoints] ([PickupPointID], [Address]) VALUES (22, N'603002, г. Лесной, ул. Дзержинского, 28')
INSERT [dbo].[PickupPoints] ([PickupPointID], [Address]) VALUES (15, N'603036, г. Лесной, ул. Садовая, 4')
INSERT [dbo].[PickupPoints] ([PickupPointID], [Address]) VALUES (9, N'603379, г. Лесной, ул. Спортивная, 46')
INSERT [dbo].[PickupPoints] ([PickupPointID], [Address]) VALUES (10, N'603721, г. Лесной, ул. Гоголя, 41')
INSERT [dbo].[PickupPoints] ([PickupPointID], [Address]) VALUES (25, N'614164, г.Лесной,  ул. Степная, 30')
INSERT [dbo].[PickupPoints] ([PickupPointID], [Address]) VALUES (5, N'614510, г. Лесной, ул. Маяковского, 47')
INSERT [dbo].[PickupPoints] ([PickupPointID], [Address]) VALUES (12, N'614611, г. Лесной, ул. Молодежная, 50')
INSERT [dbo].[PickupPoints] ([PickupPointID], [Address]) VALUES (31, N'614753, г. Лесной, ул. Полевая, 35')
INSERT [dbo].[PickupPoints] ([PickupPointID], [Address]) VALUES (7, N'620839, г. Лесной, ул. Цветочная, 8')
INSERT [dbo].[PickupPoints] ([PickupPointID], [Address]) VALUES (30, N'625283, г. Лесной, ул. Победы, 46')
INSERT [dbo].[PickupPoints] ([PickupPointID], [Address]) VALUES (34, N'625560, г. Лесной, ул. Некрасова, 12')
INSERT [dbo].[PickupPoints] ([PickupPointID], [Address]) VALUES (18, N'625590, г. Лесной, ул. Коммунистическая, 20')
INSERT [dbo].[PickupPoints] ([PickupPointID], [Address]) VALUES (19, N'625683, г. Лесной, ул. 8 Марта')
INSERT [dbo].[PickupPoints] ([PickupPointID], [Address]) VALUES (35, N'630201, г. Лесной, ул. Комсомольская, 17')
INSERT [dbo].[PickupPoints] ([PickupPointID], [Address]) VALUES (3, N'630370, г. Лесной, ул. Шоссейная, 24')
INSERT [dbo].[PickupPoints] ([PickupPointID], [Address]) VALUES (14, N'660007, г.Лесной, ул. Октябрьская, 19')
INSERT [dbo].[PickupPoints] ([PickupPointID], [Address]) VALUES (27, N'660540, г. Лесной, ул. Солнечная, 25')
SET IDENTITY_INSERT [dbo].[PickupPoints] OFF
GO
SET IDENTITY_INSERT [dbo].[Products] ON 

INSERT [dbo].[Products] ([ProductID], [Article], [ProductName], [UnitID], [Price], [SupplierID], [ManufacturerID], [CategoryID], [Discount], [StockQuantity], [Description], [PhotoPath]) VALUES (1, N'PMEZMH', N'Детский игровой набор машинок Щенячий патруль / Dogs mini . 9 героев + 9 инерфионных машинок', 1, CAST(1414.00 AS Decimal(18, 2)), 1, 1, 1, CAST(22.00 AS Decimal(5, 2)), 50, N'Детский набор машинок с героями мультсериала «Щенячий патруль» подойдет как для мальчиков, так и для девочек. В детский набор входит 9 фигурок щенков спасателей.', N'images/1.jpg')
INSERT [dbo].[Products] ([ProductID], [Article], [ProductName], [UnitID], [Price], [SupplierID], [ManufacturerID], [CategoryID], [Discount], [StockQuantity], [Description], [PhotoPath]) VALUES (2, N'BPV4MM', N'Конструктор Гарри Поттер Сова Букля 630 деталей совместим с lego harry potter, лего совместимый)', 1, CAST(771.00 AS Decimal(18, 2)), 2, 1, 2, CAST(15.00 AS Decimal(5, 2)), 26, N'Коллекционная модель Букля состоит из множества потрясающих элементов, а также специального механизма внутри. С его помощью можно плавно поднимать-опускать крылья птицы.', N'images/2.jpg')
INSERT [dbo].[Products] ([ProductID], [Article], [ProductName], [UnitID], [Price], [SupplierID], [ManufacturerID], [CategoryID], [Discount], [StockQuantity], [Description], [PhotoPath]) VALUES (3, N'JVL42J', N'Музыкальные инструменты для детей, ксилофон, барабаны, развивающие игрушки, игрушки для детей', 1, CAST(2750.00 AS Decimal(18, 2)), 2, 2, 3, CAST(15.00 AS Decimal(5, 2)), 0, N'Откройте мир музыки для вашего ребенка с этой уникальной игрушкой! Это многофункциональное музыкальное чудо объединяет в себе всё, что нужно для творческого развития.', N'images/3.jpg')
INSERT [dbo].[Products] ([ProductID], [Article], [ProductName], [UnitID], [Price], [SupplierID], [ManufacturerID], [CategoryID], [Discount], [StockQuantity], [Description], [PhotoPath]) VALUES (4, N'F895RB', N'Машинка игрушка диско шар светящаяся музыкальная', 1, CAST(368.00 AS Decimal(18, 2)), 3, 1, 4, CAST(6.00 AS Decimal(5, 2)), 7, N'Светящаяся музыкальная машина с диско шаром переливается разными цветами, играет ритмичные мелодии, объезжает препятствия и крутится, поэтому с ней точно не будет скучно.', N'images/4.jpg')
INSERT [dbo].[Products] ([ProductID], [Article], [ProductName], [UnitID], [Price], [SupplierID], [ManufacturerID], [CategoryID], [Discount], [StockQuantity], [Description], [PhotoPath]) VALUES (5, N'3XBOTN', N'Игровой набор Hot Wheels Action Loop Cyclone Challenge Track, с машинкой и удобным хранением, HTK16', 1, CAST(3426.00 AS Decimal(18, 2)), 3, 2, 1, CAST(10.00 AS Decimal(5, 2)), 21, N'Игровой набор Hot Wheels Action Loop Cyclone Challenge Track - это уникальная игра, которая позволит вам испытать себя и своих друзей в скорости и ловкости. Этот набор состоит из металлической дорожки с циклоном, которая создает потрясающий эффект и добавляет дополнительную сложность в игру.', N'images/5.jpg')
INSERT [dbo].[Products] ([ProductID], [Article], [ProductName], [UnitID], [Price], [SupplierID], [ManufacturerID], [CategoryID], [Discount], [StockQuantity], [Description], [PhotoPath]) VALUES (6, N'3L7RCZ', N'Игровой набор с деревянными машинками Стройплощадка Кран-Паркс, Junion', 1, CAST(7400.00 AS Decimal(18, 2)), 3, 3, 1, CAST(15.00 AS Decimal(5, 2)), 0, N'Игровой набор «Стройплощадка Кран-Паркс Junion» — это большая игрушечная парковка с деревянными машинками и настоящим подъёмным краном, придуманная в Яндексе настоящими родителями.', N'images/6.jpg')
INSERT [dbo].[Products] ([ProductID], [Article], [ProductName], [UnitID], [Price], [SupplierID], [ManufacturerID], [CategoryID], [Discount], [StockQuantity], [Description], [PhotoPath]) VALUES (7, N'S72AM3', N'Синтезатор детский с микрофоном 61 клавиша', 1, CAST(1749.00 AS Decimal(18, 2)), 4, 3, 3, CAST(10.00 AS Decimal(5, 2)), 35, N'Откройте для ребенка дверь в мир музыки с детским синтезатором! Этот компактный инструмент с микрофоном станет верным другом для юных музыкантов, помогая им развивать творческий потенциал и получать удовольствие от игры.', N'images/7.jpg')
INSERT [dbo].[Products] ([ProductID], [Article], [ProductName], [UnitID], [Price], [SupplierID], [ManufacturerID], [CategoryID], [Discount], [StockQuantity], [Description], [PhotoPath]) VALUES (8, N'2G3280', N'Деревянный игровой набор JUNION Стройплощадка "Кран-Паркс" с подъёмным, строительным краном и машинками, 18 предметов, подвижные элементы', 1, CAST(1624.00 AS Decimal(18, 2)), 5, 3, 1, CAST(9.00 AS Decimal(5, 2)), 20, N'Игровой набор «Стройплощадка Кран-Паркс Junion» — это большая игрушечная парковка с деревянными машинками и настоящим подъёмным краном, придуманная в Яндексе настоящими родителями.', N'images/8.jpg')
INSERT [dbo].[Products] ([ProductID], [Article], [ProductName], [UnitID], [Price], [SupplierID], [ManufacturerID], [CategoryID], [Discount], [StockQuantity], [Description], [PhotoPath]) VALUES (9, N'MIO8YV', N'Музыкальная игрушка интерактивная Пульт, детский прорезыватель для малышей', 1, CAST(305.00 AS Decimal(18, 2)), 5, 2, 3, CAST(9.00 AS Decimal(5, 2)), 31, N'Музыкальная игрушка интерактивная Пульт, детский прорезыватель для малышей', N'images/9.jpg')
INSERT [dbo].[Products] ([ProductID], [Article], [ProductName], [UnitID], [Price], [SupplierID], [ManufacturerID], [CategoryID], [Discount], [StockQuantity], [Description], [PhotoPath]) VALUES (10, N'UER2QD', N'Большой набор опытов и экспериментов для детей 14 в 1', 1, CAST(2506.00 AS Decimal(18, 2)), 5, 2, 1, CAST(8.00 AS Decimal(5, 2)), 27, N'Большой набор опытов и экспериментов для детей 14 в 1', N'images/10.jpg')
SET IDENTITY_INSERT [dbo].[Products] OFF
GO
SET IDENTITY_INSERT [dbo].[Roles] ON 

INSERT [dbo].[Roles] ([RoleID], [RoleName]) VALUES (3, N'Авторизированный клиент')
INSERT [dbo].[Roles] ([RoleID], [RoleName]) VALUES (1, N'Администратор')
INSERT [dbo].[Roles] ([RoleID], [RoleName]) VALUES (2, N'Менеджер')
SET IDENTITY_INSERT [dbo].[Roles] OFF
GO
SET IDENTITY_INSERT [dbo].[Suppliers] ON 

INSERT [dbo].[Suppliers] ([SupplierID], [SupplierName]) VALUES (4, N'CHILITOY')
INSERT [dbo].[Suppliers] ([SupplierID], [SupplierName]) VALUES (3, N'Knauf')
INSERT [dbo].[Suppliers] ([SupplierID], [SupplierName]) VALUES (1, N'Pikeshop')
INSERT [dbo].[Suppliers] ([SupplierID], [SupplierName]) VALUES (2, N'Playbig')
INSERT [dbo].[Suppliers] ([SupplierID], [SupplierName]) VALUES (5, N'Vinylon')
SET IDENTITY_INSERT [dbo].[Suppliers] OFF
GO
SET IDENTITY_INSERT [dbo].[Units] ON 

INSERT [dbo].[Units] ([UnitID], [UnitName]) VALUES (1, N'шт.')
SET IDENTITY_INSERT [dbo].[Units] OFF
GO
SET IDENTITY_INSERT [dbo].[Users] ON 

INSERT [dbo].[Users] ([UserID], [RoleID], [FullName], [Login], [Password]) VALUES (1, 1, N'Ворсин Петр Евгеньевич', N'94d5ous@gmail.com', N'uzWC67')
INSERT [dbo].[Users] ([UserID], [RoleID], [FullName], [Login], [Password]) VALUES (2, 1, N'Старикова Елена Павловна', N'uth4iz@mail.com', N'2L6KZG')
INSERT [dbo].[Users] ([UserID], [RoleID], [FullName], [Login], [Password]) VALUES (3, 1, N'Одинцов Серафим Артёмович', N'yzls62@outlook.com', N'JlFRCZ')
INSERT [dbo].[Users] ([UserID], [RoleID], [FullName], [Login], [Password]) VALUES (4, 2, N'Михайлюк Анна Вячеславовна', N'1diph5e@tutanota.com', N'8ntwUp')
INSERT [dbo].[Users] ([UserID], [RoleID], [FullName], [Login], [Password]) VALUES (5, 2, N'Ситдикова Елена Анатольевна', N'tjde7c@yahoo.com', N'YOyhfR')
INSERT [dbo].[Users] ([UserID], [RoleID], [FullName], [Login], [Password]) VALUES (6, 2, N'Никифорова Весения Николаевна', N'wpmrc3do@tutanota.com', N'RSbvHv')
INSERT [dbo].[Users] ([UserID], [RoleID], [FullName], [Login], [Password]) VALUES (7, 3, N'Степанов Михаил Артёмович', N'5d4zbu@tutanota.com', N'rwVDh9')
INSERT [dbo].[Users] ([UserID], [RoleID], [FullName], [Login], [Password]) VALUES (8, 3, N'Ворсин Петр Евгеньевич', N'ptec8ym@yahoo.com', N'LdNyos')
INSERT [dbo].[Users] ([UserID], [RoleID], [FullName], [Login], [Password]) VALUES (9, 3, N'Старикова Елена Павловна', N'1qz4kw@mail.com', N'gynQMT')
INSERT [dbo].[Users] ([UserID], [RoleID], [FullName], [Login], [Password]) VALUES (10, 3, N'Сазонов Руслан Германович', N'4np6se@mail.com', N'AtnDjr')
SET IDENTITY_INSERT [dbo].[Users] OFF
GO
SET ANSI_PADDING ON
GO
/****** Объект:  Index [UQ_Categories_CategoryName]    Дата создания скрипта: 12.12.2026 2:52:00 ******/ 
ALTER TABLE [dbo].[Categories] ADD  CONSTRAINT [UQ_Categories_CategoryName] UNIQUE NONCLUSTERED 
(
	[CategoryName] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Объект:  Index [UQ_Manufacturers_ManufacturerName]    Дата создания скрипта: 12.12.2026 2:52:00 ******/ 
ALTER TABLE [dbo].[Manufacturers] ADD  CONSTRAINT [UQ_Manufacturers_ManufacturerName] UNIQUE NONCLUSTERED 
(
	[ManufacturerName] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Объект:  Index [UQ_OrderItems_Order_Product]    Дата создания скрипта: 12.12.2026 2:52:00 ******/ 
ALTER TABLE [dbo].[OrderItems] ADD  CONSTRAINT [UQ_OrderItems_Order_Product] UNIQUE NONCLUSTERED 
(
	[OrderID] ASC,
	[ProductID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Объект:  Index [UQ_OrderStatuses_StatusName]    Дата создания скрипта: 12.12.2026 2:52:00 ******/ 
ALTER TABLE [dbo].[OrderStatuses] ADD  CONSTRAINT [UQ_OrderStatuses_StatusName] UNIQUE NONCLUSTERED 
(
	[StatusName] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Объект:  Index [UQ_PickupPoints_Address]    Дата создания скрипта: 12.12.2026 2:52:00 ******/ 
ALTER TABLE [dbo].[PickupPoints] ADD  CONSTRAINT [UQ_PickupPoints_Address] UNIQUE NONCLUSTERED 
(
	[Address] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Объект:  Index [UQ_Products_Article]    Дата создания скрипта: 12.12.2026 2:52:00 ******/ 
ALTER TABLE [dbo].[Products] ADD  CONSTRAINT [UQ_Products_Article] UNIQUE NONCLUSTERED 
(
	[Article] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Объект:  Index [UQ_Roles_RoleName]    Дата создания скрипта: 12.12.2026 2:52:00 ******/ 
ALTER TABLE [dbo].[Roles] ADD  CONSTRAINT [UQ_Roles_RoleName] UNIQUE NONCLUSTERED 
(
	[RoleName] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Объект:  Index [UQ_Suppliers_SupplierName]    Дата создания скрипта: 12.12.2026 2:52:00 ******/ 
ALTER TABLE [dbo].[Suppliers] ADD  CONSTRAINT [UQ_Suppliers_SupplierName] UNIQUE NONCLUSTERED 
(
	[SupplierName] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Объект:  Index [UQ_Units_UnitName]    Дата создания скрипта: 12.12.2026 2:52:00 ******/ 
ALTER TABLE [dbo].[Units] ADD  CONSTRAINT [UQ_Units_UnitName] UNIQUE NONCLUSTERED 
(
	[UnitName] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Объект:  Index [UQ_Users_Login]    Дата создания скрипта: 12.12.2026 2:52:00 ******/ 
ALTER TABLE [dbo].[Users] ADD  CONSTRAINT [UQ_Users_Login] UNIQUE NONCLUSTERED 
(
	[Login] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
ALTER TABLE [dbo].[OrderItems]  WITH CHECK ADD  CONSTRAINT [FK_OrderItems_Orders] FOREIGN KEY([OrderID])
REFERENCES [dbo].[Orders] ([OrderID])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[OrderItems] CHECK CONSTRAINT [FK_OrderItems_Orders]
GO
ALTER TABLE [dbo].[OrderItems]  WITH CHECK ADD  CONSTRAINT [FK_OrderItems_Products] FOREIGN KEY([ProductID])
REFERENCES [dbo].[Products] ([ProductID])
GO
ALTER TABLE [dbo].[OrderItems] CHECK CONSTRAINT [FK_OrderItems_Products]
GO
ALTER TABLE [dbo].[Orders]  WITH CHECK ADD  CONSTRAINT [FK_Orders_OrderStatuses] FOREIGN KEY([OrderStatusID])
REFERENCES [dbo].[OrderStatuses] ([OrderStatusID])
GO
ALTER TABLE [dbo].[Orders] CHECK CONSTRAINT [FK_Orders_OrderStatuses]
GO
ALTER TABLE [dbo].[Orders]  WITH CHECK ADD  CONSTRAINT [FK_Orders_PickupPoints] FOREIGN KEY([PickupPointID])
REFERENCES [dbo].[PickupPoints] ([PickupPointID])
GO
ALTER TABLE [dbo].[Orders] CHECK CONSTRAINT [FK_Orders_PickupPoints]
GO
ALTER TABLE [dbo].[Orders]  WITH CHECK ADD  CONSTRAINT [FK_Orders_Users] FOREIGN KEY([UserID])
REFERENCES [dbo].[Users] ([UserID])
GO
ALTER TABLE [dbo].[Orders] CHECK CONSTRAINT [FK_Orders_Users]
GO
ALTER TABLE [dbo].[Products]  WITH CHECK ADD  CONSTRAINT [FK_Products_Categories] FOREIGN KEY([CategoryID])
REFERENCES [dbo].[Categories] ([CategoryID])
GO
ALTER TABLE [dbo].[Products] CHECK CONSTRAINT [FK_Products_Categories]
GO
ALTER TABLE [dbo].[Products]  WITH CHECK ADD  CONSTRAINT [FK_Products_Manufacturers] FOREIGN KEY([ManufacturerID])
REFERENCES [dbo].[Manufacturers] ([ManufacturerID])
GO
ALTER TABLE [dbo].[Products] CHECK CONSTRAINT [FK_Products_Manufacturers]
GO
ALTER TABLE [dbo].[Products]  WITH CHECK ADD  CONSTRAINT [FK_Products_Suppliers] FOREIGN KEY([SupplierID])
REFERENCES [dbo].[Suppliers] ([SupplierID])
GO
ALTER TABLE [dbo].[Products] CHECK CONSTRAINT [FK_Products_Suppliers]
GO
ALTER TABLE [dbo].[Products]  WITH CHECK ADD  CONSTRAINT [FK_Products_Units] FOREIGN KEY([UnitID])
REFERENCES [dbo].[Units] ([UnitID])
GO
ALTER TABLE [dbo].[Products] CHECK CONSTRAINT [FK_Products_Units]
GO
ALTER TABLE [dbo].[Users]  WITH CHECK ADD  CONSTRAINT [FK_Users_Roles] FOREIGN KEY([RoleID])
REFERENCES [dbo].[Roles] ([RoleID])
GO
ALTER TABLE [dbo].[Users] CHECK CONSTRAINT [FK_Users_Roles]
GO
ALTER TABLE [dbo].[OrderItems]  WITH CHECK ADD  CONSTRAINT [CK_OrderItems_Quantity] CHECK  (([Quantity]>(0)))
GO
ALTER TABLE [dbo].[OrderItems] CHECK CONSTRAINT [CK_OrderItems_Quantity]
GO
ALTER TABLE [dbo].[Orders]  WITH CHECK ADD  CONSTRAINT [CK_Orders_DeliveryDate] CHECK  (([DeliveryDate]>=[OrderDate]))
GO
ALTER TABLE [dbo].[Orders] CHECK CONSTRAINT [CK_Orders_DeliveryDate]
GO
ALTER TABLE [dbo].[Products]  WITH CHECK ADD  CONSTRAINT [CK_Products_Discount] CHECK  (([Discount]>=(0) AND [Discount]<=(100)))
GO
ALTER TABLE [dbo].[Products] CHECK CONSTRAINT [CK_Products_Discount]
GO
ALTER TABLE [dbo].[Products]  WITH CHECK ADD  CONSTRAINT [CK_Products_Price] CHECK  (([Price]>=(0)))
GO
ALTER TABLE [dbo].[Products] CHECK CONSTRAINT [CK_Products_Price]
GO
ALTER TABLE [dbo].[Products]  WITH CHECK ADD  CONSTRAINT [CK_Products_StockQuantity] CHECK  (([StockQuantity]>=(0)))
GO
ALTER TABLE [dbo].[Products] CHECK CONSTRAINT [CK_Products_StockQuantity]
GO
USE [master]
GO
ALTER DATABASE [UP02_01_ToysDB] SET  READ_WRITE 
GO
