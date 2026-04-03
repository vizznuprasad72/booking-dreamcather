<%@ Page Title="" Language="C#" MasterPageFile="~/admin.Master" AutoEventWireup="true" CodeBehind="customerdetails.aspx.cs" Inherits="bookingproject.customerdetails" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
     <h2>Customer Details</h2>
    <form runat="server">
    <asp:GridView ID="GridViewCustomers" runat="server" AutoGenerateColumns="false" 
        CssClass="table table-bordered" GridLines="None">
        <Columns>
            <asp:BoundField DataField="userid" HeaderText="User ID" />
            <asp:BoundField DataField="fullname" HeaderText="Full Name" />
            <asp:BoundField DataField="email" HeaderText="Email" />
            <asp:BoundField DataField="phoneno" HeaderText="Phone No" />
        </Columns>
    </asp:GridView>
        </form>
</asp:Content>
