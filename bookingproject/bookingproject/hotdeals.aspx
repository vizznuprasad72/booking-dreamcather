<%@ Page Title="" Language="C#" MasterPageFile="~/customer.Master" AutoEventWireup="true" CodeBehind="hotdeals.aspx.cs" Inherits="bookingproject.hot_deals" EnableEventValidation="false" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        /* Page Styling */
        body {
            font-family: 'Segoe UI', Arial, sans-serif;
            background-color: #f4f4f4;
            margin: 0;
            padding: 30px;
        }

        h2 {
            text-align: center;
            font-size: 26px;
            font-weight: 600;
            color: #333;
            margin-bottom: 30px;
            letter-spacing: 1px;
        }

        /* Product Grid */
        .product-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 25px;
            max-width: 1200px;
            margin: 0 auto;
        }

        /* Product Card */
        .product-card {
            background: #fff;
            border-radius: 12px;
            overflow: hidden;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
            text-align: center;
            transition: all 0.3s ease;
            position: relative;
            padding-bottom: 20px;
        }

        .product-card:hover {
            transform: translateY(-6px);
            box-shadow: 0 8px 20px rgba(0,0,0,0.15);
        }

        /* Image Wrapper */
        .image-container {
            width: 100%;
            height: 280px;
            overflow: hidden;
            background-color: #fff;
            display: flex;
            align-items: center;
            justify-content: center;
            border-bottom: 1px solid #eee;
        }

        /* Product Image */
        .product-card img {
            width: 100%;
            height: 100%;
            object-fit: contain; /* Show full image clearly */
            background-color: #fff;
            transition: transform 0.4s ease;
            padding: 10px;
        }

        .product-card:hover img {
            transform: scale(1.03);
        }

        /* Sale Badge */
        .badge-sale {
            position: absolute;
            top: 12px;
            left: 12px;
            background: linear-gradient(135deg, #ff4d4d, #ff0000);
            color: white;
            padding: 6px 10px;
            font-size: 13px;
            font-weight: 600;
            border-radius: 4px;
            box-shadow: 0 2px 5px rgba(0,0,0,0.2);
        }

        /* Product Info */
        .product-name {
            font-size: 17px;
            font-weight: 600;
            color: #222;
            margin-top: 15px;
        }

        .product-price {
            font-size: 15px;
            color: #555;
            margin-top: 8px;
            margin-bottom: 10px;
        }

        .product-price span {
            color: #d32f2f;
            font-weight: 700;
            font-size: 16px;
        }

        /* Button Styling */
        .product-card input[type="submit"],
        .product-card button {
            background: linear-gradient(135deg, #007bff, #0056d2);
            border: none;
            color: #fff;
            padding: 10px 18px;
            border-radius: 6px;
            font-size: 14px;
            font-weight: 600;
            cursor: pointer;
            transition: background 0.3s ease;
        }

        .product-card input[type="submit"]:hover {
            background: linear-gradient(135deg, #0056d2, #003da6);
        }

        /* Responsive Design */
        @media (max-width: 768px) {
            .image-container {
                height: 220px;
            }
        }

        @media (max-width: 480px) {
            .image-container {
                height: 180px;
            }
            .product-name {
                font-size: 15px;
            }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <h2>🔥 Hot Deals</h2>

    <div class="product-grid">
        <asp:Repeater ID="rptProducts" runat="server">
            <ItemTemplate>
                <div class="product-card">
                    <div class="badge-sale">Sale!</div>

                    <div class="image-container">
                        <asp:Image ID="Image2" runat="server"
                            ImageUrl='<%# "data:image/png;base64," + Convert.ToBase64String((byte[])Eval("image"), 0, ((byte[])Eval("image")).Length) %>'
                            AlternateText="Product Image" />
                    </div>

                    <div class="product-name"><%# Eval("pname") %></div>
                    <div class="product-price">
                        <span>₹<%# Eval("price") %></span>
                    </div>

                    <asp:Button runat="server" ID="lnhotdeal" CommandName='<%# Eval("pid") %>' Text="View Item" CssClass="btn-view" OnClick="lnhotdeal_Click" />
                </div>
            </ItemTemplate>
        </asp:Repeater>
    </div>

</asp:Content>
