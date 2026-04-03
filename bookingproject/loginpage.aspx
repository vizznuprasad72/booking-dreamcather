<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="loginpage.aspx.cs" Inherits="bookingproject.loginpage" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Dreamcatcher Login</title>
    <style>
        html, body {
            height: 100%;
            margin: 0;
            padding: 0;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: url('https://images.pexels.com/photos/963276/pexels-photo-963276.jpeg') no-repeat center center fixed;
            background-size: cover;
            display: flex;
            justify-content: center;
            align-items: center;
            position: relative;
        }

        body::before {
            content: "";
            position: fixed;
            top: 0; left: 0; right: 0; bottom: 0;
            background: rgba(0, 0, 0, 0.5);
            z-index: 0;
        }

        .registration-container {
            position: relative;
            z-index: 1;
            background: rgba(255, 255, 255, 0.85);
            border-radius: 15px;
            box-shadow: 0 8px 30px rgba(0, 0, 0, 0.3);
            padding: 40px 35px;
            width: 360px;
            text-align: center;
        }

        .registration-container h2 {
            margin-bottom: 30px;
            font-size: 32px;
            color: #4A2F73;
            font-weight: 700;
            text-shadow: 0 0 8px rgba(74, 47, 115, 0.7);
        }

        .registration-container input,
        .registration-container button {
            width: 75%;
            margin: 12px auto;
            display: block;
            padding: 12px 16px;
            border: 2px solid #ccc;
            border-radius: 10px;
            font-size: 16px;
            text-align: center;
        }

        .registration-container input:focus {
            border-color: #6A5ACD;
            box-shadow: 0 0 8px #6A5ACD;
        }

        .registration-container button {
            width: 100%;
            padding: 14px;
            margin-top: 25px;
            background-color: #6A5ACD;
            border: none;
            color: black;
            font-size: 18px;
            font-weight: 600;
            cursor: pointer;
            box-shadow: 0 0 10px #6A5ACD;
        }

        .registration-container button:hover {
            background-color: #4A2F73;
            box-shadow: 0 0 15px #4A2F73;
        }

        .validator {
            color: red;
            font-size: 12px;
        }

        .registration-link {
            display: block;
            margin-top: 20px;
            font-size: 14px;
            text-decoration: none;
            color: #4A2F73;
            font-weight: 500;
        }

        .registration-link:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="registration-container">
            <h2>User Login</h2>

            <asp:TextBox ID="txtUsername" runat="server" Placeholder="Username" CssClass="input"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfvUsername" runat="server" ControlToValidate="txtUsername" ErrorMessage="Username is required" CssClass="validator" Display="Dynamic" />

            <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" Placeholder="Password" CssClass="input"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfvPassword" runat="server" ControlToValidate="txtPassword" ErrorMessage="Password is required" CssClass="validator" Display="Dynamic" />

            <asp:Button ID="btnLogin" runat="server" Text="Login" OnClick="btnLogin_Click" />

            <asp:HyperLink ID="hlRegister" runat="server" NavigateUrl="~/registration.aspx" CssClass="registration-link">
                Don’t have an account? Create Now
            </asp:HyperLink>
        </div>
    </form>
</body>
</html>
