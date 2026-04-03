<%@ Page Title="" Language="C#" MasterPageFile="~/customer.Master" AutoEventWireup="true" CodeBehind="view.aspx.cs" Inherits="bookingproject.view" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .product-container {
            display: flex;
            gap: 40px;
            align-items: flex-start;
            margin: 20px;
        }
        .product-left {
            position: relative;
            flex: 1;
        }
        .product-left img {
            width: 100%;
            max-width: 400px;
            border: 1px solid #ddd;
            border-radius: 6px;
        }
        .sale-badge {
            position: absolute;
            top: 10px;
            left: 10px;
            background: red;
            color: #fff;
            font-size: 14px;
            font-weight: bold;
            padding: 5px 10px;
            border-radius: 3px;
        }
        .product-right {
            flex: 2;
        }
        .product-title {
            font-size: 24px;
            font-weight: bold;
            margin-bottom: 10px;
        }
        .old-price {
            text-decoration: line-through;
            color: #888;
            margin-right: 10px;
        }
        .new-price {
            color: red;
            font-weight: bold;
            font-size: 20px;
        }
        .book-btn {
            display: inline-block;
            background: #555;
            color: #fff;
            padding: 10px 20px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            margin-top: 15px;
        }
        .book-btn:hover {
            background: #000;
        }
        .product-details {
            margin-top: 15px;
            font-size: 14px;
            color: #444;
        }
        .quantity-box {
            margin-top: 10px;
            padding: 6px;
            width: 80px;
            border: 1px solid #ccc;
            border-radius: 4px;
        }
        
    .product-card {
        background: #fff;
        border-radius: 12px;
        box-shadow: 0 4px 12px rgba(0,0,0,0.1);
        padding: 15px;
        margin: 15px;
        text-align: center;
        transition: transform 0.3s ease, box-shadow 0.3s ease;
    }

    .product-card:hover {
        transform: translateY(-8px);
        box-shadow: 0 8px 20px rgba(0,0,0,0.15);
    }

    .product-img {
        width: 100%;
        height: 220px;
        object-fit: cover;
        border-radius: 10px;
        transition: transform 0.3s ease;
    }

    .product-card:hover .product-img {
        transform: scale(1.05);
    }

    .product-name {
        font-size: 16px;
        font-weight: 600;
        color: #333;
        margin: 12px 0 6px;
        min-height: 40px;
    }

    .actual-price {
        text-decoration: line-through;
        color: #888;
        margin-right: 10px;
        font-size: 14px;
    }

    .discount-price {
        color: #e63946;
        font-weight: bold;
        font-size: 16px;
    }

    .select-btn {
        display: inline-block;
        margin-top: 12px;
        padding: 10px 18px;
        background: linear-gradient(135deg, #ff7b54, #ff416c);
        color: #fff;
        text-decoration: none;
        border-radius: 8px;
        font-size: 14px;
        font-weight: 500;
        transition: background 0.3s ease, transform 0.3s ease;
    }

    .select-btn:hover {
        background: linear-gradient(135deg, #ff416c, #ff7b54);
        transform: scale(1.05);
    }

    /* Force 4 in one row with spacing */
    #DataList1 {
        display: flex;
        flex-wrap: wrap;
        justify-content: center;
    }

    #DataList1 .product-card {
        flex: 0 0 22%;
    }

    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="product-container">
        <!-- Left Section: Image + Badge -->
        <div class="product-left">
            <div class="sale-badge">Sale!</div>
            <asp:Image ID="Image1" runat="server" />
        </div>

        <!-- Right Section: Info -->
        <div class="product-right">
            <div class="product-title">
                <asp:Label ID="LabelPName" runat="server"></asp:Label>
                <asp:HiddenField ID="HiddenPName" runat="server" />
            </div>

            <div>
                <span class="old-price">₹1,499.00</span>
                <span class="new-price">
                    <asp:Label ID="LabelPrice" runat="server"></asp:Label>
                </span>
            </div>

            <div>
                <asp:HiddenField ID="HiddenPrice" runat="server" />
                <asp:LinkButton ID="LinkButton1" runat="server" CssClass="book-btn" OnClick="LinkButton1_Click">Add To Cart</asp:LinkButton>
            </div>

            <div class="product-details">
                <b>Category:</b> <asp:Label ID="LabelCName" runat="server"></asp:Label>
            </div>

            <div>
                <asp:TextBox ID="TextBoxQuantity" runat="server" TextMode="Number" CssClass="quantity-box" OnTextChanged="TextBoxQuantity_TextChanged" AutoPostBack="true"></asp:TextBox>
                
                
            </div>
            <asp:Label ID="Label1" runat="server" Text=""></asp:Label>

            <div class="product-details">
                <asp:Label ID="LabelDescription" runat="server"></asp:Label>
            </div>
        </div>
    </div>
    <div>
        <h2>other products you like</h2>
    </div>
    <asp:DataList ID="DataList1" runat="server" RepeatDirection="Horizontal" RepeatColumns="4" DataSourceID="SqlDataSource1">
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
    <asp:SqlDataSource runat="server" ID="SqlDataSource1" ConnectionString='<%$ ConnectionStrings:bookigConnectionString %>' SelectCommand="SELECT TOP 5 *
FROM Product;"></asp:SqlDataSource>
</asp:Content>
