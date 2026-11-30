USE [eshop]
GO
IF OBJECT_ID('merchandisc','U') IS NOT NULL
    DROP TABLE [merchandisc]
GO
CREATE TABLE [merchandisc](
	[MerId] [int] IDENTITY(1,1) NOT NULL,
	[category] [varchar](50) NULL,
	[MerName] [varchar](200) NULL,
	[Price] [decimal](18, 2) NULL,
	[SPrice] [decimal](18, 2) NULL,
	[Picture] [varchar](200) NULL,
	[GoodDesc] [varchar](500) NULL,
	[GoodFacturer] [varchar](100) NULL,
	[LeaveFactoryDate] [varchar](50) NULL,
	[Special] [int] NULL,
	[Inputdate] [varchar](50) NULL,
	[Bengindate] [varchar](50) NULL,
	[enddate] [varchar](50) NULL,
 CONSTRAINT [PK_merchandisc] PRIMARY KEY CLUSTERED ([MerId] ASC)
)
GO
SET IDENTITY_INSERT [merchandisc] ON
INSERT [merchandisc] ([MerId],[category],[MerName],[Price],[SPrice],[Picture],[GoodDesc],[GoodFacturer],[LeaveFactoryDate],[Special],[Inputdate],[Bengindate],[enddate]) VALUES
 (1,'1',N'尼康（尼康）D90单反数码相机（套机）18-105/3.5-5.6VR镜头',8900.00,6999.00,'product/DC_nikon_D90_01_m.jpeg',N'尼康D90单反套机',N'尼康',N'2014-01-01',0,N'2015-01-01',N'2015-01-01',N'2016-01-01'),
 (2,'1',N'索尼WX7',1500.00,1510.00,'product/DC_sony.jpeg',N'索尼数码相机',N'索尼',N'2014-02-01',0,N'2015-01-01',N'2015-01-01',N'2016-01-01'),
 (3,'1',N'尼康 S2500 数码相机+4G 存储卡+专用数码包+高速读卡器+液晶贴膜',1498.00,899.00,'product/dc_nikon_s2500.jpeg',N'尼康S2500套装',N'尼康',N'2014-03-01',0,N'2015-01-01',N'2015-01-01',N'2016-01-01'),
 (4,'25',N'Apple苹果 iPad2 MC982CH/A 16GB/WIFI+3G版（白色）',4688.00,4499.00,'product/ipad2.jpeg',N'iPad2 16G 3G版',N'苹果',N'2014-04-01',0,N'2015-01-01',N'2015-01-01',N'2016-01-01'),
 (5,'25',N'苹果iPad2 16G wifi版 平板电脑 9.7英寸屏幕 MC769CH/A黑色',3998.00,3698.00,'product/ipad2_16G.jpeg',N'iPad2 16G wifi版',N'苹果',N'2014-05-01',0,N'2015-01-01',N'2015-01-01',N'2016-01-01'),
 (6,'25',N'小魔女Magic iPad2智能休眠皮套-支架保护套-玫红色',198.00,98.00,'product/magic ipad2.jpeg',N'iPad2 保护套',N'小魔女',N'2014-06-01',0,N'2015-01-01',N'2015-01-01',N'2016-01-01'),
 (7,'25',N'苹果iPad2 Smart Cover聚氨酯PU皮套/休眠保护套(浅蓝+防尘套装)蓝',598.00,298.00,'product/smart_cover.jpeg',N'iPad2 Smart Cover',N'苹果',N'2014-07-01',0,N'2015-01-01',N'2015-01-01',N'2016-01-01'),
 (8,'38',N'汉王N618T电纸书',3280.00,3150.00,'product/cepDrIwy5PoE.jpg',N'汉王电纸书',N'汉王',N'2014-08-01',0,N'2015-01-01',N'2015-01-01',N'2016-01-01')
SET IDENTITY_INSERT [merchandisc] OFF
GO
