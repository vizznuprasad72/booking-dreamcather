<%@ Page Title="" Language="C#" MasterPageFile="~/admin.Master" AutoEventWireup="true" CodeBehind="admin.aspx.cs" Inherits="bookingproject.admin1" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
    .auto-style1 {
        width: 100%;
    }
    .auto-style2 {
        width: 484px;
    }
    .auto-style3 {
        width: 484px;
        height: 26px;
    }
    .auto-style4 {
        height: 26px;
    }
</style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <table class="auto-style1">
    <tr>
        <td class="auto-style2">adname</td>
        <td>
            <asp:TextBox ID="txtadname" runat="server"></asp:TextBox>
        </td>
    </tr>
    <tr>
        <td class="auto-style2">&nbsp;</td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td class="auto-style2">ademail</td>
        <td>
            <asp:TextBox ID="txtademail" runat="server"></asp:TextBox>
        </td>
    </tr>
    <tr>
        <td class="auto-style3"></td>
        <td class="auto-style4"></td>
    </tr>
    <tr>
        <td class="auto-style2">adpassword</td>
        <td>
            <asp:TextBox ID="txtadpassword" runat="server"></asp:TextBox>
        </td>
    </tr>
    <tr>
        <td class="auto-style2">
            <asp:Button ID="btninsert" runat="server" OnClick="btninsert_Click" Text="insert" />
        </td>
        <td>&nbsp;</td>
    </tr>
</table>
</asp:Content>
