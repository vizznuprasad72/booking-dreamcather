<%@ Page Title="" Language="C#" MasterPageFile="~/customer.Master" AutoEventWireup="true" CodeBehind="menu.aspx.cs" Inherits="bookingproject.menu" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .hero {
            position: relative;
            background-color: black;
            height: 500px;
            display: flex;
            align-items: center;
            justify-content: center;
            margin-bottom: 30px;
        }

        .hero-content img {
            max-height: 400px;
            width: auto;
            border-radius: 10px;
        }

        .features {
            display: flex;
            justify-content: space-around;
            align-items: center;
            background: #f1f1f1;
            padding: 30px 20px;
            flex-wrap: wrap;
            margin-bottom: 30px;
        }

        .feature {
            text-align: center;
            flex: 1 1 200px;
            margin: 10px;
        }

        .feature-icon {
            font-size: 30px;
            margin-bottom: 10px;
        }

        .feature-title {
            font-weight: bold;
            margin-bottom: 5px;
        }

        .feature-text {
            color: #666;
        }

        .datalist-container {
    display: flex;
    flex-wrap: wrap;
    gap: 20px;
    justify-content: flex-start;
    margin: 20px;
}

.category-box {
    display: block; /* needed for HyperLink */
    border-radius: 10px;
    overflow: hidden;
    width: 260px;
    background-color: #fff;
    box-shadow: 0 2px 8px rgba(0,0,0,0.1);
    text-decoration: none;
    color: inherit;
    transition: transform 0.3s ease, box-shadow 0.3s ease;
}

.category-box:hover {
    transform: translateY(-5px);
    box-shadow: 0 6px 15px rgba(0,0,0,0.2);
}

.category-image {
    width: 100%;
    height: 280px;
    object-fit: cover;
}

.category-name {
    padding: 12px;
    font-weight: 600;
    font-size: 18px;
    text-align: center;
    background: #fff;
}
    </style>

    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet" />
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <!-- HERO SECTION -->
    <div class="hero">
        <div class="hero-content">
            <img src="dream catcher images/imagedesign.jpg" alt="Dreamcatcher with Quote" />
        </div>
    </div>

    <!-- FEATURES SECTION -->
    <div class="features">
        <div class="feature">
            <div class="feature-icon"><i class="fas fa-bus"></i></div>
            <div class="feature-title">Free Delivery</div>
            <div class="feature-text">All over India</div>
        </div>
        <div class="feature">
            <div class="feature-icon"><i class="fas fa-lock"></i></div>
            <div class="feature-title">Secure Payment</div>
            <div class="feature-text">100% secure payment</div>
        </div>
        <div class="feature">
            <div class="feature-icon"><i class="fas fa-diamond"></i></div>
            <div class="feature-title">Join Risk Free</div>
            <div class="feature-text">Hassle free return policy</div>
        </div>
        <div class="feature">
            <div class="feature-icon"><i class="fas fa-check"></i></div>
            <div class="feature-title">Contact Delivery</div>
            <div class="feature-text">We always value your safety</div>
        </div>
    </div>

    <!-- DATALIST SECTION -->
    <div class="datalist-container">
    <asp:DataList ID="DataList1" runat="server" RepeatDirection="Horizontal" RepeatColumns="4">
        <ItemTemplate>
            <asp:HyperLink ID="CategoryLink" runat="server"
                NavigateUrl='<%# "product2.aspx?cid=" + Eval("cid") %>'
                CssClass="category-box">

                <asp:Image ID="Image1" runat="server" CssClass="category-image"
                    ImageUrl='<%# "data:image/png;base64," + Convert.ToBase64String((byte[])Eval("cimage")) %>' />

                <div class="category-name">
                    <%# Eval("cname") %>
                </div>
            </asp:HyperLink>
        </ItemTemplate>
    </asp:DataList>
</div>

</asp:Content>
