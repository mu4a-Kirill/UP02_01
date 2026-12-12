USE [master]
GO
/****** Объект:  Database [UP02_01_StroyDB]    Дата создания скрипта: 12.12.2026 4:24:43 ******/ 
CREATE DATABASE [UP02_01_StroyDB]
 CONTAINMENT = NONE
 ON  PRIMARY 
( NAME = N'UP02_01_StroyDB', FILENAME = N'C:\Program Files\Microsoft SQL Server\MSSQL16.SQLEXPRESS\MSSQL\DATA\UP02_01_StroyDB.mdf' , SIZE = 8192KB , MAXSIZE = UNLIMITED, FILEGROWTH = 65536KB )
 LOG ON 
( NAME = N'UP02_01_StroyDB_log', FILENAME = N'C:\Program Files\Microsoft SQL Server\MSSQL16.SQLEXPRESS\MSSQL\DATA\UP02_01_StroyDB_log.ldf' , SIZE = 8192KB , MAXSIZE = 2048GB , FILEGROWTH = 65536KB )
 WITH CATALOG_COLLATION = DATABASE_DEFAULT, LEDGER = OFF
GO
ALTER DATABASE [UP02_01_StroyDB] SET COMPATIBILITY_LEVEL = 160
GO
IF (1 = FULLTEXTSERVICEPROPERTY('IsFullTextInstalled'))
begin
EXEC [UP02_01_StroyDB].[dbo].[sp_fulltext_database] @action = 'enable'
end
GO
ALTER DATABASE [UP02_01_StroyDB] SET ANSI_NULL_DEFAULT OFF 
GO
ALTER DATABASE [UP02_01_StroyDB] SET ANSI_NULLS OFF 
GO
ALTER DATABASE [UP02_01_StroyDB] SET ANSI_PADDING OFF 
GO
ALTER DATABASE [UP02_01_StroyDB] SET ANSI_WARNINGS OFF 
GO
ALTER DATABASE [UP02_01_StroyDB] SET ARITHABORT OFF 
GO
ALTER DATABASE [UP02_01_StroyDB] SET AUTO_CLOSE OFF 
GO
ALTER DATABASE [UP02_01_StroyDB] SET AUTO_SHRINK OFF 
GO
ALTER DATABASE [UP02_01_StroyDB] SET AUTO_UPDATE_STATISTICS ON 
GO
ALTER DATABASE [UP02_01_StroyDB] SET CURSOR_CLOSE_ON_COMMIT OFF 
GO
ALTER DATABASE [UP02_01_StroyDB] SET CURSOR_DEFAULT  GLOBAL 
GO
ALTER DATABASE [UP02_01_StroyDB] SET CONCAT_NULL_YIELDS_NULL OFF 
GO
ALTER DATABASE [UP02_01_StroyDB] SET NUMERIC_ROUNDABORT OFF 
GO
ALTER DATABASE [UP02_01_StroyDB] SET QUOTED_IDENTIFIER OFF 
GO
ALTER DATABASE [UP02_01_StroyDB] SET RECURSIVE_TRIGGERS OFF 
GO
ALTER DATABASE [UP02_01_StroyDB] SET  DISABLE_BROKER 
GO
ALTER DATABASE [UP02_01_StroyDB] SET AUTO_UPDATE_STATISTICS_ASYNC OFF 
GO
ALTER DATABASE [UP02_01_StroyDB] SET DATE_CORRELATION_OPTIMIZATION OFF 
GO
ALTER DATABASE [UP02_01_StroyDB] SET TRUSTWORTHY OFF 
GO
ALTER DATABASE [UP02_01_StroyDB] SET ALLOW_SNAPSHOT_ISOLATION OFF 
GO
ALTER DATABASE [UP02_01_StroyDB] SET PARAMETERIZATION SIMPLE 
GO
ALTER DATABASE [UP02_01_StroyDB] SET READ_COMMITTED_SNAPSHOT OFF 
GO
ALTER DATABASE [UP02_01_StroyDB] SET HONOR_BROKER_PRIORITY OFF 
GO
ALTER DATABASE [UP02_01_StroyDB] SET RECOVERY SIMPLE 
GO
ALTER DATABASE [UP02_01_StroyDB] SET  MULTI_USER 
GO
ALTER DATABASE [UP02_01_StroyDB] SET PAGE_VERIFY CHECKSUM  
GO
ALTER DATABASE [UP02_01_StroyDB] SET DB_CHAINING OFF 
GO
ALTER DATABASE [UP02_01_StroyDB] SET FILESTREAM( NON_TRANSACTED_ACCESS = OFF ) 
GO
ALTER DATABASE [UP02_01_StroyDB] SET TARGET_RECOVERY_TIME = 60 SECONDS 
GO
ALTER DATABASE [UP02_01_StroyDB] SET DELAYED_DURABILITY = DISABLED 
GO
ALTER DATABASE [UP02_01_StroyDB] SET ACCELERATED_DATABASE_RECOVERY = OFF  
GO
ALTER DATABASE [UP02_01_StroyDB] SET QUERY_STORE = ON
GO
ALTER DATABASE [UP02_01_StroyDB] SET QUERY_STORE (OPERATION_MODE = READ_WRITE, CLEANUP_POLICY = (STALE_QUERY_THRESHOLD_DAYS = 30), DATA_FLUSH_INTERVAL_SECONDS = 900, INTERVAL_LENGTH_MINUTES = 60, MAX_STORAGE_SIZE_MB = 1000, QUERY_CAPTURE_MODE = AUTO, SIZE_BASED_CLEANUP_MODE = AUTO, MAX_PLANS_PER_QUERY = 200, WAIT_STATS_CAPTURE_MODE = ON)
GO
USE [UP02_01_StroyDB]
GO
/****** Объект:  Table [dbo].[Categories]    Дата создания скрипта: 12.12.2026 4:24:43 ******/ 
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
/****** Объект:  Table [dbo].[Manufacturers]    Дата создания скрипта: 12.12.2026 4:24:43 ******/ 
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
/****** Объект:  Table [dbo].[OrderItems]    Дата создания скрипта: 12.12.2026 4:24:43 ******/ 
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
/****** Объект:  Table [dbo].[Orders]    Дата создания скрипта: 12.12.2026 4:24:43 ******/ 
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
/****** Объект:  Table [dbo].[OrderStatuses]    Дата создания скрипта: 12.12.2026 4:24:43 ******/ 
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
/****** Объект:  Table [dbo].[PickupPoints]    Дата создания скрипта: 12.12.2026 4:24:43 ******/ 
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
/****** Объект:  Table [dbo].[Products]    Дата создания скрипта: 12.12.2026 4:24:43 ******/ 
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
/****** Объект:  Table [dbo].[Roles]    Дата создания скрипта: 12.12.2026 4:24:43 ******/ 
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
/****** Объект:  Table [dbo].[Suppliers]    Дата создания скрипта: 12.12.2026 4:24:43 ******/ 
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
/****** Объект:  Table [dbo].[Units]    Дата создания скрипта: 12.12.2026 4:24:43 ******/ 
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
/****** Объект:  Table [dbo].[Users]    Дата создания скрипта: 12.12.2026 4:24:43 ******/ 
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

INSERT [dbo].[Categories] ([CategoryID], [CategoryName]) VALUES (5, N'Защита лица, глаз, головы')
INSERT [dbo].[Categories] ([CategoryID], [CategoryName]) VALUES (1, N'Общестроительные материалы')
INSERT [dbo].[Categories] ([CategoryID], [CategoryName]) VALUES (4, N'Ручной инструмент')
INSERT [dbo].[Categories] ([CategoryID], [CategoryName]) VALUES (2, N'Стеновые и фасадные материалы')
INSERT [dbo].[Categories] ([CategoryID], [CategoryName]) VALUES (3, N'Сухие строительные смеси и гидроизоляция')
SET IDENTITY_INSERT [dbo].[Categories] OFF
GO
SET IDENTITY_INSERT [dbo].[Manufacturers] ON 

INSERT [dbo].[Manufacturers] ([ManufacturerID], [ManufacturerName]) VALUES (11, N'Armero')
INSERT [dbo].[Manufacturers] ([ManufacturerID], [ManufacturerName]) VALUES (17, N'Delta')
INSERT [dbo].[Manufacturers] ([ManufacturerID], [ManufacturerName]) VALUES (10, N'Hesler')
INSERT [dbo].[Manufacturers] ([ManufacturerID], [ManufacturerName]) VALUES (16, N'Husqvarna')
INSERT [dbo].[Manufacturers] ([ManufacturerID], [ManufacturerName]) VALUES (13, N'KILIMGRIN')
INSERT [dbo].[Manufacturers] ([ManufacturerID], [ManufacturerName]) VALUES (3, N'Knauf')
INSERT [dbo].[Manufacturers] ([ManufacturerID], [ManufacturerName]) VALUES (4, N'MixMaster')
INSERT [dbo].[Manufacturers] ([ManufacturerID], [ManufacturerName]) VALUES (15, N'RUIZ')
INSERT [dbo].[Manufacturers] ([ManufacturerID], [ManufacturerName]) VALUES (7, N'Vinylon')
INSERT [dbo].[Manufacturers] ([ManufacturerID], [ManufacturerName]) VALUES (9, N'Weber')
INSERT [dbo].[Manufacturers] ([ManufacturerID], [ManufacturerName]) VALUES (12, N'Wenzo Roma')
INSERT [dbo].[Manufacturers] ([ManufacturerID], [ManufacturerName]) VALUES (6, N'ВОЛМА')
INSERT [dbo].[Manufacturers] ([ManufacturerID], [ManufacturerName]) VALUES (2, N'Изостронг')
INSERT [dbo].[Manufacturers] ([ManufacturerID], [ManufacturerName]) VALUES (14, N'Исток')
INSERT [dbo].[Manufacturers] ([ManufacturerID], [ManufacturerName]) VALUES (5, N'ЛСР')
INSERT [dbo].[Manufacturers] ([ManufacturerID], [ManufacturerName]) VALUES (1, N'М500')
INSERT [dbo].[Manufacturers] ([ManufacturerID], [ManufacturerName]) VALUES (8, N'Павловский завод')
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
INSERT [dbo].[OrderItems] ([OrderItemID], [OrderID], [ProductID], [Quantity]) VALUES (11, 6, 11, 1)
INSERT [dbo].[OrderItems] ([OrderItemID], [OrderID], [ProductID], [Quantity]) VALUES (12, 6, 12, 1)
INSERT [dbo].[OrderItems] ([OrderItemID], [OrderID], [ProductID], [Quantity]) VALUES (13, 7, 13, 10)
INSERT [dbo].[OrderItems] ([OrderItemID], [OrderID], [ProductID], [Quantity]) VALUES (14, 7, 14, 10)
INSERT [dbo].[OrderItems] ([OrderItemID], [OrderID], [ProductID], [Quantity]) VALUES (15, 8, 15, 5)
INSERT [dbo].[OrderItems] ([OrderItemID], [OrderID], [ProductID], [Quantity]) VALUES (16, 8, 16, 4)
INSERT [dbo].[OrderItems] ([OrderItemID], [OrderID], [ProductID], [Quantity]) VALUES (17, 9, 17, 5)
INSERT [dbo].[OrderItems] ([OrderItemID], [OrderID], [ProductID], [Quantity]) VALUES (18, 9, 18, 1)
INSERT [dbo].[OrderItems] ([OrderItemID], [OrderID], [ProductID], [Quantity]) VALUES (19, 10, 19, 5)
INSERT [dbo].[OrderItems] ([OrderItemID], [OrderID], [ProductID], [Quantity]) VALUES (20, 10, 20, 5)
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

INSERT [dbo].[Products] ([ProductID], [Article], [ProductName], [UnitID], [Price], [SupplierID], [ManufacturerID], [CategoryID], [Discount], [StockQuantity], [Description], [PhotoPath]) VALUES (1, N'PMEZMH', N'Цемент', 1, CAST(440.00 AS Decimal(18, 2)), 1, 1, 1, CAST(8.00 AS Decimal(5, 2)), 34, N'Цемент Евроцемент М500 Д0 ЦЕМ I 42,5 50 кг', N'images/pmezmh.jpg')
INSERT [dbo].[Products] ([ProductID], [Article], [ProductName], [UnitID], [Price], [SupplierID], [ManufacturerID], [CategoryID], [Discount], [StockQuantity], [Description], [PhotoPath]) VALUES (2, N'BPV4MM', N'Пленка техническая', 1, CAST(8.00 AS Decimal(18, 2)), 2, 2, 1, CAST(8.00 AS Decimal(5, 2)), 2, N'Пленка техническая полиэтиленовая Изостронг 60 мк 3 м рукав 1,5 м, пог.м', N'images/bpv4mm.jpg')
INSERT [dbo].[Products] ([ProductID], [Article], [ProductName], [UnitID], [Price], [SupplierID], [ManufacturerID], [CategoryID], [Discount], [StockQuantity], [Description], [PhotoPath]) VALUES (3, N'JVL42J', N'Пленка техническая', 1, CAST(13.00 AS Decimal(18, 2)), 2, 2, 1, CAST(4.00 AS Decimal(5, 2)), 34, N'Пленка техническая полиэтиленовая Изостронг 100 мк 3 м рукав 1,5 м, пог.м', N'images/jvl42j.jpg')
INSERT [dbo].[Products] ([ProductID], [Article], [ProductName], [UnitID], [Price], [SupplierID], [ManufacturerID], [CategoryID], [Discount], [StockQuantity], [Description], [PhotoPath]) VALUES (4, N'F895RB', N'Песок строительный', 1, CAST(102.00 AS Decimal(18, 2)), 3, 3, 1, CAST(6.00 AS Decimal(5, 2)), 7, N'Песок строительный 50 кг', N'images/f895rb.jpg')
INSERT [dbo].[Products] ([ProductID], [Article], [ProductName], [UnitID], [Price], [SupplierID], [ManufacturerID], [CategoryID], [Discount], [StockQuantity], [Description], [PhotoPath]) VALUES (5, N'3XBOTN', N'Керамзит фракция', 1, CAST(110.00 AS Decimal(18, 2)), 4, 4, 1, CAST(5.00 AS Decimal(5, 2)), 21, N'Керамзит фракция 10-20 мм 0,05 куб.м', N'images/3xbotn.jpg')
INSERT [dbo].[Products] ([ProductID], [Article], [ProductName], [UnitID], [Price], [SupplierID], [ManufacturerID], [CategoryID], [Discount], [StockQuantity], [Description], [PhotoPath]) VALUES (6, N'3L7RCZ', N'Газобетон', 1, CAST(7400.00 AS Decimal(18, 2)), 5, 5, 2, CAST(2.00 AS Decimal(5, 2)), 20, N'Газобетон ЛСР 100х250х625 мм D400', N'images/3l7rcz.jpg')
INSERT [dbo].[Products] ([ProductID], [Article], [ProductName], [UnitID], [Price], [SupplierID], [ManufacturerID], [CategoryID], [Discount], [StockQuantity], [Description], [PhotoPath]) VALUES (7, N'S72AM3', N'Пазогребневая плита', 1, CAST(500.00 AS Decimal(18, 2)), 6, 6, 2, CAST(5.00 AS Decimal(5, 2)), 35, N'Пазогребневая плита ВОЛМА Гидро 667х500х80 мм полнотелая', N'images/s72am3.jpg')
INSERT [dbo].[Products] ([ProductID], [Article], [ProductName], [UnitID], [Price], [SupplierID], [ManufacturerID], [CategoryID], [Discount], [StockQuantity], [Description], [PhotoPath]) VALUES (8, N'2G3280', N'Угол наружный', 1, CAST(795.00 AS Decimal(18, 2)), 7, 7, 2, CAST(9.00 AS Decimal(5, 2)), 20, N'Угол наружный Vinylon 3050 мм серо-голубой', N'images/2g3280.jpg')
INSERT [dbo].[Products] ([ProductID], [Article], [ProductName], [UnitID], [Price], [SupplierID], [ManufacturerID], [CategoryID], [Discount], [StockQuantity], [Description], [PhotoPath]) VALUES (9, N'MIO8YV', N'Кирпич', 1, CAST(30.00 AS Decimal(18, 2)), 6, 6, 2, CAST(9.00 AS Decimal(5, 2)), 31, N'Кирпич рядовой Боровичи полнотелый М150 250х120х65 мм 1NF', N'images/mio8yv.jpg')
INSERT [dbo].[Products] ([ProductID], [Article], [ProductName], [UnitID], [Price], [SupplierID], [ManufacturerID], [CategoryID], [Discount], [StockQuantity], [Description], [PhotoPath]) VALUES (10, N'UER2QD', N'Скоба для пазогребневой плиты', 1, CAST(25.00 AS Decimal(18, 2)), 3, 3, 2, CAST(8.00 AS Decimal(5, 2)), 27, N'Скоба для пазогребневой плиты Knauf С1 120х100 мм', N'images/uer2qd.jpg')
INSERT [dbo].[Products] ([ProductID], [Article], [ProductName], [UnitID], [Price], [SupplierID], [ManufacturerID], [CategoryID], [Discount], [StockQuantity], [Description], [PhotoPath]) VALUES (11, N'ZR70B4', N'Кирпич', 1, CAST(16.00 AS Decimal(18, 2)), 8, 8, 2, CAST(3.00 AS Decimal(5, 2)), 0, N'Кирпич рядовой силикатный Павловский завод полнотелый М200 250х120х65 мм 1NF', NULL)
INSERT [dbo].[Products] ([ProductID], [Article], [ProductName], [UnitID], [Price], [SupplierID], [ManufacturerID], [CategoryID], [Discount], [StockQuantity], [Description], [PhotoPath]) VALUES (12, N'LPDDM4', N'Штукатурка гипсовая', 1, CAST(500.00 AS Decimal(18, 2)), 3, 3, 3, CAST(6.00 AS Decimal(5, 2)), 38, N'Штукатурка гипсовая Knauf Ротбанд 30 кг', NULL)
INSERT [dbo].[Products] ([ProductID], [Article], [ProductName], [UnitID], [Price], [SupplierID], [ManufacturerID], [CategoryID], [Discount], [StockQuantity], [Description], [PhotoPath]) VALUES (13, N'LQ48MW', N'Штукатурка гипсовая', 1, CAST(462.00 AS Decimal(18, 2)), 9, 9, 3, CAST(6.00 AS Decimal(5, 2)), 33, N'Штукатурка гипсовая Knauf МП-75 машинная 30 кг', NULL)
INSERT [dbo].[Products] ([ProductID], [Article], [ProductName], [UnitID], [Price], [SupplierID], [ManufacturerID], [CategoryID], [Discount], [StockQuantity], [Description], [PhotoPath]) VALUES (14, N'O43COU', N'Шпаклевка', 1, CAST(750.00 AS Decimal(18, 2)), 6, 6, 3, CAST(1.00 AS Decimal(5, 2)), 16, N'Шпаклевка полимерная Weber.vetonit LR + для сухих помещений белая 20 кг', NULL)
INSERT [dbo].[Products] ([ProductID], [Article], [ProductName], [UnitID], [Price], [SupplierID], [ManufacturerID], [CategoryID], [Discount], [StockQuantity], [Description], [PhotoPath]) VALUES (15, N'M26EXW', N'Клей для плитки, керамогранита и камня', 1, CAST(340.00 AS Decimal(18, 2)), 3, 3, 3, CAST(8.00 AS Decimal(5, 2)), 0, N'Клей для плитки, керамогранита и камня Крепс Усиленный серый (класс С1) 25 кг', NULL)
INSERT [dbo].[Products] ([ProductID], [Article], [ProductName], [UnitID], [Price], [SupplierID], [ManufacturerID], [CategoryID], [Discount], [StockQuantity], [Description], [PhotoPath]) VALUES (16, N'K0YACK', N'Смесь цементно-песчаная', 1, CAST(160.00 AS Decimal(18, 2)), 4, 4, 3, CAST(8.00 AS Decimal(5, 2)), 19, N'Смесь цементно-песчаная (ЦПС) 300 по ТУ MixMaster Универсал 25 кг', NULL)
INSERT [dbo].[Products] ([ProductID], [Article], [ProductName], [UnitID], [Price], [SupplierID], [ManufacturerID], [CategoryID], [Discount], [StockQuantity], [Description], [PhotoPath]) VALUES (17, N'ASPXSG', N'Ровнитель', 1, CAST(711.00 AS Decimal(18, 2)), 9, 9, 3, CAST(10.00 AS Decimal(5, 2)), 20, N'Ровнитель (наливной пол) финишный Weber.vetonit 4100 самовыравнивающийся высокопрочный 20 кг', NULL)
INSERT [dbo].[Products] ([ProductID], [Article], [ProductName], [UnitID], [Price], [SupplierID], [ManufacturerID], [CategoryID], [Discount], [StockQuantity], [Description], [PhotoPath]) VALUES (18, N'ZKQ5FF', N'Лезвие для ножа', 1, CAST(65.00 AS Decimal(18, 2)), 10, 10, 4, CAST(6.00 AS Decimal(5, 2)), 6, N'Лезвие для ножа Hesler 18 мм прямое (10 шт.)', NULL)
INSERT [dbo].[Products] ([ProductID], [Article], [ProductName], [UnitID], [Price], [SupplierID], [ManufacturerID], [CategoryID], [Discount], [StockQuantity], [Description], [PhotoPath]) VALUES (19, N'4WZEOT', N'Лезвие для ножа', 1, CAST(110.00 AS Decimal(18, 2)), 11, 11, 4, CAST(6.00 AS Decimal(5, 2)), 17, N'Лезвие для ножа Armero 18 мм прямое (10 шт.)', NULL)
INSERT [dbo].[Products] ([ProductID], [Article], [ProductName], [UnitID], [Price], [SupplierID], [ManufacturerID], [CategoryID], [Discount], [StockQuantity], [Description], [PhotoPath]) VALUES (20, N'4JR1HN', N'Шпатель', 1, CAST(26.00 AS Decimal(18, 2)), 10, 10, 4, CAST(6.00 AS Decimal(5, 2)), 7, N'Шпатель малярный 100 мм с пластиковой ручкой', NULL)
INSERT [dbo].[Products] ([ProductID], [Article], [ProductName], [UnitID], [Price], [SupplierID], [ManufacturerID], [CategoryID], [Discount], [StockQuantity], [Description], [PhotoPath]) VALUES (21, N'Z3XFSP', N'Нож строительный', 1, CAST(63.00 AS Decimal(18, 2)), 10, 10, 4, CAST(8.00 AS Decimal(5, 2)), 5, N'Нож строительный Hesler 18 мм с ломающимся лезвием пластиковый корпус', NULL)
INSERT [dbo].[Products] ([ProductID], [Article], [ProductName], [UnitID], [Price], [SupplierID], [ManufacturerID], [CategoryID], [Discount], [StockQuantity], [Description], [PhotoPath]) VALUES (22, N'I6MH89', N'Валик', 1, CAST(326.00 AS Decimal(18, 2)), 12, 12, 4, CAST(12.00 AS Decimal(5, 2)), 3, N'Валик Wenzo Roma полиакрил 250 мм ворс 18 мм для красок грунтов и антисептиков на водной основе с рукояткой', NULL)
INSERT [dbo].[Products] ([ProductID], [Article], [ProductName], [UnitID], [Price], [SupplierID], [ManufacturerID], [CategoryID], [Discount], [StockQuantity], [Description], [PhotoPath]) VALUES (23, N'83M5ME', N'Кисть', 1, CAST(122.00 AS Decimal(18, 2)), 11, 11, 4, CAST(9.00 AS Decimal(5, 2)), 26, N'Кисть плоская смешанная щетина 100х12 мм для красок и антисептиков на водной основе', NULL)
INSERT [dbo].[Products] ([ProductID], [Article], [ProductName], [UnitID], [Price], [SupplierID], [ManufacturerID], [CategoryID], [Discount], [StockQuantity], [Description], [PhotoPath]) VALUES (24, N'61PGH3', N'Очки защитные', 1, CAST(184.00 AS Decimal(18, 2)), 13, 13, 5, CAST(6.00 AS Decimal(5, 2)), 25, N'Очки защитные Delta Plus KILIMANDJARO (KILIMGRIN) открытые с прозрачными линзами', NULL)
INSERT [dbo].[Products] ([ProductID], [Article], [ProductName], [UnitID], [Price], [SupplierID], [ManufacturerID], [CategoryID], [Discount], [StockQuantity], [Description], [PhotoPath]) VALUES (25, N'GN6ICZ', N'Каска защитная', 1, CAST(154.00 AS Decimal(18, 2)), 14, 14, 5, CAST(15.00 AS Decimal(5, 2)), 8, N'Каска защитная Исток (КАС001О) оранжевая', NULL)
INSERT [dbo].[Products] ([ProductID], [Article], [ProductName], [UnitID], [Price], [SupplierID], [ManufacturerID], [CategoryID], [Discount], [StockQuantity], [Description], [PhotoPath]) VALUES (26, N'Z3LO0U', N'Очки защитные', 1, CAST(228.00 AS Decimal(18, 2)), 15, 15, 5, CAST(9.00 AS Decimal(5, 2)), 11, N'Очки защитные Delta Plus RUIZ (RUIZ1VI) закрытые с прозрачными линзами', NULL)
INSERT [dbo].[Products] ([ProductID], [Article], [ProductName], [UnitID], [Price], [SupplierID], [ManufacturerID], [CategoryID], [Discount], [StockQuantity], [Description], [PhotoPath]) VALUES (27, N'QHNOKR', N'Маска защитная', 1, CAST(251.00 AS Decimal(18, 2)), 14, 14, 5, CAST(2.00 AS Decimal(5, 2)), 22, N'Маска защитная Исток (ЩИТ001) ударопрочная и термостойкая', NULL)
INSERT [dbo].[Products] ([ProductID], [Article], [ProductName], [UnitID], [Price], [SupplierID], [ManufacturerID], [CategoryID], [Discount], [StockQuantity], [Description], [PhotoPath]) VALUES (28, N'EQ6RKO', N'Подшлемник', 1, CAST(36.00 AS Decimal(18, 2)), 16, 16, 5, CAST(17.00 AS Decimal(5, 2)), 22, N'Подшлемник для каски одноразовый', NULL)
INSERT [dbo].[Products] ([ProductID], [Article], [ProductName], [UnitID], [Price], [SupplierID], [ManufacturerID], [CategoryID], [Discount], [StockQuantity], [Description], [PhotoPath]) VALUES (29, N'81F1WG', N'Каска защитная', 1, CAST(1500.00 AS Decimal(18, 2)), 17, 17, 5, CAST(2.00 AS Decimal(5, 2)), 13, N'Каска защитная Delta Plus BASEBALL DIAMOND V UP (DIAM5UPBCFLBS) белая', NULL)
INSERT [dbo].[Products] ([ProductID], [Article], [ProductName], [UnitID], [Price], [SupplierID], [ManufacturerID], [CategoryID], [Discount], [StockQuantity], [Description], [PhotoPath]) VALUES (30, N'0YGHZ7', N'Очки защитные', 1, CAST(700.00 AS Decimal(18, 2)), 16, 16, 5, CAST(9.00 AS Decimal(5, 2)), 36, N'Очки защитные Husqvarna Clear (5449638-01) открытые с прозрачными линзами', NULL)
SET IDENTITY_INSERT [dbo].[Products] OFF
GO
SET IDENTITY_INSERT [dbo].[Roles] ON 

INSERT [dbo].[Roles] ([RoleID], [RoleName]) VALUES (3, N'Авторизированный клиент')
INSERT [dbo].[Roles] ([RoleID], [RoleName]) VALUES (1, N'Администратор')
INSERT [dbo].[Roles] ([RoleID], [RoleName]) VALUES (2, N'Менеджер')
SET IDENTITY_INSERT [dbo].[Roles] OFF
GO
SET IDENTITY_INSERT [dbo].[Suppliers] ON 

INSERT [dbo].[Suppliers] ([SupplierID], [SupplierName]) VALUES (11, N'Armero')
INSERT [dbo].[Suppliers] ([SupplierID], [SupplierName]) VALUES (17, N'Delta')
INSERT [dbo].[Suppliers] ([SupplierID], [SupplierName]) VALUES (10, N'Hesler')
INSERT [dbo].[Suppliers] ([SupplierID], [SupplierName]) VALUES (16, N'Husqvarna')
INSERT [dbo].[Suppliers] ([SupplierID], [SupplierName]) VALUES (13, N'KILIMGRIN')
INSERT [dbo].[Suppliers] ([SupplierID], [SupplierName]) VALUES (3, N'Knauf')
INSERT [dbo].[Suppliers] ([SupplierID], [SupplierName]) VALUES (4, N'MixMaster')
INSERT [dbo].[Suppliers] ([SupplierID], [SupplierName]) VALUES (15, N'RUIZ')
INSERT [dbo].[Suppliers] ([SupplierID], [SupplierName]) VALUES (7, N'Vinylon')
INSERT [dbo].[Suppliers] ([SupplierID], [SupplierName]) VALUES (9, N'Weber')
INSERT [dbo].[Suppliers] ([SupplierID], [SupplierName]) VALUES (12, N'Wenzo Roma')
INSERT [dbo].[Suppliers] ([SupplierID], [SupplierName]) VALUES (6, N'ВОЛМА')
INSERT [dbo].[Suppliers] ([SupplierID], [SupplierName]) VALUES (2, N'Изостронг')
INSERT [dbo].[Suppliers] ([SupplierID], [SupplierName]) VALUES (14, N'Исток')
INSERT [dbo].[Suppliers] ([SupplierID], [SupplierName]) VALUES (5, N'ЛСР')
INSERT [dbo].[Suppliers] ([SupplierID], [SupplierName]) VALUES (1, N'М500')
INSERT [dbo].[Suppliers] ([SupplierID], [SupplierName]) VALUES (8, N'Павловский завод')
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
INSERT [dbo].[Users] ([UserID], [RoleID], [FullName], [Login], [Password]) VALUES (4, 2, N'Степанов Михаил Артёмович', N'1diph5e@tutanota.com', N'8ntwUp')
INSERT [dbo].[Users] ([UserID], [RoleID], [FullName], [Login], [Password]) VALUES (5, 2, N'Ворсин Петр Евгеньевич', N'tjde7c@yahoo.com', N'YOyhfR')
INSERT [dbo].[Users] ([UserID], [RoleID], [FullName], [Login], [Password]) VALUES (6, 2, N'Старикова Елена Павловна', N'wpmrc3do@tutanota.com', N'RSbvHv')
INSERT [dbo].[Users] ([UserID], [RoleID], [FullName], [Login], [Password]) VALUES (7, 3, N'Михайлюк Анна Вячеславовна', N'5d4zbu@tutanota.com', N'rwVDh9')
INSERT [dbo].[Users] ([UserID], [RoleID], [FullName], [Login], [Password]) VALUES (8, 3, N'Ситдикова Елена Анатольевна', N'ptec8ym@yahoo.com', N'LdNyos')
INSERT [dbo].[Users] ([UserID], [RoleID], [FullName], [Login], [Password]) VALUES (9, 3, N'Никифорова Весения Николаевна', N'1qz4kw@mail.com', N'gynQMT')
INSERT [dbo].[Users] ([UserID], [RoleID], [FullName], [Login], [Password]) VALUES (10, 3, N'Сазонов Руслан Германович', N'4np6se@mail.com', N'AtnDjr')
SET IDENTITY_INSERT [dbo].[Users] OFF
GO
SET ANSI_PADDING ON
GO
/****** Объект:  Index [UQ_Categories_CategoryName]    Дата создания скрипта: 12.12.2026 4:24:44 ******/ 
ALTER TABLE [dbo].[Categories] ADD  CONSTRAINT [UQ_Categories_CategoryName] UNIQUE NONCLUSTERED 
(
	[CategoryName] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Объект:  Index [UQ_Manufacturers_ManufacturerName]    Дата создания скрипта: 12.12.2026 4:24:44 ******/ 
ALTER TABLE [dbo].[Manufacturers] ADD  CONSTRAINT [UQ_Manufacturers_ManufacturerName] UNIQUE NONCLUSTERED 
(
	[ManufacturerName] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Объект:  Index [UQ_OrderItems_Order_Product]    Дата создания скрипта: 12.12.2026 4:24:44 ******/ 
ALTER TABLE [dbo].[OrderItems] ADD  CONSTRAINT [UQ_OrderItems_Order_Product] UNIQUE NONCLUSTERED 
(
	[OrderID] ASC,
	[ProductID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Объект:  Index [UQ_OrderStatuses_StatusName]    Дата создания скрипта: 12.12.2026 4:24:44 ******/ 
ALTER TABLE [dbo].[OrderStatuses] ADD  CONSTRAINT [UQ_OrderStatuses_StatusName] UNIQUE NONCLUSTERED 
(
	[StatusName] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Объект:  Index [UQ_PickupPoints_Address]    Дата создания скрипта: 12.12.2026 4:24:44 ******/ 
ALTER TABLE [dbo].[PickupPoints] ADD  CONSTRAINT [UQ_PickupPoints_Address] UNIQUE NONCLUSTERED 
(
	[Address] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Объект:  Index [UQ_Products_Article]    Дата создания скрипта: 12.12.2026 4:24:44 ******/ 
ALTER TABLE [dbo].[Products] ADD  CONSTRAINT [UQ_Products_Article] UNIQUE NONCLUSTERED 
(
	[Article] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Объект:  Index [UQ_Roles_RoleName]    Дата создания скрипта: 12.12.2026 4:24:44 ******/ 
ALTER TABLE [dbo].[Roles] ADD  CONSTRAINT [UQ_Roles_RoleName] UNIQUE NONCLUSTERED 
(
	[RoleName] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Объект:  Index [UQ_Suppliers_SupplierName]    Дата создания скрипта: 12.12.2026 4:24:44 ******/ 
ALTER TABLE [dbo].[Suppliers] ADD  CONSTRAINT [UQ_Suppliers_SupplierName] UNIQUE NONCLUSTERED 
(
	[SupplierName] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Объект:  Index [UQ_Units_UnitName]    Дата создания скрипта: 12.12.2026 4:24:44 ******/ 
ALTER TABLE [dbo].[Units] ADD  CONSTRAINT [UQ_Units_UnitName] UNIQUE NONCLUSTERED 
(
	[UnitName] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Объект:  Index [UQ_Users_Login]    Дата создания скрипта: 12.12.2026 4:24:44 ******/ 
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
ALTER DATABASE [UP02_01_StroyDB] SET  READ_WRITE 
GO
