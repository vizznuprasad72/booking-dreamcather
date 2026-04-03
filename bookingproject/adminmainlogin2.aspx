<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="adminmainlogin2.aspx.cs" Inherits="bookingproject.adminmainlogin2" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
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
</head>
<body>
    <form id="form1" runat="server">
        <div class="login-container">
            <h2>Admin Login</h2>
            <asp:Label ID="lblError" runat="server" CssClass="error" />
            <asp:TextBox ID="txtAdminName" runat="server" Placeholder="Admin Name" />
            <asp:TextBox ID="txtAdminPassword" runat="server" TextMode="Password" Placeholder="Password" />
            <asp:Button ID="btnLogin" runat="server" Text="Login" OnClick="btnLogin_Click" />
        </div>
    </form>
</body>
</html>
