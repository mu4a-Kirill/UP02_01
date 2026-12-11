USE [master]
GO
/****** Объект:  Database [UP02_01_BikeDB]    Дата создания скрипта: 11.12.2026 23:04:46 ******/ 
CREATE DATABASE [UP02_01_BikeDB]
 CONTAINMENT = NONE
 ON  PRIMARY 
( NAME = N'UP02_01_Bike', FILENAME = N'C:\Program Files\Microsoft SQL Server\MSSQL16.SQLEXPRESS\MSSQL\DATA\UP02_01_Bike.mdf' , SIZE = 8192KB , MAXSIZE = UNLIMITED, FILEGROWTH = 65536KB )
 LOG ON 
( NAME = N'UP02_01_Bike_log', FILENAME = N'C:\Program Files\Microsoft SQL Server\MSSQL16.SQLEXPRESS\MSSQL\DATA\UP02_01_Bike_log.ldf' , SIZE = 8192KB , MAXSIZE = 2048GB , FILEGROWTH = 65536KB )
 WITH CATALOG_COLLATION = DATABASE_DEFAULT, LEDGER = OFF
GO
ALTER DATABASE [UP02_01_BikeDB] SET COMPATIBILITY_LEVEL = 160
GO
IF (1 = FULLTEXTSERVICEPROPERTY('IsFullTextInstalled'))
begin
EXEC [UP02_01_BikeDB].[dbo].[sp_fulltext_database] @action = 'enable'
end
GO
ALTER DATABASE [UP02_01_BikeDB] SET ANSI_NULL_DEFAULT OFF 
GO
ALTER DATABASE [UP02_01_BikeDB] SET ANSI_NULLS OFF 
GO
ALTER DATABASE [UP02_01_BikeDB] SET ANSI_PADDING OFF 
GO
ALTER DATABASE [UP02_01_BikeDB] SET ANSI_WARNINGS OFF 
GO
ALTER DATABASE [UP02_01_BikeDB] SET ARITHABORT OFF 
GO
ALTER DATABASE [UP02_01_BikeDB] SET AUTO_CLOSE OFF 
GO
ALTER DATABASE [UP02_01_BikeDB] SET AUTO_SHRINK OFF 
GO
ALTER DATABASE [UP02_01_BikeDB] SET AUTO_UPDATE_STATISTICS ON 
GO
ALTER DATABASE [UP02_01_BikeDB] SET CURSOR_CLOSE_ON_COMMIT OFF 
GO
ALTER DATABASE [UP02_01_BikeDB] SET CURSOR_DEFAULT  GLOBAL 
GO
ALTER DATABASE [UP02_01_BikeDB] SET CONCAT_NULL_YIELDS_NULL OFF 
GO
ALTER DATABASE [UP02_01_BikeDB] SET NUMERIC_ROUNDABORT OFF 
GO
ALTER DATABASE [UP02_01_BikeDB] SET QUOTED_IDENTIFIER OFF 
GO
ALTER DATABASE [UP02_01_BikeDB] SET RECURSIVE_TRIGGERS OFF 
GO
ALTER DATABASE [UP02_01_BikeDB] SET  DISABLE_BROKER 
GO
ALTER DATABASE [UP02_01_BikeDB] SET AUTO_UPDATE_STATISTICS_ASYNC OFF 
GO
ALTER DATABASE [UP02_01_BikeDB] SET DATE_CORRELATION_OPTIMIZATION OFF 
GO
ALTER DATABASE [UP02_01_BikeDB] SET TRUSTWORTHY OFF 
GO
ALTER DATABASE [UP02_01_BikeDB] SET ALLOW_SNAPSHOT_ISOLATION OFF 
GO
ALTER DATABASE [UP02_01_BikeDB] SET PARAMETERIZATION SIMPLE 
GO
ALTER DATABASE [UP02_01_BikeDB] SET READ_COMMITTED_SNAPSHOT OFF 
GO
ALTER DATABASE [UP02_01_BikeDB] SET HONOR_BROKER_PRIORITY OFF 
GO
ALTER DATABASE [UP02_01_BikeDB] SET RECOVERY SIMPLE 
GO
ALTER DATABASE [UP02_01_BikeDB] SET  MULTI_USER 
GO
ALTER DATABASE [UP02_01_BikeDB] SET PAGE_VERIFY CHECKSUM  
GO
ALTER DATABASE [UP02_01_BikeDB] SET DB_CHAINING OFF 
GO
ALTER DATABASE [UP02_01_BikeDB] SET FILESTREAM( NON_TRANSACTED_ACCESS = OFF ) 
GO
ALTER DATABASE [UP02_01_BikeDB] SET TARGET_RECOVERY_TIME = 60 SECONDS 
GO
ALTER DATABASE [UP02_01_BikeDB] SET DELAYED_DURABILITY = DISABLED 
GO
ALTER DATABASE [UP02_01_BikeDB] SET ACCELERATED_DATABASE_RECOVERY = OFF  
GO
ALTER DATABASE [UP02_01_BikeDB] SET QUERY_STORE = ON
GO
ALTER DATABASE [UP02_01_BikeDB] SET QUERY_STORE (OPERATION_MODE = READ_WRITE, CLEANUP_POLICY = (STALE_QUERY_THRESHOLD_DAYS = 30), DATA_FLUSH_INTERVAL_SECONDS = 900, INTERVAL_LENGTH_MINUTES = 60, MAX_STORAGE_SIZE_MB = 1000, QUERY_CAPTURE_MODE = AUTO, SIZE_BASED_CLEANUP_MODE = AUTO, MAX_PLANS_PER_QUERY = 200, WAIT_STATS_CAPTURE_MODE = ON)
GO
USE [UP02_01_BikeDB]
GO
/****** Объект:  Table [dbo].[Categories]    Дата создания скрипта: 11.12.2026 23:04:47 ******/ 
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
/****** Объект:  Table [dbo].[Manufacturers]    Дата создания скрипта: 11.12.2026 23:04:47 ******/ 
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
/****** Объект:  Table [dbo].[OrderItems]    Дата создания скрипта: 11.12.2026 23:04:47 ******/ 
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
/****** Объект:  Table [dbo].[Orders]    Дата создания скрипта: 11.12.2026 23:04:47 ******/ 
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
/****** Объект:  Table [dbo].[OrderStatuses]    Дата создания скрипта: 11.12.2026 23:04:47 ******/ 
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
/****** Объект:  Table [dbo].[PickupPoints]    Дата создания скрипта: 11.12.2026 23:04:47 ******/ 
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
/****** Объект:  Table [dbo].[Products]    Дата создания скрипта: 11.12.2026 23:04:47 ******/ 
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
/****** Объект:  Table [dbo].[Roles]    Дата создания скрипта: 11.12.2026 23:04:47 ******/ 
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
/****** Объект:  Table [dbo].[Suppliers]    Дата создания скрипта: 11.12.2026 23:04:47 ******/ 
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
/****** Объект:  Table [dbo].[Units]    Дата создания скрипта: 11.12.2026 23:04:47 ******/ 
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
/****** Объект:  Table [dbo].[Users]    Дата создания скрипта: 11.12.2026 23:04:47 ******/ 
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

INSERT [dbo].[Categories] ([CategoryID], [CategoryName]) VALUES (1, N'Велосипед взрослый горный')
INSERT [dbo].[Categories] ([CategoryID], [CategoryName]) VALUES (3, N'Велосипед городской взрослый')
INSERT [dbo].[Categories] ([CategoryID], [CategoryName]) VALUES (2, N'Велосипед городской подростковый')
INSERT [dbo].[Categories] ([CategoryID], [CategoryName]) VALUES (4, N'Велосипед детский горный')
INSERT [dbo].[Categories] ([CategoryID], [CategoryName]) VALUES (5, N'Велосипед детский городской')
SET IDENTITY_INSERT [dbo].[Categories] OFF
GO
SET IDENTITY_INSERT [dbo].[Manufacturers] ON 

INSERT [dbo].[Manufacturers] ([ManufacturerID], [ManufacturerName]) VALUES (5, N'Aero')
INSERT [dbo].[Manufacturers] ([ManufacturerID], [ManufacturerName]) VALUES (6, N'Fizard')
INSERT [dbo].[Manufacturers] ([ManufacturerID], [ManufacturerName]) VALUES (7, N'kari')
INSERT [dbo].[Manufacturers] ([ManufacturerID], [ManufacturerName]) VALUES (4, N'NEXT')
INSERT [dbo].[Manufacturers] ([ManufacturerID], [ManufacturerName]) VALUES (2, N'Shimano')
INSERT [dbo].[Manufacturers] ([ManufacturerID], [ManufacturerName]) VALUES (3, N'Skill bike')
INSERT [dbo].[Manufacturers] ([ManufacturerID], [ManufacturerName]) VALUES (1, N'Slash')
SET IDENTITY_INSERT [dbo].[Manufacturers] OFF
GO
SET IDENTITY_INSERT [dbo].[OrderItems] ON 

INSERT [dbo].[OrderItems] ([OrderItemID], [OrderID], [ProductID], [Quantity]) VALUES (1, 1, 1, 2)
INSERT [dbo].[OrderItems] ([OrderItemID], [OrderID], [ProductID], [Quantity]) VALUES (2, 1, 2, 2)
INSERT [dbo].[OrderItems] ([OrderItemID], [OrderID], [ProductID], [Quantity]) VALUES (3, 2, 2, 1)
INSERT [dbo].[OrderItems] ([OrderItemID], [OrderID], [ProductID], [Quantity]) VALUES (4, 2, 1, 1)
INSERT [dbo].[OrderItems] ([OrderItemID], [OrderID], [ProductID], [Quantity]) VALUES (5, 3, 3, 10)
INSERT [dbo].[OrderItems] ([OrderItemID], [OrderID], [ProductID], [Quantity]) VALUES (6, 3, 4, 10)
INSERT [dbo].[OrderItems] ([OrderItemID], [OrderID], [ProductID], [Quantity]) VALUES (7, 4, 5, 5)
INSERT [dbo].[OrderItems] ([OrderItemID], [OrderID], [ProductID], [Quantity]) VALUES (8, 4, 3, 4)
INSERT [dbo].[OrderItems] ([OrderItemID], [OrderID], [ProductID], [Quantity]) VALUES (9, 5, 6, 20)
INSERT [dbo].[OrderItems] ([OrderItemID], [OrderID], [ProductID], [Quantity]) VALUES (10, 5, 7, 20)
INSERT [dbo].[OrderItems] ([OrderItemID], [OrderID], [ProductID], [Quantity]) VALUES (11, 6, 1, 2)
INSERT [dbo].[OrderItems] ([OrderItemID], [OrderID], [ProductID], [Quantity]) VALUES (12, 6, 2, 2)
INSERT [dbo].[OrderItems] ([OrderItemID], [OrderID], [ProductID], [Quantity]) VALUES (13, 7, 8, 3)
INSERT [dbo].[OrderItems] ([OrderItemID], [OrderID], [ProductID], [Quantity]) VALUES (14, 7, 9, 3)
INSERT [dbo].[OrderItems] ([OrderItemID], [OrderID], [ProductID], [Quantity]) VALUES (15, 8, 5, 1)
INSERT [dbo].[OrderItems] ([OrderItemID], [OrderID], [ProductID], [Quantity]) VALUES (16, 8, 6, 1)
INSERT [dbo].[OrderItems] ([OrderItemID], [OrderID], [ProductID], [Quantity]) VALUES (17, 9, 10, 5)
INSERT [dbo].[OrderItems] ([OrderItemID], [OrderID], [ProductID], [Quantity]) VALUES (18, 9, 9, 1)
INSERT [dbo].[OrderItems] ([OrderItemID], [OrderID], [ProductID], [Quantity]) VALUES (19, 10, 9, 5)
INSERT [dbo].[OrderItems] ([OrderItemID], [OrderID], [ProductID], [Quantity]) VALUES (20, 10, 10, 5)
SET IDENTITY_INSERT [dbo].[OrderItems] OFF
GO
SET IDENTITY_INSERT [dbo].[Orders] ON 

INSERT [dbo].[Orders] ([OrderID], [UserID], [PickupPointID], [ReceiptCode], [OrderStatusID], [OrderDate], [DeliveryDate]) VALUES (1, 10, 1, N'901', 1, CAST(N'2023-02-27' AS Date), CAST(N'2023-04-20' AS Date))
INSERT [dbo].[Orders] ([OrderID], [UserID], [PickupPointID], [ReceiptCode], [OrderStatusID], [OrderDate], [DeliveryDate]) VALUES (2, 1, 11, N'902', 1, CAST(N'2022-09-28' AS Date), CAST(N'2023-04-21' AS Date))
INSERT [dbo].[Orders] ([OrderID], [UserID], [PickupPointID], [ReceiptCode], [OrderStatusID], [OrderDate], [DeliveryDate]) VALUES (3, 2, 2, N'903', 1, CAST(N'2023-03-21' AS Date), CAST(N'2023-04-22' AS Date))
INSERT [dbo].[Orders] ([OrderID], [UserID], [PickupPointID], [ReceiptCode], [OrderStatusID], [OrderDate], [DeliveryDate]) VALUES (4, 3, 11, N'904', 2, CAST(N'2023-02-20' AS Date), CAST(N'2023-04-23' AS Date))
INSERT [dbo].[Orders] ([OrderID], [UserID], [PickupPointID], [ReceiptCode], [OrderStatusID], [OrderDate], [DeliveryDate]) VALUES (5, 10, 2, N'905', 2, CAST(N'2023-03-17' AS Date), CAST(N'2023-04-24' AS Date))
INSERT [dbo].[Orders] ([OrderID], [UserID], [PickupPointID], [ReceiptCode], [OrderStatusID], [OrderDate], [DeliveryDate]) VALUES (6, 1, 15, N'906', 2, CAST(N'2023-03-01' AS Date), CAST(N'2023-04-25' AS Date))
INSERT [dbo].[Orders] ([OrderID], [UserID], [PickupPointID], [ReceiptCode], [OrderStatusID], [OrderDate], [DeliveryDate]) VALUES (7, 2, 3, N'907', 2, CAST(N'2023-02-28' AS Date), CAST(N'2023-04-26' AS Date))
INSERT [dbo].[Orders] ([OrderID], [UserID], [PickupPointID], [ReceiptCode], [OrderStatusID], [OrderDate], [DeliveryDate]) VALUES (8, 3, 19, N'908', 1, CAST(N'2023-03-31' AS Date), CAST(N'2023-04-27' AS Date))
INSERT [dbo].[Orders] ([OrderID], [UserID], [PickupPointID], [ReceiptCode], [OrderStatusID], [OrderDate], [DeliveryDate]) VALUES (9, 10, 5, N'909', 1, CAST(N'2023-04-02' AS Date), CAST(N'2023-04-28' AS Date))
INSERT [dbo].[Orders] ([OrderID], [UserID], [PickupPointID], [ReceiptCode], [OrderStatusID], [OrderDate], [DeliveryDate]) VALUES (10, 10, 19, N'910', 1, CAST(N'2023-04-03' AS Date), CAST(N'2023-04-29' AS Date))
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
INSERT [dbo].[PickupPoints] ([PickupPointID], [Address]) VALUES (25, N'614164, г.Лесной, ул. Степная, 30')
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

INSERT [dbo].[Products] ([ProductID], [Article], [ProductName], [UnitID], [Price], [SupplierID], [ManufacturerID], [CategoryID], [Discount], [StockQuantity], [Description], [PhotoPath]) VALUES (1, N'А112Т4', N'Велосипед взрослый горный Slash Stream 27.5 колеса (2025) 17" Черный (162-172 см)', 1, CAST(19775.00 AS Decimal(18, 2)), 1, 1, 1, CAST(30.00 AS Decimal(5, 2)), 15, N'Горный велосипед Slash Stream 27.5 (2025) – легкий и надежный компаньон для поездок по пересеченной местности. Мощные шатуны интенсивно передают усилия мышц на вал каретки.', N'images/1.jpg')
INSERT [dbo].[Products] ([ProductID], [Article], [ProductName], [UnitID], [Price], [SupplierID], [ManufacturerID], [CategoryID], [Discount], [StockQuantity], [Description], [PhotoPath]) VALUES (2, N'G843H5', N'Велосипед взрослый горный Slash Stream 27.5 колеса (2025) 19" Синий (172-182 см)', 1, CAST(19791.00 AS Decimal(18, 2)), 1, 1, 1, CAST(30.00 AS Decimal(5, 2)), 9, N'В комплектацию включены дисковые механические тормоза RPT DSC-310. Особый упор разработчики рамы данной модели сделали на увеличение прочности мест наибольшей нагрузки.', N'images/2.jpg')
INSERT [dbo].[Products] ([ProductID], [Article], [ProductName], [UnitID], [Price], [SupplierID], [ManufacturerID], [CategoryID], [Discount], [StockQuantity], [Description], [PhotoPath]) VALUES (3, N'D325D4', N'Велосипед городской подростковый серый', 1, CAST(9919.00 AS Decimal(18, 2)), 2, 2, 2, CAST(5.00 AS Decimal(5, 2)), 12, N'Городской подростковый велосипед - идеальный выбор для активного образа жизни! Откройте для себя комфорт и свободу передвижения с нашим стильным городским велосипедом.', N'images/3.jpg')
INSERT [dbo].[Products] ([ProductID], [Article], [ProductName], [UnitID], [Price], [SupplierID], [ManufacturerID], [CategoryID], [Discount], [StockQuantity], [Description], [PhotoPath]) VALUES (4, N'S432T5', N'Велосипед Skill Bike 3051, городской, 21 скорость, сталь, 29" колеса, черно-красный', 1, CAST(16442.00 AS Decimal(18, 2)), 3, 3, 3, CAST(15.00 AS Decimal(5, 2)), 15, N'SKILL BIKE модель 3051 - горный велосипед на спицах, обеспечивающий уверенную и комфортную езду как по городским улицам, так и по горной местности.', N'images/4.jpg')
INSERT [dbo].[Products] ([ProductID], [Article], [ProductName], [UnitID], [Price], [SupplierID], [ManufacturerID], [CategoryID], [Discount], [StockQuantity], [Description], [PhotoPath]) VALUES (5, N'F325D4', N'Велосипед Skillbike 3052, горный, складной, рама 17 дюймов, колеса 26 дюймов, 21 скорость', 1, CAST(17985.00 AS Decimal(18, 2)), 3, 3, 1, CAST(18.00 AS Decimal(5, 2)), 50, N'SKILL BIKE модель 3052 - велосипед складной, предназначен для тех, кто ценит комфорт, стиль и максимальную мобильность. Горный велосипед легко помещается в багажник и идеально подходит для активных поездок в городской суете.', N'images/5.jpg')
INSERT [dbo].[Products] ([ProductID], [Article], [ProductName], [UnitID], [Price], [SupplierID], [ManufacturerID], [CategoryID], [Discount], [StockQuantity], [Description], [PhotoPath]) VALUES (6, N'G432G6', N'Велосипед Skill Bike 3053, горный, двухподвесный, рама 17 дюймов, колеса 26 дюймов, 21 скорость', 1, CAST(17621.00 AS Decimal(18, 2)), 3, 3, 1, CAST(20.00 AS Decimal(5, 2)), 0, N'SKILL BIKE модель 3053 - горный велосипед на литых дисках, имеет амортизаторы как на переднем, так и на заднем колесе.', N'images/6.jpg')
INSERT [dbo].[Products] ([ProductID], [Article], [ProductName], [UnitID], [Price], [SupplierID], [ManufacturerID], [CategoryID], [Discount], [StockQuantity], [Description], [PhotoPath]) VALUES (7, N'H542F5', N'Велосипед MILANO M300, горный, для взрослых, 26", 7 скоростей', 1, CAST(13509.00 AS Decimal(18, 2)), 4, 4, 1, CAST(4.00 AS Decimal(5, 2)), 5, N'Горный велосипед MILANO M300 с диаметром колес 26 дюйма подойдет для подростков и взрослых, без усилий позволит преодолевать любые непроходимые каменистые поверхности и зоны бездорожья.', N'images/7.jpg')
INSERT [dbo].[Products] ([ProductID], [Article], [ProductName], [UnitID], [Price], [SupplierID], [ManufacturerID], [CategoryID], [Discount], [StockQuantity], [Description], [PhotoPath]) VALUES (8, N'C346F5', N'Горный велосипед скоростной, колёса 24", рама - 14", черно-красный', 1, CAST(15212.00 AS Decimal(18, 2)), 4, 5, 4, CAST(5.00 AS Decimal(5, 2)), 4, N'Горный велосипед – это надежный и стильный выбор для любителей активного отдыха. Удобное седло из искусственной кожи и наличие подножки добавляют удобства во время поездок.', N'images/8.jpg')
INSERT [dbo].[Products] ([ProductID], [Article], [ProductName], [UnitID], [Price], [SupplierID], [ManufacturerID], [CategoryID], [Discount], [StockQuantity], [Description], [PhotoPath]) VALUES (9, N'F256G6', N'26" Велосипед Fizard, 15" алюминий, дисковые тормоза, 21 скорость, серый', 1, CAST(15126.00 AS Decimal(18, 2)), 4, 6, 4, CAST(25.00 AS Decimal(5, 2)), 3, N'Горный велосипед Fizard — надёжный универсальный маунтинбайк для города и бездорожья.', N'images/9.jpg')
INSERT [dbo].[Products] ([ProductID], [Article], [ProductName], [UnitID], [Price], [SupplierID], [ManufacturerID], [CategoryID], [Discount], [StockQuantity], [Description], [PhotoPath]) VALUES (10, N'J532V5', N'Велосипед двухколесный детский 14 дюймов, со светящимися колесами, черный', 1, CAST(6417.00 AS Decimal(18, 2)), 5, 7, 5, CAST(8.00 AS Decimal(5, 2)), 6, N'Велосипед двухколесный детский 14 дюймов от Kari - это надежный и безопасный транспорт для вашего ребенка.', NULL)
SET IDENTITY_INSERT [dbo].[Products] OFF
GO
SET IDENTITY_INSERT [dbo].[Roles] ON 

INSERT [dbo].[Roles] ([RoleID], [RoleName]) VALUES (3, N'Авторизированный клиент')
INSERT [dbo].[Roles] ([RoleID], [RoleName]) VALUES (1, N'Администратор')
INSERT [dbo].[Roles] ([RoleID], [RoleName]) VALUES (2, N'Менеджер')
SET IDENTITY_INSERT [dbo].[Roles] OFF
GO
SET IDENTITY_INSERT [dbo].[Suppliers] ON 

INSERT [dbo].[Suppliers] ([SupplierID], [SupplierName]) VALUES (5, N'kari')
INSERT [dbo].[Suppliers] ([SupplierID], [SupplierName]) VALUES (1, N'ВелоСтрана')
INSERT [dbo].[Suppliers] ([SupplierID], [SupplierName]) VALUES (4, N'ПерспективаГрупп')
INSERT [dbo].[Suppliers] ([SupplierID], [SupplierName]) VALUES (3, N'Скилс')
INSERT [dbo].[Suppliers] ([SupplierID], [SupplierName]) VALUES (2, N'ЯндексМаркет')
SET IDENTITY_INSERT [dbo].[Suppliers] OFF
GO
SET IDENTITY_INSERT [dbo].[Units] ON 

INSERT [dbo].[Units] ([UnitID], [UnitName]) VALUES (1, N'шт.')
SET IDENTITY_INSERT [dbo].[Units] OFF
GO
SET IDENTITY_INSERT [dbo].[Users] ON 

INSERT [dbo].[Users] ([UserID], [RoleID], [FullName], [Login], [Password]) VALUES (1, 1, N'Никифорова Весения Николаевна', N'94d5ous@gmail.com', N'uzWC67')
INSERT [dbo].[Users] ([UserID], [RoleID], [FullName], [Login], [Password]) VALUES (2, 1, N'Сазонов Руслан Германович', N'uth4iz@mail.com', N'2L6KZG')
INSERT [dbo].[Users] ([UserID], [RoleID], [FullName], [Login], [Password]) VALUES (3, 1, N'Одинцов Серафим Артёмович', N'5d4zbu@tutanota.com', N'rwVDh9')
INSERT [dbo].[Users] ([UserID], [RoleID], [FullName], [Login], [Password]) VALUES (4, 2, N'Ситдикова Елена Анатольевна', N'ptec8ym@yahoo.com', N'LdNyos')
INSERT [dbo].[Users] ([UserID], [RoleID], [FullName], [Login], [Password]) VALUES (5, 2, N'Ворсин Петр Евгеньевич', N'1qz4kw@mail.com', N'gynQMT')
INSERT [dbo].[Users] ([UserID], [RoleID], [FullName], [Login], [Password]) VALUES (6, 2, N'Старикова Елена Павловна', N'4np6se@mail.com', N'AtnDjr')
INSERT [dbo].[Users] ([UserID], [RoleID], [FullName], [Login], [Password]) VALUES (7, 3, N'Никифорова Анна Семеновна', N'yzls62@outlook.com', N'JlFRCZ')
INSERT [dbo].[Users] ([UserID], [RoleID], [FullName], [Login], [Password]) VALUES (8, 3, N'Стелина Евгения Петровна', N'1diph5e@tutanota.com', N'8ntwUp')
INSERT [dbo].[Users] ([UserID], [RoleID], [FullName], [Login], [Password]) VALUES (9, 3, N'Михайлюк Анна Вячеславовна', N'tjde7c@yahoo.com', N'YOyhfR')
INSERT [dbo].[Users] ([UserID], [RoleID], [FullName], [Login], [Password]) VALUES (10, 3, N'Степанов Михаил Артёмович', N'wpmrc3do@tutanota.com', N'RSbvHv')
SET IDENTITY_INSERT [dbo].[Users] OFF
GO
SET ANSI_PADDING ON
GO
/****** Объект:  Index [UQ_Categories_CategoryName]    Дата создания скрипта: 11.12.2026 23:04:47 ******/ 
ALTER TABLE [dbo].[Categories] ADD  CONSTRAINT [UQ_Categories_CategoryName] UNIQUE NONCLUSTERED 
(
	[CategoryName] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Объект:  Index [UQ_Manufacturers_ManufacturerName]    Дата создания скрипта: 11.12.2026 23:04:47 ******/ 
ALTER TABLE [dbo].[Manufacturers] ADD  CONSTRAINT [UQ_Manufacturers_ManufacturerName] UNIQUE NONCLUSTERED 
(
	[ManufacturerName] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Объект:  Index [UQ_OrderItems_Order_Product]    Дата создания скрипта: 11.12.2026 23:04:47 ******/ 
ALTER TABLE [dbo].[OrderItems] ADD  CONSTRAINT [UQ_OrderItems_Order_Product] UNIQUE NONCLUSTERED 
(
	[OrderID] ASC,
	[ProductID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Объект:  Index [UQ_OrderStatuses_StatusName]    Дата создания скрипта: 11.12.2026 23:04:47 ******/ 
ALTER TABLE [dbo].[OrderStatuses] ADD  CONSTRAINT [UQ_OrderStatuses_StatusName] UNIQUE NONCLUSTERED 
(
	[StatusName] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Объект:  Index [UQ_PickupPoints_Address]    Дата создания скрипта: 11.12.2026 23:04:47 ******/ 
ALTER TABLE [dbo].[PickupPoints] ADD  CONSTRAINT [UQ_PickupPoints_Address] UNIQUE NONCLUSTERED 
(
	[Address] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Объект:  Index [UQ_Products_Article]    Дата создания скрипта: 11.12.2026 23:04:47 ******/ 
ALTER TABLE [dbo].[Products] ADD  CONSTRAINT [UQ_Products_Article] UNIQUE NONCLUSTERED 
(
	[Article] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Объект:  Index [UQ_Roles_RoleName]    Дата создания скрипта: 11.12.2026 23:04:47 ******/ 
ALTER TABLE [dbo].[Roles] ADD  CONSTRAINT [UQ_Roles_RoleName] UNIQUE NONCLUSTERED 
(
	[RoleName] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Объект:  Index [UQ_Suppliers_SupplierName]    Дата создания скрипта: 11.12.2026 23:04:47 ******/ 
ALTER TABLE [dbo].[Suppliers] ADD  CONSTRAINT [UQ_Suppliers_SupplierName] UNIQUE NONCLUSTERED 
(
	[SupplierName] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Объект:  Index [UQ_Units_UnitName]    Дата создания скрипта: 11.12.2026 23:04:47 ******/ 
ALTER TABLE [dbo].[Units] ADD  CONSTRAINT [UQ_Units_UnitName] UNIQUE NONCLUSTERED 
(
	[UnitName] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Объект:  Index [UQ_Users_Login]    Дата создания скрипта: 11.12.2026 23:04:47 ******/ 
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
ALTER DATABASE [UP02_01_BikeDB] SET  READ_WRITE 
GO
