<%@ Page Title="" Language="C#" MasterPageFile="~/customer.Master" AutoEventWireup="true" CodeBehind="customerreport.aspx.cs" Inherits="bookingproject.customer_report" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #ffe5e5, #f9f9f9);
            color: #333;
            padding: 40px;
            margin: 0;
        }

        table.w-100 {
            max-width: 800px;
            margin: 40px auto;
            background: #fff;
            border-radius: 20px;
            padding: 30px 40px;
            box-shadow: 0 10px 20px rgba(255, 77, 77, 0.15);
            border: 2px solid rgba(255, 77, 77, 0.1);
            text-align: left;
        }

        /* Heading */
        h2 {
            color: #d32f2f;
            font-weight: 700;
            font-size: 26px;
            margin: 0;
            text-align: center;
            letter-spacing: 0.5px;
        }

        /* Label Styling */
        .label-category {
            font-weight: 700;
            color: #d32f2f; /* Red color */
            font-size: 16px;
            margin-right: 12px;
            vertical-align: middle;
            display: inline-block;
            min-width: 130px;
        }

        /* DropDownList Styling */
        .from-control {
            padding: 10px 15px;
            font-size: 16px;
            border-radius: 12px;
            border: 1.5px solid #aaa;
            outline: none;
            min-width: 240px;
            text-align: center;
            margin-left: 10px;
            transition: all 0.3s ease;
            cursor: pointer;
        }

        .from-control:focus {
            border-color: #e53935;
            box-shadow: 0 0 10px rgba(229, 57, 53, 0.3);
        }

        /* Button Styling */
        .aspNet-Button {
            background: linear-gradient(to right, #f44336, #d32f2f);
            color: white;
            border: none;
            padding: 12px 28px;
            border-radius: 15px;
            font-weight: 700;
            font-size: 16px;
            cursor: pointer;
            margin-top: 20px;
            transition: all 0.3s ease-in-out;
        }

        .aspNet-Button:hover {
            background: linear-gradient(to right, #d32f2f, #b71c1c);
            transform: scale(1.05);
        }

        /* Table Styling */
        .product-table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 30px;
            background-color: #fff;
            box-shadow: 0 2px 15px rgba(0,0,0,0.05);
            border-radius: 12px;
            overflow: hidden;
            animation: fadeIn 0.6s ease-in-out;
        }

        .product-table th, .product-table td {
            padding: 14px 16px;
            text-align: center;
            border-bottom: 1px solid #e0e0e0;
        }

        .product-table th {
            background-color: #d32f2f; /* Red header */
            color: white;
            position: sticky;
            top: 0;
            font-weight: 700;
        }

        .product-table tbody tr:nth-child(even) {
            background-color: #fff0f0;
        }

        .product-table tbody tr:hover {
            background-color: #ffe5e5;
            transition: background-color 0.3s ease;
        }

        /* Animation */
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(15px); }
            to { opacity: 1; transform: translateY(0); }
        }

        /* Utility */
        .auto-style1 {
            height: 20px;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <table class="w-100">
        <tr>
            <td style="padding-bottom: 20px; text-align: center;">
                <h2>📅 Category Wise Booking Report</h2>
            </td>
        </tr>
        <tr>
            <td>
                <span class="label-category">Category name :</span>
                <asp:DropDownList ID="DropDownList1" runat="server" CssClass="from-control"></asp:DropDownList>
            </td>
        </tr>
        <tr>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td style="text-align:center;">
                <asp:Button ID="Button1" runat="server" OnClick="Button1_Click" Text="Submit" CssClass="aspNet-Button" />
            </td>
        </tr>
        <tr>
            <td class="auto-style1">
                <asp:Repeater ID="Repeater1" runat="server">
                    <HeaderTemplate>
                        <table class="product-table">
                            <thead>
                                <tr>
                                    <th>Product ID</th>
                                    <th>Product Name</th>
                                    <th>Stock</th>
                                    <th>Price</th>
                                    <th>Total Price</th>
                                </tr>
                            </thead>
                            <tbody>
                    </HeaderTemplate>
                    <ItemTemplate>
                        <tr>
                            <td><%# Eval("pid") %></td>
                            <td><%# Eval("pname") %></td>
                            <td><%# Eval("qty") %></td>
                            <td>₹<%# Eval("price") %></td>
                            <td>₹<%# Eval("total") %></td>
                        </tr>
                    </ItemTemplate>
                    <FooterTemplate>
                            </tbody>
                        </table>
                    </FooterTemplate>
                </asp:Repeater>
            </td>
        </tr>
        <tr>
            <td>&nbsp;</td>
        </tr>
    </table>
</asp:Content>
