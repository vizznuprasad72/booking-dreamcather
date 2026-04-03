<%@ Page Title="" Language="C#" MasterPageFile="~/customer.Master" AutoEventWireup="true" CodeBehind="profile.aspx.cs" Inherits="bookingproject.profile" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <title>User Profile</title>
    <style>
        body {
            background: linear-gradient(120deg, #84fab0, #8fd3f4);
        }
        .profile-card {
            margin:10%;
            margin-left:35%;
            
            background: white;
            border-radius: 15px;
            padding: 30px;
            width: 400px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.2);
            text-align: center;
        }
        .profile-card h2 {
            margin-bottom: 20px;
            color: #333;
        }
        .form-group {
            margin: 15px 0;
            text-align: left;
        }
        label {
            font-weight: bold;
            color: #444;
        }
        .input-box {
            width: 100%;
            padding: 8px;
            margin-top: 5px;
            border-radius: 8px;
            border: 1px solid #ccc;
            font-size: 16px;
        }
        .btn {
            margin-top: 20px;
            padding: 10px 20px;
            font-size: 16px;
            border: none;
            border-radius: 10px;
            background-color: #4CAF50;
            color: white;
            cursor: pointer;
        }
        .btn:hover {
            background-color: #45a049;
        }
        .msg {
            margin-top: 15px;
            color: green;
            font-weight: bold;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="profile-card">
            <h2>User Profile</h2>

            <div class="form-group">
                <label>Full Name:</label>
                <asp:TextBox ID="txtFullname" runat="server" CssClass="input-box"></asp:TextBox>
            </div>

            <div class="form-group">
                <label>Email:</label>
                <asp:TextBox ID="txtEmail" runat="server" CssClass="input-box"></asp:TextBox>
            </div>

            <div class="form-group">
                <label>Phone Number:</label>
                <asp:TextBox ID="txtPhone" runat="server" CssClass="input-box"></asp:TextBox>
            </div>

            <asp:Button ID="btnUpdate" runat="server" Text="Update Profile" CssClass="btn" OnClick="btnUpdate_Click" />

            <asp:Label ID="lblMessage" runat="server" CssClass="msg"></asp:Label>
        </div>
</asp:Content>
