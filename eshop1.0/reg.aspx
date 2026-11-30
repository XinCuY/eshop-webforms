<%@ Page Title="" Language="C#" MasterPageFile="~/Shop.Master" AutoEventWireup="true" CodeBehind="reg.aspx.cs" Inherits="eshop1._0.reg" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .title_bar
        {
            width: 900px;
            padding-left: 30px;
            margin-top: 20px;
text-align :left ;
        }
        .title_content
        {
            width: 500px;
            border-bottom-style: solid;
            border-bottom-width: thin;
            border-bottom-color: #C0C0C0;
            font-family: 黑体;
            font-weight: bold;
            font-size: large;
            color: #339933;
            text-align: left;
            letter-spacing: 3pt;
        }
        .reg_content
        {
            width: 600px;
            margin-top: 5px;
            padding-left: 30px;
            float: left;
        }
        .span_font
        {
            color: #808080;
            margin-left: 15px;
            font-size: small;
        }
        .form_row
        {
            padding: 10px 0px 10px 0px;
            width: 600px;
            clear: both;
        }
        .row_lbl
        {
            padding: 4px 15px 0px 0px;
            width: 120px;
            font-size: 12px;
            color: #333333;
            text-align: right;
            float: left;
        }
        .row_input
        {
            border: 1px solid #DFDFDF;
            float: left;
        }
        .reg_right
        {
            width: 230px;
            height: 150px;
            float: right;
            padding: 10px 0px 0px 20px;
            text-align: left;
            font-size: 14px;
            border-left-style: dotted;
            border-left-width: thin;
            border-left-color: #CCCCCC;
        }
        .btn
        {
            height: 27px;
            width: 70px;
            color: #497825;
            font-weight: bold;
            border: 1px solid #CCCFD3;
            background-color: #FFFFFF;
            margin-left: 100px;
        }
        .error
        {
            width: 120px;
            float: left;
            font-size: 12px;
            text-align: left;
            padding: 4px 5px 0 10px;
            color: #333333;
        }
    </style>

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="title_bar">
        <div class="title_content">
            <span>|注册通行证</span>
        </div>
        <span class="span_font">简化您的购物流程，让您买的更方便，更安全。</span>
    </div>
    <div class="reg_content">
        <div class="form_row">
            <asp:Label ID="lblUser" runat="server" CssClass="row_lbl" Text="您的用户名："></asp:Label>
            <asp:TextBox ID="txtUser" runat="server" CssClass="row_input"></asp:TextBox>
            <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" 
                ControlToValidate="txtUser" ErrorMessage="RequiredFieldValidator">用户不得为空！</asp:RequiredFieldValidator>
        <div class="form_row">
            <asp:Label ID="lblRpwd" runat="server" CssClass="row_lbl" Text="请设置密码："></asp:Label>
            <asp:TextBox ID="txtRpwd" runat="server" CssClass="row_input" TextMode="Password"></asp:TextBox>
            <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" 
                ErrorMessage="密码为必填项" ControlToValidate="txtRpwd">密码不得为空！</asp:RequiredFieldValidator>
        </div>
        </div>
        <div class="form_row">
            <asp:Label ID="lblRepwd" runat="server" CssClass="row_lbl" Text="确认密码："></asp:Label>
            <asp:TextBox ID="txtRepwd" runat="server" CssClass="row_input" TextMode="Password"></asp:TextBox>
            <asp:CompareValidator ID="CompareValidator1" runat="server" 
                ControlToCompare="txtRpwd" ControlToValidate="txtRepwd" ErrorMessage="两次密码不同">密码不一致</asp:CompareValidator>
        </div>
        <div class="form_row">
            <asp:Label ID="lblSex" runat="server" CssClass="row_lbl" Text="性     别："></asp:Label>
            <asp:RadioButtonList ID="rdoSex" runat="server" CssClass="row_input" RepeatDirection="Horizontal" Width="96px">
                <asp:ListItem>男</asp:ListItem>
                <asp:ListItem>女</asp:ListItem>
            </asp:RadioButtonList>
        </div>
        <div class="form_row">
            <asp:Label ID="lblBirth" runat="server" CssClass="row_lbl" Text="出生年月："></asp:Label>
            <asp:TextBox ID="txtBirth" runat="server" CssClass="row_input"></asp:TextBox>
            <asp:RangeValidator ID="RangeValidator1" runat="server" 
                ControlToValidate="txtBirth" ErrorMessage="请输入一个0-100的整数" 
                MaximumValue="2024-12-31" MinimumValue="1924-01-01" Type="Date">日期设置错误</asp:RangeValidator>
        </div>
        <div class="form_row">
            <asp:Label ID="lblEducation" runat="server" CssClass="row_lbl" Text="学       历："></asp:Label>
            <asp:DropDownList ID="ddlEducation" runat="server" CssClass="row_input">
                <asp:ListItem>博士</asp:ListItem>
                <asp:ListItem>研究生</asp:ListItem>
                <asp:ListItem>本科</asp:ListItem>
                <asp:ListItem>专科</asp:ListItem>
                <asp:ListItem>中专</asp:ListItem>
                <asp:ListItem>高中</asp:ListItem>
                <asp:ListItem>初中</asp:ListItem>
            </asp:DropDownList>
        </div>
        <div class="form_row">
            <asp:Label ID="lblAddresss" runat="server"  CssClass="row_lbl" Text="联系地址:"></asp:Label>
            <asp:TextBox ID="txtAddress" runat="server" CssClass="row_input"></asp:TextBox>
        </div>
        <div class="form_row">
            <asp:Label ID="lblTel" runat="server" CssClass="row_lbl" Text="联系电话："></asp:Label>
            <asp:TextBox ID="txtTel" runat="server" CssClass="row_input"></asp:TextBox>
            <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" 
                ErrorMessage="请输入一个合法电话号码" ControlToValidate="txtTel" 
                ValidationExpression="(\(\d{3}\)|\d{3}-)?\d{8}" Visible="False">联系电话格式不正确</asp:RegularExpressionValidator>
        </div>
        <div class="form_row">
            <asp:Label ID="lblPost" runat="server" CssClass="row_lbl" Text="邮政编码："></asp:Label>
            <asp:TextBox ID="txtPost" runat="server" CssClass="row_input"></asp:TextBox>
            <asp:RegularExpressionValidator ID="RegularExpressionValidator2" runat="server" 
                ErrorMessage="邮政编码格式不正确" ControlToValidate="txtPost" 
                ValidationExpression="\d{6}">邮编格式不正确</asp:RegularExpressionValidator>
        </div>
        <div class="form_row">
            <asp:Label ID="lblEmail" runat="server" CssClass="row_lbl"  Text="电子邮箱："></asp:Label>
            <asp:TextBox ID="txtEmail" runat="server" CssClass="row_input"></asp:TextBox>
            <asp:RegularExpressionValidator ID="RegularExpressionValidator3" runat="server" 
                ErrorMessage="请输入一个合法的email" ControlToValidate="txtEmail" 
                ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*">邮箱格式不正确</asp:RegularExpressionValidator>
        </div>
        <div class="form_row">
            <asp:Label ID="lblAttention" runat="server" CssClass="row_lbl" Text="关注产品类型："></asp:Label>
            <asp:CheckBoxList ID="cblAttention" runat="server"  CssClass="row_input" RepeatColumns="3" RepeatDirection="Horizontal" Width="329px">
                <asp:ListItem>手机</asp:ListItem>
                <asp:ListItem>照相机</asp:ListItem>
                <asp:ListItem>数码相机</asp:ListItem>
                <asp:ListItem>数字家电</asp:ListItem>
                <asp:ListItem>笔记本</asp:ListItem>
                <asp:ListItem>高清播放机</asp:ListItem>
                <asp:ListItem>平板电脑</asp:ListItem>
                <asp:ListItem>电子书</asp:ListItem>
                <asp:ListItem>GPS</asp:ListItem>
            </asp:CheckBoxList>
        </div>
        <div class="form_row">
            <asp:Button ID="btnRegist" runat="server" Text="完成注册" CssClass="btn" OnClick="btnRegist_Click" />
            <asp:Button ID="btnReset" runat="server" Text="重置" CssClass="btn" />
        </div>
    </div>
    <div class="reg_right">
        <div>
            已经拥有帐户?
        </div>
    </div>

</asp:Content>
