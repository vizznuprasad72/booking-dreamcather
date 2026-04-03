<%@ Page Title="" Language="C#" MasterPageFile="~/admin.Master" AutoEventWireup="true" CodeBehind="adminfeedback.aspx.cs" Inherits="bookingproject.adminfeedback" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <title>Admin Feedback View</title>
    <style>
        .feedback-card {
            border: 1px solid #ccc;
            padding: 15px;
            margin-bottom: 10px;
            border-radius: 6px;
            background-color: #f9f9f9;
        }
        .feedback-header {
            font-weight: bold;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <body>
    <form id="form1" runat="server">
        <div>
            <h2>Feedback Received</h2>
            <asp:DataList ID="dlFeedback" runat="server" RepeatDirection="Vertical" RepeatLayout="Flow">
                <ItemTemplate>
                    <div class="feedback-card">
                        <div class="feedback-header">From: <%# Eval("fullname") %> (<%# Eval("email") %>)</div>
                        <div>Message: <%# Eval("feed") %></div>
                    </div>
                </ItemTemplate>
            </asp:DataList>
        </div>
    </form>
</body>
</asp:Content>
