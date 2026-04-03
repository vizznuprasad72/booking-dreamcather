<%@ Page Title="" Language="C#" MasterPageFile="~/customer.Master" AutoEventWireup="true" CodeBehind="bookinghistory.aspx.cs" Inherits="bookingproject.bookinghistory" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        /* Page Base */
        body {
            font-family: 'Segoe UI', sans-serif;
            background: #faf7f5;
            margin: 0;
            padding: 0;
        }

        /* Hero Section */
        .hero-banner {
            background: linear-gradient(rgba(0,0,0,0.6), rgba(0,0,0,0.6)),
                        url('/assets/images/order_banner.jpg') center/cover no-repeat;
            color: #fff;
            height: 220px;
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            text-align: center;
        }
        .hero-banner h1 {
            font-size: 36px;
            font-weight: bold;
            margin-bottom: 8px;
        }
        .hero-banner p {
            font-size: 18px;
            opacity: 0.9;
        }

        /* Booking Table Container */
        .booking-container {
            width: 95%;
            max-width: 1100px;
            margin: 40px auto;
            background: #fff;
            border-radius: 12px;
            box-shadow: 0 3px 10px rgba(0,0,0,0.1);
            padding: 20px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            overflow: hidden;
            border-radius: 10px;
        }

        th, td {
            padding: 14px 16px;
            text-align: center;
        }

        thead {
            background: #e63946;
            color: #fff;
        }

        th {
            font-size: 16px;
            font-weight: bold;
            text-transform: capitalize;
        }

        tbody tr {
            background: #fff;
            border-bottom: 1px solid #eee;
            transition: background 0.3s;
        }

        tbody tr:hover {
            background: #f9f3f3;
        }

        td {
            font-size: 15px;
            color: #444;
        }

        /* Product Image Styling */
        .booking-img {
            height: 120px;
            width: 150px;
            object-fit: contain; /* Show the full image clearly */
            background-color: #fff; /* clean background */
            border: 1px solid #ddd;
            border-radius: 8px;
            padding: 5px;
        }

        /* Cancel Button */
        .remove-btn {
            background: #e63946;
            color: white;
            border: none;
            padding: 8px 15px;
            border-radius: 6px;
            cursor: pointer;
            transition: 0.3s;
            font-weight: 500;
        }
        .remove-btn:hover {
            background: #b91c1c;
        }

        /* Responsive Design */
        @media (max-width: 768px) {
            th, td {
                padding: 10px;
                font-size: 14px;
            }
            .booking-img {
                height: 90px;
                width: 120px;
            }
        }
        @media (max-width: 500px) {
            .booking-container {
                padding: 10px;
            }
            table {
                font-size: 13px;
            }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <!-- Hero Banner -->
    <div class="hero-banner">
        <h1>Your Booking History</h1>
        <p>Track your past orders and manage your bookings 🧾</p>
    </div>

    <!-- Booking History Table -->
    <div class="booking-container">
        <asp:Repeater ID="Repeater1" runat="server">
            <HeaderTemplate>
                <table>
                    <thead>
                        <tr>
                            <th>Product Name</th>
                            <th>Category</th>
                            <th>Image</th>
                            <th>Quantity</th>
                            <th>Price</th>
                            <th>Total</th>
                            <th>Action</th>
                        </tr>
                    </thead>
                    <tbody>
            </HeaderTemplate>
            <ItemTemplate>
                <tr>
                    <td><%# Eval("pname") %></td>
                    <td><%# Eval("cid") %></td>
                    <td>
                        <asp:Image ID="Image2" runat="server" CssClass="booking-img"
                            ImageUrl='<%# "data:image/png;base64," + Convert.ToBase64String((byte[])Eval("image"), 0, ((byte[])Eval("image")).Length) %>' />
                    </td>
                    <td><%# Eval("qty") %></td>
                    <td>₹<%# Eval("price") %></td>
                    <td>₹<%# Eval("total") %></td>
                    <td>
                        <asp:Button ID="btn_delete" runat="server" OnClick="btn_delete_Click"
                            CommandName='<%# Eval("bitemid") %>' Text="Cancel" CssClass="remove-btn" />
                    </td>
                </tr>
            </ItemTemplate>
            <FooterTemplate>
                    </tbody>
                </table>
            </FooterTemplate>
        </asp:Repeater>
    </div>

</asp:Content>
