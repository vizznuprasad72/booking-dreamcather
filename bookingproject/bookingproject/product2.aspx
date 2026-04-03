<%@ Page Title="" Language="C#" MasterPageFile="~/customer.Master" AutoEventWireup="true" CodeBehind="product2.aspx.cs" Inherits="bookingproject.product2" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        /* Page Styling */
        body {
            font-family: 'Segoe UI', sans-serif;
            background: #faf7f5;
        }
        .hero-banner {
            background: linear-gradient(rgba(0,0,0,0.5), rgba(0,0,0,0.5)), 
                        url('/assets/images/OIP_1.webp') center/cover no-repeat;
            height: 280px;
            color: #fff;
            text-align: center;
            display: flex;
            align-items: center;
            justify-content: center;
            flex-direction: column;
        }
        .hero-banner h1 {
            font-size: 42px;
            font-weight: bold;
            margin: 0;
            animation: fadeInDown 1s ease-in-out;
        }
        .hero-banner p {
            font-size: 18px;
            margin-top: 10px;
            animation: fadeInUp 1.2s ease-in-out;
        }
        @keyframes fadeInDown {
            from {opacity:0; transform: translateY(-30px);}
            to {opacity:1; transform: translateY(0);}
        }
        @keyframes fadeInUp {
            from {opacity:0; transform: translateY(30px);}
            to {opacity:1; transform: translateY(0);}
        }

        /* Section */
        .section-title {
            text-align: center;
            margin: 40px 0 20px;
            font-size: 28px;
            font-weight: bold;
            color: #444;
            position: relative;
        }
        .section-title:after {
            content: '';
            display: block;
            width: 80px;
            height: 3px;
            background: #ff4444;
            margin: 10px auto 0;
            border-radius: 2px;
        }

        /* Product List Centered */
        .product-list {
            display: flex;
            flex-wrap: wrap;
            justify-content: center;
            gap: 50px; /* Increased space between products */
            padding: 0 40px;
        }

        /* Product Card */
        .product-card {
            width: 250px;
            border: 1px solid #eee;
            border-radius: 12px;
            overflow: hidden;
            background: #fff;
            box-shadow: 0 3px 8px rgba(0,0,0,0.1);
            text-align: center;
            transition: transform 0.3s, box-shadow 0.3s;
            padding-bottom: 15px;
        }
        .product-card:hover {
            transform: translateY(-6px);
            box-shadow: 0 6px 18px rgba(0,0,0,0.2);
        }
        .product-img {
            width: 100%;
            height: 260px; /* Larger product image for better visibility */
            object-fit: cover;
        }
        .product-name {
            font-size: 18px;
            font-weight: bold;
            margin: 10px 0;
            color: #333;
        }
        .actual-price {
            text-decoration: line-through;
            color: #888;
            margin-right: 5px;
        }
        .discount-price {
            color: #e63946;
            font-weight: bold;
        }
        .select-btn {
            display: inline-block;
            background: #e63946;
            color: #fff;
            padding: 10px 18px;
            border: none;
            border-radius: 8px;
            margin-top: 15px;
            cursor: pointer;
            text-decoration: none;
            font-size: 15px;
            transition: background 0.3s;
        }
        .select-btn:hover {
            background: #b91c1c;
        }

        /* Intro Section */
        .intro {
            max-width: 900px;
            margin: 30px auto;
            text-align: center;
            font-size: 18px;
            color: #555;
        }
        .highlight {
            color: #e63946;
            font-weight: bold;
        }

        /* Responsive Design */
        @media (max-width: 992px) {
            .product-card {
                width: 220px;
            }
        }
        @media (max-width: 768px) {
            .product-card {
                width: 45%;
            }
        }
        @media (max-width: 480px) {
            .product-card {
                width: 90%;
            }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <!-- Hero Banner -->
    <div class="hero-banner">
        <h1>Welcome to DreamCatcher World</h1>
        <p>Handcrafted with love to bring you peace, dreams, and beauty ✨</p>
    </div>

    <!-- Intro Section -->
    <div class="intro">
        Discover our exclusive collection of <span class="highlight">handmade dreamcatchers</span>, 
        crafted with feathers, beads, and threads to protect your sleep and add elegance to your home.  
        Explore categories from <span class="highlight">wall hangings</span> to <span class="highlight">car hangings</span> 
        and bring positive vibes into your life.
    </div>

    <!-- Product Section -->
    <h2 class="section-title">Our Collections</h2>
    <div class="product-list">
        <asp:DataList ID="DataList1" runat="server" RepeatDirection="Horizontal" RepeatColumns="4" OnItemDataBound="DataList1_ItemDataBound">
            <ItemTemplate>
                <div class="product-card">
                    <asp:HyperLink runat="server" NavigateUrl='<%# "view.aspx?pid=" + Eval("pid") %>'>
                        <asp:Image ID="Image1" runat="server" CssClass="product-img"
                            ImageUrl='<%# "data:image/png;base64,"+Convert.ToBase64String((byte[])Eval("image"),0,((byte[])Eval("image")).Length) %>' />
                    </asp:HyperLink>
                    <div class="product-name">
                        <%# Eval("pname") %>
                    </div>
                    <div>
                        <asp:Label ID="lblActualPrice" runat="server" CssClass="actual-price"></asp:Label>
                        <asp:Label ID="lblDiscountPrice" runat="server" CssClass="discount-price"></asp:Label>
                    </div>
                    <asp:HyperLink ID="lnkSelect" runat="server" CssClass="select-btn"
                        NavigateUrl='<%# "view.aspx?pid=" + Eval("pid") %>'>+ Select Options</asp:HyperLink>
                </div>
            </ItemTemplate>
        </asp:DataList>
    </div>

    <!-- Hardcoded Featured Section -->
    <h2 class="section-title">Why Choose Us?</h2>
    <div class="intro">
        🌙 100% Handmade with love <br />
        🌿 Eco-friendly materials <br />
        ✨ Unique designs for every taste <br />
        🚚 Fast & Safe Delivery across India
    </div>

</asp:Content>
