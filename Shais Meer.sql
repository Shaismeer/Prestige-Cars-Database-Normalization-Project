USE [PrestigeCarsNormalized]
GO
/****** Object:  Schema [Data]    Script Date: 17/05/2026 04:33:32 ******/
CREATE SCHEMA [Data]
GO
/****** Object:  Schema [Output]    Script Date: 17/05/2026 04:33:32 ******/
CREATE SCHEMA [Output]
GO
/****** Object:  Schema [Process]    Script Date: 17/05/2026 04:33:32 ******/
CREATE SCHEMA [Process]
GO
/****** Object:  Schema [Reference]    Script Date: 17/05/2026 04:33:32 ******/
CREATE SCHEMA [Reference]
GO
/****** Object:  UserDefinedDataType [dbo].[AddressType]    Script Date: 17/05/2026 04:33:32 ******/
CREATE TYPE [dbo].[AddressType] FROM [nvarchar](150) NULL
GO
/****** Object:  UserDefinedDataType [dbo].[CountryCodeType]    Script Date: 17/05/2026 04:33:32 ******/
CREATE TYPE [dbo].[CountryCodeType] FROM [char](3) NULL
GO
/****** Object:  UserDefinedDataType [dbo].[EmailType]    Script Date: 17/05/2026 04:33:32 ******/
CREATE TYPE [dbo].[EmailType] FROM [varchar](255) NULL
GO
/****** Object:  UserDefinedDataType [dbo].[MoneyType]    Script Date: 17/05/2026 04:33:32 ******/
CREATE TYPE [dbo].[MoneyType] FROM [decimal](12, 2) NULL
GO
/****** Object:  UserDefinedDataType [dbo].[NameType]    Script Date: 17/05/2026 04:33:32 ******/
CREATE TYPE [dbo].[NameType] FROM [nvarchar](150) NULL
GO
/****** Object:  UserDefinedDataType [dbo].[PhoneType]    Script Date: 17/05/2026 04:33:32 ******/
CREATE TYPE [dbo].[PhoneType] FROM [varchar](20) NULL
GO
/****** Object:  UserDefinedDataType [dbo].[PostalCodeType]    Script Date: 17/05/2026 04:33:32 ******/
CREATE TYPE [dbo].[PostalCodeType] FROM [nvarchar](15) NULL
GO
/****** Object:  UserDefinedDataType [dbo].[ShortNameType]    Script Date: 17/05/2026 04:33:32 ******/
CREATE TYPE [dbo].[ShortNameType] FROM [nvarchar](50) NULL
GO
/****** Object:  Table [Data].[Customer]    Script Date: 17/05/2026 04:33:32 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [Data].[Customer](
	[CustomerID] [int] IDENTITY(1,1) NOT NULL,
	[CustomerName] [dbo].[NameType] NOT NULL,
	[Address1] [dbo].[AddressType] NOT NULL,
	[Address2] [dbo].[AddressType] NULL,
	[Town] [dbo].[ShortNameType] NOT NULL,
	[PostalCode] [dbo].[PostalCodeType] NULL,
	[CountryID] [int] NOT NULL,
	[PhoneNumber] [dbo].[PhoneType] NULL,
	[EmailAddress] [dbo].[EmailType] NULL,
	[IsReseller] [bit] NOT NULL,
	[IsCreditRisk] [bit] NOT NULL,
	[CreatedDate] [datetime2](7) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[CustomerID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
 CONSTRAINT [UQ_Customer_Email] UNIQUE NONCLUSTERED 
(
	[EmailAddress] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [Data].[Make]    Script Date: 17/05/2026 04:33:32 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [Data].[Make](
	[MakeID] [smallint] IDENTITY(1,1) NOT NULL,
	[MakeName] [dbo].[NameType] NOT NULL,
	[CountryID] [int] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[MakeID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
 CONSTRAINT [UQ_MakeName] UNIQUE NONCLUSTERED 
(
	[MakeName] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [Data].[Model]    Script Date: 17/05/2026 04:33:32 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [Data].[Model](
	[ModelID] [smallint] IDENTITY(1,1) NOT NULL,
	[MakeID] [smallint] NOT NULL,
	[ModelName] [dbo].[NameType] NOT NULL,
	[ModelVariant] [dbo].[NameType] NULL,
	[YearFirstProduced] [char](4) NOT NULL,
	[YearLastProduced] [char](4) NULL,
PRIMARY KEY CLUSTERED 
(
	[ModelID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [Data].[Sales]    Script Date: 17/05/2026 04:33:32 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [Data].[Sales](
	[SalesID] [int] IDENTITY(1,1) NOT NULL,
	[CustomerID] [int] NOT NULL,
	[VehicleID] [int] NOT NULL,
	[SaleDate] [date] NOT NULL,
	[TotalAmount] [dbo].[MoneyType] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[SalesID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [Data].[Vehicle]    Script Date: 17/05/2026 04:33:32 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [Data].[Vehicle](
	[VehicleID] [int] IDENTITY(1,1) NOT NULL,
	[ModelID] [smallint] NOT NULL,
	[VIN] [varchar](50) NOT NULL,
	[VehicleColor] [nvarchar](50) NULL,
	[ManufactureYear] [char](4) NOT NULL,
	[PurchasePrice] [dbo].[MoneyType] NOT NULL,
	[SalePrice] [dbo].[MoneyType] NULL,
	[IsSold] [bit] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[VehicleID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
 CONSTRAINT [UQ_VIN] UNIQUE NONCLUSTERED 
(
	[VIN] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [Process].[WorkflowSteps]    Script Date: 17/05/2026 04:33:32 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [Process].[WorkflowSteps](
	[WorkflowStepID] [int] IDENTITY(1,1) NOT NULL,
	[WorkflowName] [nvarchar](100) NOT NULL,
	[StepDescription] [nvarchar](255) NULL,
	[StartTime] [datetime2](7) NULL,
	[EndTime] [datetime2](7) NULL,
	[Status] [nvarchar](50) NULL,
PRIMARY KEY CLUSTERED 
(
	[WorkflowStepID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [Reference].[Country]    Script Date: 17/05/2026 04:33:32 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [Reference].[Country](
	[CountryID] [int] IDENTITY(1,1) NOT NULL,
	[CountryName] [dbo].[NameType] NOT NULL,
	[CountryISO2] [char](2) NOT NULL,
	[CountryISO3] [dbo].[CountryCodeType] NOT NULL,
	[SalesRegion] [nvarchar](50) NOT NULL,
	[FlagFileName] [nvarchar](100) NULL,
PRIMARY KEY CLUSTERED 
(
	[CountryID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
 CONSTRAINT [UQ_CountryISO2] UNIQUE NONCLUSTERED 
(
	[CountryISO2] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
 CONSTRAINT [UQ_CountryISO3] UNIQUE NONCLUSTERED 
(
	[CountryISO3] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Index [IX_Customer_CountryID]    Script Date: 17/05/2026 04:33:32 ******/
CREATE NONCLUSTERED INDEX [IX_Customer_CountryID] ON [Data].[Customer]
(
	[CountryID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [IX_Model_MakeID]    Script Date: 17/05/2026 04:33:32 ******/
CREATE NONCLUSTERED INDEX [IX_Model_MakeID] ON [Data].[Model]
(
	[MakeID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [IX_Vehicle_ModelID]    Script Date: 17/05/2026 04:33:32 ******/
CREATE NONCLUSTERED INDEX [IX_Vehicle_ModelID] ON [Data].[Vehicle]
(
	[ModelID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
ALTER TABLE [Data].[Customer] ADD  CONSTRAINT [DF_Customer_IsReseller]  DEFAULT ((0)) FOR [IsReseller]
GO
ALTER TABLE [Data].[Customer] ADD  DEFAULT ((0)) FOR [IsCreditRisk]
GO
ALTER TABLE [Data].[Customer] ADD  DEFAULT (getdate()) FOR [CreatedDate]
GO
ALTER TABLE [Data].[Vehicle] ADD  DEFAULT ((0)) FOR [IsSold]
GO
ALTER TABLE [Process].[WorkflowSteps] ADD  DEFAULT (getdate()) FOR [StartTime]
GO
ALTER TABLE [Process].[WorkflowSteps] ADD  DEFAULT ('Started') FOR [Status]
GO
ALTER TABLE [Data].[Customer]  WITH CHECK ADD  CONSTRAINT [FK_Customer_Country] FOREIGN KEY([CountryID])
REFERENCES [Reference].[Country] ([CountryID])
GO
ALTER TABLE [Data].[Customer] CHECK CONSTRAINT [FK_Customer_Country]
GO
ALTER TABLE [Data].[Make]  WITH CHECK ADD  CONSTRAINT [FK_Make_Country] FOREIGN KEY([CountryID])
REFERENCES [Reference].[Country] ([CountryID])
GO
ALTER TABLE [Data].[Make] CHECK CONSTRAINT [FK_Make_Country]
GO
ALTER TABLE [Data].[Model]  WITH CHECK ADD  CONSTRAINT [FK_Model_Make] FOREIGN KEY([MakeID])
REFERENCES [Data].[Make] ([MakeID])
GO
ALTER TABLE [Data].[Model] CHECK CONSTRAINT [FK_Model_Make]
GO
ALTER TABLE [Data].[Sales]  WITH CHECK ADD  CONSTRAINT [FK_Sales_Customer] FOREIGN KEY([CustomerID])
REFERENCES [Data].[Customer] ([CustomerID])
GO
ALTER TABLE [Data].[Sales] CHECK CONSTRAINT [FK_Sales_Customer]
GO
ALTER TABLE [Data].[Sales]  WITH CHECK ADD  CONSTRAINT [FK_Sales_Vehicle] FOREIGN KEY([VehicleID])
REFERENCES [Data].[Vehicle] ([VehicleID])
GO
ALTER TABLE [Data].[Sales] CHECK CONSTRAINT [FK_Sales_Vehicle]
GO
ALTER TABLE [Data].[Vehicle]  WITH CHECK ADD  CONSTRAINT [FK_Vehicle_Model] FOREIGN KEY([ModelID])
REFERENCES [Data].[Model] ([ModelID])
GO
ALTER TABLE [Data].[Vehicle] CHECK CONSTRAINT [FK_Vehicle_Model]
GO
ALTER TABLE [Data].[Model]  WITH CHECK ADD  CONSTRAINT [CK_YearFirstProduced] CHECK  (([YearFirstProduced]>='1900'))
GO
ALTER TABLE [Data].[Model] CHECK CONSTRAINT [CK_YearFirstProduced]
GO
ALTER TABLE [Data].[Model]  WITH CHECK ADD  CONSTRAINT [CK_YearLastProduced] CHECK  (([YearLastProduced]>=[YearFirstProduced]))
GO
ALTER TABLE [Data].[Model] CHECK CONSTRAINT [CK_YearLastProduced]
GO
ALTER TABLE [Data].[Sales]  WITH CHECK ADD  CONSTRAINT [CK_TotalAmount] CHECK  (([TotalAmount]>(0)))
GO
ALTER TABLE [Data].[Sales] CHECK CONSTRAINT [CK_TotalAmount]
GO
ALTER TABLE [Data].[Vehicle]  WITH CHECK ADD  CONSTRAINT [CK_PurchasePrice] CHECK  (([PurchasePrice]>(0)))
GO
ALTER TABLE [Data].[Vehicle] CHECK CONSTRAINT [CK_PurchasePrice]
GO
