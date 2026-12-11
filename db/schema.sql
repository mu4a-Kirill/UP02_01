-- UP02_01_ToysDB: создание и заполнение базы данных магазина игрушек.
-- Скрипт можно выполнить в существующей пустой базе или повторить для пересоздания таблиц.
-- Некорректная дата 30.02.2025 в заказе № 7 исправлена на 28.02.2025.
USE [master];
GO
IF DB_ID(N'UP02_01_ToysDB') IS NULL
BEGIN
    CREATE DATABASE [UP02_01_ToysDB];
END;
GO
USE [UP02_01_ToysDB];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
SET XACT_ABORT ON;
BEGIN TRANSACTION;

-- Удаление старых таблиц позволяет безопасно повторить скрипт.
DROP TABLE IF EXISTS [dbo].[OrderItems];
DROP TABLE IF EXISTS [dbo].[Orders];
DROP TABLE IF EXISTS [dbo].[Products];
DROP TABLE IF EXISTS [dbo].[Users];
DROP TABLE IF EXISTS [dbo].[PickupPoints];
DROP TABLE IF EXISTS [dbo].[OrderStatuses];
DROP TABLE IF EXISTS [dbo].[Categories];
DROP TABLE IF EXISTS [dbo].[Manufacturers];
DROP TABLE IF EXISTS [dbo].[Suppliers];
DROP TABLE IF EXISTS [dbo].[Units];
DROP TABLE IF EXISTS [dbo].[Roles];

CREATE TABLE [dbo].[Categories]
(
        [CategoryID] int IDENTITY(1,1) NOT NULL,
        [CategoryName] nvarchar(150) NOT NULL,
        CONSTRAINT [PK_Categories] PRIMARY KEY ([CategoryID]),
        CONSTRAINT [UQ_Categories_CategoryName] UNIQUE ([CategoryName])
);

CREATE TABLE [dbo].[Manufacturers]
(
        [ManufacturerID] int IDENTITY(1,1) NOT NULL,
        [ManufacturerName] nvarchar(150) NOT NULL,
        CONSTRAINT [PK_Manufacturers] PRIMARY KEY ([ManufacturerID]),
        CONSTRAINT [UQ_Manufacturers_ManufacturerName] UNIQUE ([ManufacturerName])
);

CREATE TABLE [dbo].[Suppliers]
(
        [SupplierID] int IDENTITY(1,1) NOT NULL,
        [SupplierName] nvarchar(150) NOT NULL,
        CONSTRAINT [PK_Suppliers] PRIMARY KEY ([SupplierID]),
        CONSTRAINT [UQ_Suppliers_SupplierName] UNIQUE ([SupplierName])
);

CREATE TABLE [dbo].[Units]
(
        [UnitID] int IDENTITY(1,1) NOT NULL,
        [UnitName] nvarchar(30) NOT NULL,
        CONSTRAINT [PK_Units] PRIMARY KEY ([UnitID]),
        CONSTRAINT [UQ_Units_UnitName] UNIQUE ([UnitName])
);

CREATE TABLE [dbo].[Roles]
(
        [RoleID] int IDENTITY(1,1) NOT NULL,
        [RoleName] nvarchar(50) NOT NULL,
        CONSTRAINT [PK_Roles] PRIMARY KEY ([RoleID]),
        CONSTRAINT [UQ_Roles_RoleName] UNIQUE ([RoleName])
);

CREATE TABLE [dbo].[OrderStatuses]
(
        [OrderStatusID] int IDENTITY(1,1) NOT NULL,
        [StatusName] nvarchar(50) NOT NULL,
        CONSTRAINT [PK_OrderStatuses] PRIMARY KEY ([OrderStatusID]),
        CONSTRAINT [UQ_OrderStatuses_StatusName] UNIQUE ([StatusName])
);

CREATE TABLE [dbo].[PickupPoints]
(
        [PickupPointID] int IDENTITY(1,1) NOT NULL,
        [Address] nvarchar(300) NOT NULL,
        CONSTRAINT [PK_PickupPoints] PRIMARY KEY ([PickupPointID]),
        CONSTRAINT [UQ_PickupPoints_Address] UNIQUE ([Address])
);

CREATE TABLE [dbo].[Users]
(
        [UserID] int IDENTITY(1,1) NOT NULL,
        [RoleID] int NOT NULL,
        [FullName] nvarchar(150) NOT NULL,
        [Login] nvarchar(100) NOT NULL,
        [Password] nvarchar(100) NOT NULL,
        CONSTRAINT [PK_Users] PRIMARY KEY ([UserID]),
        CONSTRAINT [UQ_Users_Login] UNIQUE ([Login]),
        CONSTRAINT [FK_Users_Roles] FOREIGN KEY ([RoleID]) REFERENCES [dbo].[Roles] ([RoleID])
);

CREATE TABLE [dbo].[Products]
(
        [ProductID] int IDENTITY(1,1) NOT NULL,
        [Article] nvarchar(20) NOT NULL,
        [ProductName] nvarchar(300) NOT NULL,
        [UnitID] int NOT NULL,
        [Price] decimal(18,2) NOT NULL,
        [SupplierID] int NOT NULL,
        [ManufacturerID] int NOT NULL,
        [CategoryID] int NOT NULL,
        [Discount] decimal(5,2) NOT NULL,
        [StockQuantity] int NOT NULL,
        [Description] nvarchar(max) NULL,
        [PhotoPath] nvarchar(260) NULL,
        CONSTRAINT [PK_Products] PRIMARY KEY ([ProductID]),
        CONSTRAINT [UQ_Products_Article] UNIQUE ([Article]),
        CONSTRAINT [CK_Products_Price] CHECK ([Price] >= 0),
        CONSTRAINT [CK_Products_Discount] CHECK ([Discount] >= 0 AND [Discount] <= 100),
        CONSTRAINT [CK_Products_StockQuantity] CHECK ([StockQuantity] >= 0),
        CONSTRAINT [FK_Products_Units] FOREIGN KEY ([UnitID]) REFERENCES [dbo].[Units] ([UnitID]),
        CONSTRAINT [FK_Products_Suppliers] FOREIGN KEY ([SupplierID]) REFERENCES [dbo].[Suppliers] ([SupplierID]),
        CONSTRAINT [FK_Products_Manufacturers] FOREIGN KEY ([ManufacturerID]) REFERENCES [dbo].[Manufacturers] ([ManufacturerID]),
        CONSTRAINT [FK_Products_Categories] FOREIGN KEY ([CategoryID]) REFERENCES [dbo].[Categories] ([CategoryID])
);

CREATE TABLE [dbo].[Orders]
(
        [OrderID] int IDENTITY(1,1) NOT NULL,
        [UserID] int NOT NULL,
        [PickupPointID] int NOT NULL,
        [ReceiptCode] nvarchar(20) NOT NULL,
        [OrderStatusID] int NOT NULL,
        [OrderDate] date NOT NULL,
        [DeliveryDate] date NOT NULL,
        CONSTRAINT [PK_Orders] PRIMARY KEY ([OrderID]),
        CONSTRAINT [CK_Orders_DeliveryDate] CHECK ([DeliveryDate] >= [OrderDate]),
        CONSTRAINT [FK_Orders_Users] FOREIGN KEY ([UserID]) REFERENCES [dbo].[Users] ([UserID]),
        CONSTRAINT [FK_Orders_PickupPoints] FOREIGN KEY ([PickupPointID]) REFERENCES [dbo].[PickupPoints] ([PickupPointID]),
        CONSTRAINT [FK_Orders_OrderStatuses] FOREIGN KEY ([OrderStatusID]) REFERENCES [dbo].[OrderStatuses] ([OrderStatusID])
);

CREATE TABLE [dbo].[OrderItems]
(
        [OrderItemID] int IDENTITY(1,1) NOT NULL,
        [OrderID] int NOT NULL,
        [ProductID] int NOT NULL,
        [Quantity] int NOT NULL,
        CONSTRAINT [PK_OrderItems] PRIMARY KEY ([OrderItemID]),
        CONSTRAINT [UQ_OrderItems_Order_Product] UNIQUE ([OrderID], [ProductID]),
        CONSTRAINT [CK_OrderItems_Quantity] CHECK ([Quantity] > 0),
        CONSTRAINT [FK_OrderItems_Orders] FOREIGN KEY ([OrderID]) REFERENCES [dbo].[Orders] ([OrderID]) ON DELETE CASCADE,
        CONSTRAINT [FK_OrderItems_Products] FOREIGN KEY ([ProductID]) REFERENCES [dbo].[Products] ([ProductID])
);

SET IDENTITY_INSERT [dbo].[Roles] ON;
INSERT INTO [dbo].[Roles] ([RoleID], [RoleName])
VALUES
    (1, N'Администратор'),
    (2, N'Менеджер'),
    (3, N'Авторизированный клиент');
SET IDENTITY_INSERT [dbo].[Roles] OFF;

SET IDENTITY_INSERT [dbo].[Units] ON;
INSERT INTO [dbo].[Units] ([UnitID], [UnitName])
VALUES
    (1, N'шт.');
SET IDENTITY_INSERT [dbo].[Units] OFF;

SET IDENTITY_INSERT [dbo].[Suppliers] ON;
INSERT INTO [dbo].[Suppliers] ([SupplierID], [SupplierName])
VALUES
    (1, N'Pikeshop'),
    (2, N'Playbig'),
    (3, N'Knauf'),
    (4, N'CHILITOY'),
    (5, N'Vinylon');
SET IDENTITY_INSERT [dbo].[Suppliers] OFF;

SET IDENTITY_INSERT [dbo].[Manufacturers] ON;
INSERT INTO [dbo].[Manufacturers] ([ManufacturerID], [ManufacturerName])
VALUES
    (1, N'ABSпластик'),
    (2, N'BambiniFelici'),
    (3, N'Junion');
SET IDENTITY_INSERT [dbo].[Manufacturers] OFF;

SET IDENTITY_INSERT [dbo].[Categories] ON;
INSERT INTO [dbo].[Categories] ([CategoryID], [CategoryName])
VALUES
    (1, N'Игровой набор'),
    (2, N'Конструктор'),
    (3, N'Детский музыкальный инструмент'),
    (4, N'Машинка');
SET IDENTITY_INSERT [dbo].[Categories] OFF;

SET IDENTITY_INSERT [dbo].[OrderStatuses] ON;
INSERT INTO [dbo].[OrderStatuses] ([OrderStatusID], [StatusName])
VALUES
    (1, N'Новый'),
    (2, N'Завершен');
SET IDENTITY_INSERT [dbo].[OrderStatuses] OFF;

SET IDENTITY_INSERT [dbo].[PickupPoints] ON;
INSERT INTO [dbo].[PickupPoints] ([PickupPointID], [Address])
VALUES
    (1, N'420151, г. Лесной, ул. Вишневая, 32'),
    (2, N'125061, г. Лесной, ул. Подгорная, 8'),
    (3, N'630370, г. Лесной, ул. Шоссейная, 24'),
    (4, N'400562, г. Лесной, ул. Зеленая, 32'),
    (5, N'614510, г. Лесной, ул. Маяковского, 47'),
    (6, N'410542, г. Лесной, ул. Светлая, 46'),
    (7, N'620839, г. Лесной, ул. Цветочная, 8'),
    (8, N'443890, г. Лесной, ул. Коммунистическая, 1'),
    (9, N'603379, г. Лесной, ул. Спортивная, 46'),
    (10, N'603721, г. Лесной, ул. Гоголя, 41'),
    (11, N'410172, г. Лесной, ул. Северная, 13'),
    (12, N'614611, г. Лесной, ул. Молодежная, 50'),
    (13, N'454311, г.Лесной, ул. Новая, 19'),
    (14, N'660007, г.Лесной, ул. Октябрьская, 19'),
    (15, N'603036, г. Лесной, ул. Садовая, 4'),
    (16, N'394060, г.Лесной, ул. Фрунзе, 43'),
    (17, N'410661, г. Лесной, ул. Школьная, 50'),
    (18, N'625590, г. Лесной, ул. Коммунистическая, 20'),
    (19, N'625683, г. Лесной, ул. 8 Марта'),
    (20, N'450983, г.Лесной, ул. Комсомольская, 26'),
    (21, N'394782, г. Лесной, ул. Чехова, 3'),
    (22, N'603002, г. Лесной, ул. Дзержинского, 28'),
    (23, N'450558, г. Лесной, ул. Набережная, 30'),
    (24, N'344288, г. Лесной, ул. Чехова, 1'),
    (25, N'614164, г.Лесной,  ул. Степная, 30'),
    (26, N'394242, г. Лесной, ул. Коммунистическая, 43'),
    (27, N'660540, г. Лесной, ул. Солнечная, 25'),
    (28, N'125837, г. Лесной, ул. Шоссейная, 40'),
    (29, N'125703, г. Лесной, ул. Партизанская, 49'),
    (30, N'625283, г. Лесной, ул. Победы, 46'),
    (31, N'614753, г. Лесной, ул. Полевая, 35'),
    (32, N'426030, г. Лесной, ул. Маяковского, 44'),
    (33, N'450375, г. Лесной ул. Клубная, 44'),
    (34, N'625560, г. Лесной, ул. Некрасова, 12'),
    (35, N'630201, г. Лесной, ул. Комсомольская, 17'),
    (36, N'190949, г. Лесной, ул. Мичурина, 26');
SET IDENTITY_INSERT [dbo].[PickupPoints] OFF;

SET IDENTITY_INSERT [dbo].[Users] ON;
INSERT INTO [dbo].[Users] ([UserID], [RoleID], [FullName], [Login], [Password])
VALUES
    (1, 1, N'Ворсин Петр Евгеньевич', N'94d5ous@gmail.com', N'uzWC67'),
    (2, 1, N'Старикова Елена Павловна', N'uth4iz@mail.com', N'2L6KZG'),
    (3, 1, N'Одинцов Серафим Артёмович', N'yzls62@outlook.com', N'JlFRCZ'),
    (4, 2, N'Михайлюк Анна Вячеславовна', N'1diph5e@tutanota.com', N'8ntwUp'),
    (5, 2, N'Ситдикова Елена Анатольевна', N'tjde7c@yahoo.com', N'YOyhfR'),
    (6, 2, N'Никифорова Весения Николаевна', N'wpmrc3do@tutanota.com', N'RSbvHv'),
    (7, 3, N'Степанов Михаил Артёмович', N'5d4zbu@tutanota.com', N'rwVDh9'),
    (8, 3, N'Ворсин Петр Евгеньевич', N'ptec8ym@yahoo.com', N'LdNyos'),
    (9, 3, N'Старикова Елена Павловна', N'1qz4kw@mail.com', N'gynQMT'),
    (10, 3, N'Сазонов Руслан Германович', N'4np6se@mail.com', N'AtnDjr');
SET IDENTITY_INSERT [dbo].[Users] OFF;

SET IDENTITY_INSERT [dbo].[Products] ON;
INSERT INTO [dbo].[Products] ([ProductID], [Article], [ProductName], [UnitID], [Price], [SupplierID], [ManufacturerID], [CategoryID], [Discount], [StockQuantity], [Description], [PhotoPath])
VALUES
    (1, N'PMEZMH', N'Детский игровой набор машинок Щенячий патруль / Dogs mini . 9 героев + 9 инерфионных машинок', 1, CAST(1414.00 AS decimal(18,2)), 1, 1, 1, CAST(22.00 AS decimal(5,2)), 50, N'Детский набор машинок с героями мультсериала «Щенячий патруль» подойдет как для мальчиков, так и для девочек. В детский набор входит 9 фигурок щенков спасателей.', N'images/1.jpg'),
    (2, N'BPV4MM', N'Конструктор Гарри Поттер Сова Букля 630 деталей совместим с lego harry potter, лего совместимый)', 1, CAST(771.00 AS decimal(18,2)), 2, 1, 2, CAST(15.00 AS decimal(5,2)), 26, N'Коллекционная модель Букля состоит из множества потрясающих элементов, а также специального механизма внутри. С его помощью можно плавно поднимать-опускать крылья птицы.', N'images/2.jpg'),
    (3, N'JVL42J', N'Музыкальные инструменты для детей, ксилофон, барабаны, развивающие игрушки, игрушки для детей', 1, CAST(2750.00 AS decimal(18,2)), 2, 2, 3, CAST(15.00 AS decimal(5,2)), 0, N'Откройте мир музыки для вашего ребенка с этой уникальной игрушкой! Это многофункциональное музыкальное чудо объединяет в себе всё, что нужно для творческого развития.', N'images/3.jpg'),
    (4, N'F895RB', N'Машинка игрушка диско шар светящаяся музыкальная', 1, CAST(368.00 AS decimal(18,2)), 3, 1, 4, CAST(6.00 AS decimal(5,2)), 7, N'Светящаяся музыкальная машина с диско шаром переливается разными цветами, играет ритмичные мелодии, объезжает препятствия и крутится, поэтому с ней точно не будет скучно.', N'images/4.jpg'),
    (5, N'3XBOTN', N'Игровой набор Hot Wheels Action Loop Cyclone Challenge Track, с машинкой и удобным хранением, HTK16', 1, CAST(3426.00 AS decimal(18,2)), 3, 2, 1, CAST(10.00 AS decimal(5,2)), 21, N'Игровой набор Hot Wheels Action Loop Cyclone Challenge Track - это уникальная игра, которая позволит вам испытать себя и своих друзей в скорости и ловкости. Этот набор состоит из металлической дорожки с циклоном, которая создает потрясающий эффект и добавляет дополнительную сложность в игру.', N'images/5.jpg'),
    (6, N'3L7RCZ', N'Игровой набор с деревянными машинками Стройплощадка Кран-Паркс, Junion', 1, CAST(7400.00 AS decimal(18,2)), 3, 3, 1, CAST(15.00 AS decimal(5,2)), 0, N'Игровой набор «Стройплощадка Кран-Паркс Junion» — это большая игрушечная парковка с деревянными машинками и настоящим подъёмным краном, придуманная в Яндексе настоящими родителями.', N'images/6.jpg'),
    (7, N'S72AM3', N'Синтезатор детский с микрофоном 61 клавиша', 1, CAST(1749.00 AS decimal(18,2)), 4, 3, 3, CAST(10.00 AS decimal(5,2)), 35, N'Откройте для ребенка дверь в мир музыки с детским синтезатором! Этот компактный инструмент с микрофоном станет верным другом для юных музыкантов, помогая им развивать творческий потенциал и получать удовольствие от игры.', N'images/7.jpg'),
    (8, N'2G3280', N'Деревянный игровой набор JUNION Стройплощадка "Кран-Паркс" с подъёмным, строительным краном и машинками, 18 предметов, подвижные элементы', 1, CAST(1624.00 AS decimal(18,2)), 5, 3, 1, CAST(9.00 AS decimal(5,2)), 20, N'Игровой набор «Стройплощадка Кран-Паркс Junion» — это большая игрушечная парковка с деревянными машинками и настоящим подъёмным краном, придуманная в Яндексе настоящими родителями.', N'images/8.jpg'),
    (9, N'MIO8YV', N'Музыкальная игрушка интерактивная Пульт, детский прорезыватель для малышей', 1, CAST(305.00 AS decimal(18,2)), 5, 2, 3, CAST(9.00 AS decimal(5,2)), 31, N'Музыкальная игрушка интерактивная Пульт, детский прорезыватель для малышей', N'images/9.jpg'),
    (10, N'UER2QD', N'Большой набор опытов и экспериментов для детей 14 в 1', 1, CAST(2506.00 AS decimal(18,2)), 5, 2, 1, CAST(8.00 AS decimal(5,2)), 27, N'Большой набор опытов и экспериментов для детей 14 в 1', N'images/10.jpg');
SET IDENTITY_INSERT [dbo].[Products] OFF;

SET IDENTITY_INSERT [dbo].[Orders] ON;
INSERT INTO [dbo].[Orders] ([OrderID], [UserID], [PickupPointID], [ReceiptCode], [OrderStatusID], [OrderDate], [DeliveryDate])
VALUES
    (1, 7, 1, N'901', 2, CAST(N'2025-02-27' AS date), CAST(N'2025-04-20' AS date)),
    (2, 8, 11, N'902', 2, CAST(N'2024-09-28' AS date), CAST(N'2025-04-21' AS date)),
    (3, 9, 2, N'903', 2, CAST(N'2025-03-21' AS date), CAST(N'2025-04-22' AS date)),
    (4, 10, 11, N'904', 2, CAST(N'2025-02-20' AS date), CAST(N'2025-04-23' AS date)),
    (5, 7, 2, N'905', 2, CAST(N'2025-03-17' AS date), CAST(N'2025-04-24' AS date)),
    (6, 8, 15, N'906', 2, CAST(N'2025-03-01' AS date), CAST(N'2025-04-25' AS date)),
    (7, 9, 3, N'907', 2, CAST(N'2025-02-28' AS date), CAST(N'2025-04-26' AS date)),
    (8, 10, 19, N'908', 1, CAST(N'2025-03-31' AS date), CAST(N'2025-04-27' AS date)),
    (9, 9, 5, N'909', 1, CAST(N'2025-04-02' AS date), CAST(N'2025-04-28' AS date)),
    (10, 10, 19, N'910', 1, CAST(N'2025-04-03' AS date), CAST(N'2025-04-29' AS date));
SET IDENTITY_INSERT [dbo].[Orders] OFF;

SET IDENTITY_INSERT [dbo].[OrderItems] ON;
INSERT INTO [dbo].[OrderItems] ([OrderItemID], [OrderID], [ProductID], [Quantity])
VALUES
    (1, 1, 1, 2),
    (2, 1, 2, 2),
    (3, 2, 3, 1),
    (4, 2, 4, 1),
    (5, 3, 5, 10),
    (6, 3, 6, 10),
    (7, 4, 7, 5),
    (8, 4, 8, 4),
    (9, 5, 9, 2),
    (10, 5, 10, 2),
    (11, 6, 1, 2),
    (12, 6, 2, 2),
    (13, 7, 3, 1),
    (14, 7, 4, 1),
    (15, 8, 5, 10),
    (16, 8, 6, 10),
    (17, 9, 7, 5),
    (18, 9, 8, 4),
    (19, 10, 9, 2),
    (20, 10, 10, 2);
SET IDENTITY_INSERT [dbo].[OrderItems] OFF;

COMMIT TRANSACTION;
GO
-- Контрольные количества записей после импорта.
SELECT N'Products' AS [TableName], COUNT(*) AS [RowCount] FROM [dbo].[Products]
UNION ALL SELECT N'Users', COUNT(*) FROM [dbo].[Users]
UNION ALL SELECT N'Orders', COUNT(*) FROM [dbo].[Orders]
UNION ALL SELECT N'OrderItems', COUNT(*) FROM [dbo].[OrderItems]
UNION ALL SELECT N'PickupPoints', COUNT(*) FROM [dbo].[PickupPoints];
GO
