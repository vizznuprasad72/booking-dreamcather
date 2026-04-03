<%@ Page Title="" Language="C#" MasterPageFile="~/admin.Master" AutoEventWireup="true" CodeBehind="adminmainlogin.aspx.cs" Inherits="bookingproject.adminmainlogin" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <title>Admin Login</title>
    <style>
        body {
            font-family: Arial;
            background-color: #f3f3f3;
        }
        .login-container {
            width: 300px;
            margin: 100px auto;
            padding: 25px;
            border: 1px solid #ccc;
            background-color: #fff;
        }
        .login-container h2 {
            text-align: center;
        }
        .login-container input[type=text], .login-container input[type=password] {
            width: 100%;
            padding: 8px;
            margin: 6px 0;
        }
        .login-container input[type=submit] {
            width: 100%;
            padding: 8px;
            background-color: #007bff;
            color: white;
            border: none;
        }
        .error {
            color: red;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    
        <div class="login-container">
            <h2>Admin Login</h2>
            <asp:Label ID="lblError" runat="server" CssClass="error" />
            <asp:TextBox ID="txtAdminName" runat="server" Placeholder="Admin Name" />
            <asp:TextBox ID="txtAdminPassword" runat="server" TextMode="Password" Placeholder="Password" />
            <asp:Button ID="btnLogin" runat="server" Text="Login" OnClick="btnLogin_Click" />
        </div>

</asp:Content>
