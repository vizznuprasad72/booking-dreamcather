<%@ Page Title="" Language="C#" MasterPageFile="~/customer.Master" AutoEventWireup="true" CodeBehind="cart.aspx.cs" Inherits="bookingproject.cart" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .cart-table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
            font-family: Arial, sans-serif;
        }
        .cart-table th {
            background: #000;
            color: #fff;
            text-align: left;
            padding: 12px;
        }
        .cart-table td {
            padding: 12px;
            border-bottom: 1px solid #eee;
            vertical-align: middle;
        }
        .cart-row:hover {
            background: #f9f9f9;
        }
        .cart-product {
            display: flex;
            align-items: center;
            gap: 15px;
        }
        .cart-product img {
            border-radius: 4px;
            border: 1px solid #ddd;
        }
        .cart-product-name {
            font-weight: bold;
            color: #333;
            text-decoration: none;
        }
        .cart-product-name:hover {
            color: #d33;
        }
        .btn-delete {
            background: transparent;
            border: none;
            color: red;
            font-size: 18px;
            cursor: pointer;
        }
        .coupon-box {
            margin-top: 20px;
            display: flex;
            gap: 10px;
        }
        .coupon-input {
            flex: 1;
            padding: 10px;
            border: 1px solid #ddd;
            border-radius: 4px;
        }
        .coupon-btn {
            background: #e74c3c;
            color: #fff;
            border: none;
            padding: 10px 20px;
            border-radius: 4px;
            cursor: pointer;
        }
        .coupon-btn:hover {
            background: #c0392b;
        }
        .update-btn {
            background: #ddd;
            color: #888;
            border: none;
            padding: 10px 20px;
            border-radius: 4px;
            cursor: not-allowed;
        }
        .cart-total-box {
            margin-top: 20px;
            padding: 15px;
            border: 1px solid #ddd;
            text-align: right;
            font-size: 18px;
            font-weight: bold;
            color: #333;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <asp:Repeater ID="Repeater1" runat="server" OnItemCommand="Repeater1_ItemCommand">
        <HeaderTemplate>
            <table class="cart-table">
                <thead>
                    <tr>
                        <th>Product</th>
                        <th>Price</th>
                        <th>Quantity</th>
                        <th>Subtotal</th>
                        <th></th>
                    </tr>
                </thead>
                <tbody>
        </HeaderTemplate>

        <ItemTemplate>
            <tr class="cart-row">
                <!-- Product -->
                <td>
                    <div class="cart-product">
                        <asp:Image ID="Image2" runat="server" Height="50px" Width="50px" 
                            ImageUrl='<%# "data:image/png;base64,"+Convert.ToBase64String((byte[])Eval("image"),0,((byte[])Eval("image")).Length) %>' />
                        <a class="cart-product-name"><%# Eval("pname") %></a>
                    </div>
                </td>

                <!-- Price -->
                <td>₹<%# Eval("price") %></td>

                <!-- Quantity -->
                <td><%# Eval("qty") %></td>

                <!-- Subtotal -->
                <td>₹<%# Eval("total") %></td>

                <!-- Action -->
                <td>
                    <asp:Button 
                        ID="btn_delete" 
                        OnClick="btn_delete_Click"
                        CommandName='<%# Eval("bitemid") %>'
                        runat="server"
                        Text="✕"
                        CssClass="btn-delete" />
                </td>
            </tr>
        </ItemTemplate>

        <FooterTemplate>
                </tbody>
            </table>
        </FooterTemplate>
    </asp:Repeater>

    <!-- Coupon Section -->

    <!-- Cart Total -->
    <div class="cart-total-box">
        Grand Total: ₹ <asp:Label ID="lblGrandTotal" runat="server" Text="0.00"></asp:Label>
    </div>
    <div style="width: 250px; border: 1px solid #ddd; padding: 15px; font-family: Arial, sans-serif; background-color: #f9f9f9;">
  <div style="margin-bottom: 10px;">
    <strong>Subtotal</strong>
    <span style="float: right;"><asp:Label ID="Label1" runat="server" Text="0.00"></asp:Label></span>

  </div>
  
  <div style="margin-bottom: 10px;">
    <strong>Shipping</strong>
    <div style="margin-left: 10px; font-size: 14px;">
      Free shipping<br>
      Shipping options will be updated during checkout.<br>
      <a href="#" style="color: #0073aa; text-decoration: underline;">Calculate shipping</a>
      <span style="font-size: 16px;"> 🚚</span>
    </div>
  </div>
  
  <hr style="border: none; border-top: 1px solid #ddd; margin: 10px 0;">

  <div style="font-weight: bold;">
    Total
    <span style="float: right;"><asp:Label ID="Label2" runat="server" Text="0.00"></asp:Label></span>
      
  </div>
</div>
      <asp:Button ID="Button1" runat="server" Text="proceed checkout" CssClass="coupon-btn" OnClick="Button1_Click" />


</asp:Content>
