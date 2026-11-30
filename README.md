# E-Shop 电子商城（ASP.NET WebForms）

一个基于 **ASP.NET WebForms + SQL Server** 的 B2C 电子商城课程实践项目。包含用户注册登录（图形验证码）、Session 登录状态、商品浏览、商品检索和商品详情等模块。

## 功能

### 用户登录
- 图形验证码：GDI+ 动态生成 5 位数字，带干扰线与噪点，验证码保存在 Cookie 中
- 登录校验：先校验验证码，通过后再查询数据库验证账号密码
- Session 保存登录状态，母版页顶部显示「您好，xxx」

### 商品浏览
- `GridView` + `SqlDataSource` 绑定商品数据
- 分页显示（每页 5 条），支持排序
- 商品图片、名称、原价、现价（货币格式）
- 商品名称可点击进入详情页

### 商品检索
- 按商品名称关键字模糊查询（`LIKE`）
- 查询结果重新绑定到 `GridView`

### 商品详情
- 通过 QueryString 传递商品 ID（`detail.aspx?id=1`）
- `DetailsView` 展示商品完整信息

## 界面预览

### 用户登录（图形验证码）

![用户登录](docs/screenshots/login.png)

### 商品浏览与关键字检索

![商品浏览](docs/screenshots/product-list.png)

### 商品详情

![商品详情](docs/screenshots/product-detail.png)

## 技术栈

- ASP.NET WebForms / .NET Framework 4.0
- C#
- SQL Server + ADO.NET（SqlConnection / SqlCommand / SqlDataReader）
- SqlDataSource / GridView / DetailsView 数据绑定控件
- HTML / CSS / JavaScript（jQuery 1.4）

## 运行方式

1. 用 Visual Studio 打开 `eshop1.0.sln`
2. 在 SQL Server 中新建数据库 `eshop`
3. 执行 `eshop1.0/merchandisc.sql` 创建商品表并导入示例数据
4. 修改 `eshop1.0/Web.config` 中的连接字符串（默认使用本机 SQL Server 集成认证）
5. F5 运行

## 目录结构

```
eshop1.0.sln
eshop1.0/
├── Account/              登录、注册、修改密码（ASP.NET 成员资格）
├── App_Code/             数据访问类 DbManager
├── image/                页面图片资源
├── product/              商品图片
├── login.aspx            用户登录（验证码）
├── checkcode.aspx        验证码生成页
├── Product.aspx          商品浏览 + 检索
├── detail.aspx           商品详情
├── reg.aspx              用户注册
├── Shop.Master           商城母版页
├── merchandisc.sql       商品表建表脚本
└── Web.config            数据库连接配置
```

## 说明

- 本项目为课程学习项目，开发过程中使用了 AI 工具辅助。
- 购物车、订单模块尚未完成。
- 数据库连接字符串仅用于本地开发，不包含任何真实账号信息。
