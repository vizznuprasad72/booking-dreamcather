<%@ Page Title="" Language="C#" MasterPageFile="~/customer.Master" AutoEventWireup="true" CodeBehind="menu.aspx.cs" Inherits="bookingproject.menu" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
        }

        body {
            font-family: "Poppins", sans-serif;
            background: #f9fafb;
            color: #1f2937;
            line-height: 1.6;
        }

        /* ===== HERO CAROUSEL ===== */
        .carousel {
            position: relative;
            max-width: 100%;
            height: 500px;
            background-color: #000;
            display: flex;
            align-items: center;
            justify-content: center;
            overflow: hidden;
        }

        .carousel-container {
            display: flex;
            transition: transform 0.5s ease-in-out;
            height: 100%;
        }

        .carousel-slide {
            min-width: 100%;
            display: none;
            justify-content: center;
            align-items: center;
            height: 100%;
        }

        .carousel-slide.active {
            display: flex;
        }

        .carousel-slide img {
            max-height: 90%;
            object-fit: contain;
            transition: transform 0.5s ease;
        }

        .carousel-btn {
            position: absolute;
            top: 50%;
            transform: translateY(-50%);
            background-color: #fff;
            border: none;
            color: #000;
            font-size: 24px;
            cursor: pointer;
            border-radius: 50%;
            padding: 12px;
            z-index: 10;
            opacity: 0.8;
            transition: background 0.3s;
        }

        .carousel-btn:hover {
            background-color: #ccc;
        }

        .carousel-btn.prev {
            left: 20px;
        }

        .carousel-btn.next {
            right: 20px;
        }

        .carousel-dots {
            position: absolute;
            bottom: 20px;
            left: 50%;
            transform: translateX(-50%);
            display: flex;
            gap: 8px;
        }

        .carousel-dots .dot {
            width: 12px;
            height: 12px;
            border-radius: 50%;
            background-color: #fff;
            opacity: 0.5;
            cursor: pointer;
            transition: opacity 0.3s;
        }

        .carousel-dots .dot.active {
            opacity: 1;
            background-color: #f00;
        }

        /* ===== REST OF YOUR PAGE ===== */
        .features {
            display: flex;
            justify-content: space-around;
            flex-wrap: wrap;
            padding: 50px 20px;
            background: #fff;
            border-bottom: 1px solid #eee;
        }

        .feature {
            flex: 1 1 200px;
            margin: 15px;
            text-align: center;
            transition: transform 0.3s ease;
        }

        .feature:hover {
            transform: translateY(-8px);
        }

        .feature-icon {
            font-size: 38px;
            color: #ef4444;
            margin-bottom: 12px;
        }

        .feature-title {
            font-size: 18px;
            font-weight: 600;
            margin-bottom: 6px;
        }

        .feature-text {
            font-size: 14px;
            color: #6b7280;
        }

        h5.section-title {
            text-align: center;
            font-size: 32px;
            margin: 50px 0 20px;
            font-weight: 700;
            color: #111827;
            position: relative;
        }

        h5.section-title::after {
            content: "";
            width: 60px;
            height: 4px;
            background: #ef4444;
            display: block;
            margin: 10px auto 0;
            border-radius: 2px;
        }

        .datalist-container {
            display: flex;
            flex-wrap: wrap;
            gap: 24px;
            justify-content: center;
            margin: 30px auto;
            max-width: 1200px;
        }

        .category-box {
            display: block;
            border-radius: 14px;
            overflow: hidden;
            width: 260px;
            background-color: #fff;
            box-shadow: 0 4px 14px rgba(0, 0, 0, 0.1);
            text-decoration: none;
            color: inherit;
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }

        .category-box:hover {
            transform: translateY(-6px);
            box-shadow: 0 12px 24px rgba(0, 0, 0, 0.2);
        }

        .category-image {
            width: 100%;
            height: 280px;
            object-fit: cover;
        }

        .category-name {
            padding: 14px;
            font-weight: 600;
            font-size: 18px;
            text-align: center;
            background: #fff;
        }

        .wrap {
            max-width: 1200px;
            margin: 0 auto;
            padding: 80px 20px;
        }

        .sec-head {
            text-align: center;
            margin-bottom: 50px;
        }

        .sec-kicker {
            color: #ef4444;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 1px;
            font-size: 0.85rem;
        }

        .sec-title {
            font-size: 2rem;
            font-weight: 700;
            margin-top: 10px;
            color: #111827;
        }

        .grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
            gap: 28px;
        }

        .card {
            background: #fff;
            border-radius: 18px;
            padding: 40px 24px 30px;
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.08);
            position: relative;
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }

        .card:hover {
            transform: translateY(-5px);
            box-shadow: 0 16px 35px rgba(0, 0, 0, 0.12);
        }

        .badge-tab {
            position: absolute;
            left: 50%;
            top: -28px;
            transform: translateX(-50%);
            width: 70px;
            height: 52px;
            background: #fff;
            border-radius: 50px 50px 0 0;
            display: flex;
            align-items: center;
            justify-content: center;
            box-shadow: 0 6px 12px rgba(0, 0, 0, 0.1);
        }

        .badge-circle {
            width: 38px;
            height: 38px;
            border-radius: 50%;
            background: #ef4444;
            display: grid;
            place-items: center;
            color: #fff;
        }

        .quote-mark {
            font-size: 34px;
            color: #ef4444;
            font-weight: 700;
            margin-bottom: 10px;
            display: block;
        }

        .title {
            font-weight: 600;
            font-size: 1.1rem;
            margin-bottom: 12px;
        }

        .body {
            font-size: 0.95rem;
            color: #6b7280;
            margin-bottom: 18px;
        }
    </style>

    <!-- FONT AWESOME -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet" />
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600;700&display=swap" rel="stylesheet">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <!-- HERO CAROUSEL -->
    <div class="carousel">
        <div class="carousel-container">
            <div class="carousel-slide active">
                <img src="dream catcher images/imagedesign.jpg" alt="Dreamcatcher" />
            </div>
            <!-- Add more slides below if needed -->
            <!--
            <div class="carousel-slide">
                <img src="dream catcher images/image2.jpg" alt="Second Slide" />
            </div>
            -->
        </div>
     
               
    </div>

    <!-- FEATURES -->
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

    <!-- CATEGORIES -->
    <h5 class="section-title">Categories</h5>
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

    <!-- TESTIMONIALS -->
    <section class="wrap">
        <div class="sec-head">
            <div class="sec-kicker">Reviews</div>
            <h2 class="sec-title">What our customers say</h2>
        </div>

        <div class="grid">
            <!-- Card 1 -->
            <article class="card">
                <div class="badge-tab">
                    <div class="badge-circle"><i class="fas fa-heart"></i></div>
                </div>
                <span class="quote-mark">“</span>
                <div class="title">Outstanding craftsmanship!</div>
                <p class="body">
                    I just received the suncatchers I ordered from you guys. Absolutely stunning! The craftsmanship is outstanding and can’t wait to give these pieces as gifts.
                </p>
            </article>

            <!-- Card 2 -->
            <article class="card">
                <div class="badge-tab">
                    <div class="badge-circle"><i class="fas fa-user-check"></i></div>
                </div>
                <span class="quote-mark">“</span>
                <div class="title">Good Management</div>
                <p class="body">
                    I cannot speak highly enough about this store. The owner went above and beyond with my order that was incredibly poignant and time sensitive.
                </p>
            </article>

            <!-- Card 3 -->
            <article class="card">
                <div class="badge-tab">
                    <div class="badge-circle"><i class="fas fa-star"></i></div>
                </div>
                <span class="quote-mark">“</span>
                <div class="title">Customised Order</div>
                <p class="body">
                    I bought one for my friend and she loved it! You always put a personal touch to the Dreamcatchers you make. This makes it unique!
                </p>
            </article>
        </div>
    </section>

    <!-- CAROUSEL SCRIPT -->
    <script>
        const slides = document.querySelectorAll('.carousel-slide');
        const dots = document.querySelectorAll('.dot');
        let currentIndex = 0;

        function showSlide(index) {
            slides.forEach((slide, i) => {
                slide.classList.toggle('active', i === index);
                dots[i].classList.toggle('active', i === index);
            });
        }

        document.querySelector('.prev').addEventListener('click', () => {
            currentIndex = (currentIndex - 1 + slides.length) % slides.length;
            showSlide(currentIndex);
        });

        document.querySelector('.next').addEventListener('click', () => {
            currentIndex = (currentIndex + 1) % slides.length;
            showSlide(currentIndex);
        });

        dots.forEach((dot, i) => {
            dot.addEventListener('click', () => {
                currentIndex = i;
                showSlide(currentIndex);
            });
        });
    </script>

</asp:Content>
