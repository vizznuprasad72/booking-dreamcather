<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="OrderConfirmed.aspx.cs" Inherits="bookingproject.OrderConfirmed" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Order Confirmation</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f9f9f9;
            margin: 0;
            padding: 0;
        }
        .container {
            max-width: 900px;
            margin: 40px auto;
            background: #fff;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
        }
        .success-message {
            text-align: center;
            color: green;
            font-size: 26px;
            font-weight: bold;
            margin-bottom: 20px;
        }
        h2 {
            margin-top: 30px;
            border-bottom: 2px solid #eee;
            padding-bottom: 10px;
            color: #444;
        }
        .details {
            margin: 10px 0;
            font-size: 15px;
        }
        .details span {
            display: inline-block;
            min-width: 120px;
            font-weight: bold;
            color: #555;
        }
        .gridview {
            margin-top: 15px;
            width: 100%;
            border-collapse: collapse;
        }
        .gridview th, .gridview td {
            padding: 12px;
            text-align: center;
            border: 1px solid #ddd;
        }
        .gridview th {
            background: #4CAF50;
            color: white;
        }
        .gridview tr:nth-child(even) {
            background: #f9f9f9;
        }
        .total-box {
            margin-top: 20px;
            text-align: right;
            font-size: 18px;
            font-weight: bold;
            color: #222;
        }
        /* Beautiful Button */
        .btn-menu {
            display: inline-block;
            margin-top: 30px;
            padding: 12px 25px;
            font-size: 16px;
            font-weight: bold;
            color: #fff;
            background: linear-gradient(135deg, #4CAF50, #2E7D32);
            border: none;
            border-radius: 30px;
            cursor: pointer;
            text-decoration: none;
            transition: all 0.3s ease;
            box-shadow: 0 4px 10px rgba(0,0,0,0.15);
        }
        .btn-menu:hover {
            background: linear-gradient(135deg, #43A047, #1B5E20);
            transform: translateY(-2px);
            box-shadow: 0 6px 15px rgba(0,0,0,0.2);
        }
        .btn-container {
            text-align: center;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            
            <div class="success-message">✔ Order Confirmed!</div>

            <!-- Booking Details -->
            <h2>Booking Details</h2>
            <div class="details"><span>Booking ID:</span> <asp:Label ID="lblBookingID" runat="server" /></div>
            <div class="details"><span>Date:</span> <asp:Label ID="lblDate" runat="server" /></div>
            <div class="details"><span>Status:</span> <asp:Label ID="lblStatus" runat="server" /></div>
            <div class="details"><span>Total:</span> ₹<asp:Label ID="lblTotal" runat="server" /></div>

            <!-- Customer Details -->
            <h2>Customer Details</h2>
            <div class="details"><span>Apartment:</span> <asp:Label ID="lblApartment" runat="server" /></div>
            <div class="details"><span>Town:</span> <asp:Label ID="lblTown" runat="server" /></div>
            <div class="details"><span>State:</span> <asp:Label ID="lblState" runat="server" /></div>
            <div class="details"><span>PIN:</span> <asp:Label ID="lblPin" runat="server" /></div>
            <div class="details"><span>Phone:</span> <asp:Label ID="lblPhone" runat="server" /></div>
            <div class="details"><span>Email:</span> <asp:Label ID="lblEmail" runat="server" /></div>

            <!-- Ordered Items -->
            <h2>Ordered Items</h2>
            <asp:GridView ID="gvItems" runat="server" AutoGenerateColumns="False" CssClass="gridview">
                <Columns>
                    <asp:BoundField DataField="pname" HeaderText="Product Name" />
                    <asp:BoundField DataField="qty" HeaderText="Quantity" />
                    <asp:BoundField DataField="price" HeaderText="Price (₹)" />
                    <asp:BoundField DataField="total" HeaderText="Total (₹)" />
                </Columns>
            </asp:GridView>

            <!-- Redirect Button -->
            <div class="btn-container">
                <asp:Button ID="btnMenu" runat="server" Text="Go to Menu" CssClass="btn-menu" PostBackUrl="~/menu.aspx" />
            </div>

        </div>
    </form>
</body>
</html>
