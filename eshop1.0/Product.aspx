<%@ Page Title="" Language="C#" MasterPageFile="~/Shop.Master" AutoEventWireup="true" CodeBehind="Product.aspx.cs" Inherits="eshop1._0.Product" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div style="margin: 10px 0px 10px 10px;">
        <asp:Label ID="lblText" runat="server" Text="关键字："></asp:Label>
        <asp:TextBox ID="txtSearch" runat="server"></asp:TextBox>
        <asp:Button ID="btnSearch" runat="server" Text="GO" OnClick="btnSearch_Click" />
    </div>
    <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" DataSourceID="SqlDataSource1"
        AllowPaging="True" PageSize="5" AllowSorting="True" Width="100%" GridLines="Both">
        <PagerSettings Mode="NextPreviousFirstLast" FirstPageText="首页" LastPageText="最后一页"
            NextPageText="下一页" PreviousPageText="上一页" />
        <Columns>
            <asp:ImageField DataImageUrlField="Picture" HeaderText="图片" ControlStyle-Width="100px">
            </asp:ImageField>
            <asp:HyperLinkField DataTextField="MerName" HeaderText="商品名称" SortExpression="MerName"
                DataNavigateUrlFields="MerId" DataNavigateUrlFormatString="detail.aspx?id={0}" />
            <asp:BoundField DataField="Price" HeaderText="商品价格" SortExpression="Price" DataFormatString="{0:C}" />
            <asp:BoundField DataField="Sprice" HeaderText="商品现价" SortExpression="Sprice" DataFormatString="{0:C}" />
            <asp:ButtonField Text="购买" HeaderText="购买" ButtonType="Button" />
            <asp:ButtonField Text="收藏" HeaderText="收藏" ButtonType="Button" />
        </Columns>
    </asp:GridView>
    <asp:SqlDataSource ID="SqlDataSource1" runat="server"
        ConnectionString="<%$ ConnectionStrings:eshopConnectionString %>"
        SelectCommand="SELECT * FROM [merchandisc]"></asp:SqlDataSource>
</asp:Content>
