<%@ Page Title="" Language="C#" MasterPageFile="~/customer.Master" AutoEventWireup="true" CodeBehind="view.aspx.cs" Inherits="bookingproject.view" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .auto-style1 {
            width: 100%;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <table class="auto-style1">
        <tr>
            <td>
                <asp:Image ID="Image1" runat="server" Height="69px" Width="91px" />
            </td>
        </tr>
        <tr>
            <td>
                <asp:Label ID="LabelPName" runat="server"></asp:Label>
                <asp:HiddenField ID="HiddenPName" runat="server" />
            </td>
        </tr>
        <tr>
            <td>
                <asp:Label ID="LabelPrice" runat="server"></asp:Label>
            </td>
        </tr>
        <tr>
            <td>
                <asp:HiddenField ID="HiddenPrice" runat="server" />
                <asp:LinkButton ID="LinkButton1" runat="server" OnClick="LinkButton1_Click">Book</asp:LinkButton>
            </td>
        </tr>
        <tr>
            <td>
                <asp:Label ID="LabelCName" runat="server"></asp:Label>
            </td>
        </tr>
        <tr>
            <td>
                <asp:TextBox ID="TextBoxQuantity" runat="server" TextMode="Number"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td>
                <asp:Label ID="LabelDescription" runat="server"></asp:Label>
            </td>
        </tr>
    </table>
</asp:Content>
