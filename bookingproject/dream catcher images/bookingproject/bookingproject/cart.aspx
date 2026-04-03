<%@ Page Title="" Language="C#" MasterPageFile="~/customer.Master" AutoEventWireup="true" CodeBehind="cart.aspx.cs" Inherits="bookingproject.cart" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .auto-style1 {
            width: 100%;
        }
        .auto-style2 {
            width: 834px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <table class="auto-style1">
        <tr>
            <td class="auto-style2">
               <asp:Repeater ID="Repeater1" runat="server" >
            <HeaderTemplate>
                <table class="table table-bordered cart-table table-striped">
                    <thead class="table-dark">
                        <tr>
                             <th>PRODUCTIMAGE</th>
                            <th>ITEMID</th>
                            <th>BOOKINGID</th>
                            <th>DREAMCATCHERNAME</th>
                            <th>PRICE($)</th>
                            <th>QUANTITY</th>
                            <th>TOTAL ($)</th>
                            <th>DATE</th>
                            <th>ACTION</th>
                        </tr>
                    </thead>
                    <tbody>
            </HeaderTemplate>

            <ItemTemplate>
                <tr class="cart-row">
                    <td><asp:Image ID="Image2" runat="server" Height="70px" ImageUrl='<%# "data:image/png;base64,"+Convert.ToBase64String((byte[])Eval("image"),0,((byte[])Eval("image")).Length) %>' Width="124px" /></td>
                    
                    <td><%# Eval("bid") %></td>
                    <td><%# Eval("pid") %></td>
                    <td><%# Eval("pname") %></td>
                    <td><%# Eval("price") %></td>
                    <td><%# Eval("qty") %></td>
                    <td><%# Eval("total") %></td>
                    <td><%# Eval("bdate") %></td>
                    <td>
                        <asp:Button 
                             ID="btn_delete" OnClick="btn_delete_Click"
                            CommandName='<%# Eval("bid") %>'
                            runat="server"
                            Text="Delete"
                            CssClass="btn btn-outline-danger btn-delete"
                            Width="90px" Height="40px" />
                    </td>
                </tr>
            </ItemTemplate>

            <FooterTemplate>
                    </tbody>
                </table>
            </FooterTemplate>
        </asp:Repeater>                      
            </td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style2">&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style2">&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style2">&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style2">&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style2">&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
    </table>
</asp:Content>
