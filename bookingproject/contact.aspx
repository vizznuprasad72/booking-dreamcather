<%@ Page Title="" Language="C#" MasterPageFile="~/customer.Master" AutoEventWireup="true" CodeBehind="contact.aspx.cs" Inherits="bookingproject.contact" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <title>Contact Us - Dreamcatcher Store</title>
    <style>
        body {
            margin: 0;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #7d4caf, #cbb4d4);
        }

        .contact-container {
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            padding: 70px 20px;
            min-height: 100vh;
        }

        .contact-card {
            background: rgba(255, 255, 255, 0.95);
            padding: 50px 40px;
            border-radius: 20px;
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.2);
            max-width: 600px;
            width: 100%;
            text-align: center;
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }

        .contact-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 12px 30px rgba(0, 0, 0, 0.3);
        }

        .contact-card h2 {
            margin-bottom: 15px;
            font-size: 32px;
            color: #4a2c68;
        }

        .contact-description {
            font-size: 17px;
            color: #555;
            margin-bottom: 25px;
            line-height: 1.6;
        }

        .contact-info {
            font-size: 18px;
            color: #333;
            margin: 18px 0;
            transition: color 0.3s ease;
        }

        .contact-info i {
            margin-right: 10px;
            color: #7d4caf;
        }

        .contact-info a {
            text-decoration: none;
            color: #7d4caf;
            font-weight: bold;
            transition: color 0.3s ease;
        }

        .contact-info a:hover {
            color: #4a2c68;
        }

        /* Add a subtle divider */
        .divider {
            height: 2px;
            background: linear-gradient(to right, #7d4caf, #cbb4d4);
            margin: 20px auto;
            width: 60%;
            border-radius: 2px;
        }
    </style>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" />
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="contact-container">
        <div class="contact-card">
            <h2>Contact Us</h2>
            <div class="divider"></div>
            <p class="contact-description">
                We’d love to hear from you! Whether you have questions about our dreamcatchers, 
                need help with an order, or just want to say hello, feel free to reach out to us.
            </p>
            <p class="contact-info">
                <i class="fas fa-envelope"></i> Email: 
                <a href="mailto:dreamcatcherstore@gmail.com">dreamcatcherstore@gmail.com</a>
            </p>
            <p class="contact-info">
                <i class="fas fa-phone"></i> Phone: 
                <a href="tel:+919876543210">+91 98765 43210</a>
            </p>
        </div>
    </div>
</asp:Content>
