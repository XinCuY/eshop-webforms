<%@ Page Title="" Language="C#" MasterPageFile="~/Shop.Master" AutoEventWireup="true" CodeBehind="detail.aspx.cs" Inherits="eshop1._0.detail" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:eshopConnectionString %>" SelectCommand="SELECT * FROM [merchandisc] WHERE ([MerId] = @MerId)">
    <SelectParameters>
        <asp:QueryStringParameter Name="MerId" QueryStringField="Id" Type="String" />
    </SelectParameters>
</asp:SqlDataSource>
<asp:DetailsView ID="DetailsView1" runat="server" Height="50px" Width="100%" AutoGenerateRows="False" DataKeyNames="MerId" DataSourceID="SqlDataSource1">
    <Fields>
        <asp:BoundField DataField="MerId" HeaderText="商品编号" ReadOnly="True" SortExpression="MerId" />
        <asp:BoundField DataField="MerName" HeaderText="商品名称" SortExpression="MerName" />
        <asp:ImageField DataImageUrlField="Picture" HeaderText="图片">
            <ControlStyle Width="100px" />
        </asp:ImageField>
        <asp:BoundField DataField="Price" DataFormatString="{0:C}" HeaderText="商品价格" SortExpression="Price" />
        <asp:BoundField DataField="SPrice" DataFormatString="{0:C}" HeaderText="市场价格" SortExpression="SPrice" />
        <asp:BoundField DataField="GoodDesc" HeaderText="商品描述" SortExpression="GoodDesc" />
        <asp:BoundField DataField="GoodFacturer" HeaderText="商品厂家" SortExpression="GoodFacturer" />
        <asp:BoundField DataField="LeaveFactoryDate" HeaderText="出厂日期" SortExpression="LeaveFactoryDate" />
    </Fields>
</asp:DetailsView>
</asp:Content>
