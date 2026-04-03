<%@ Page Title="" Language="C#" MasterPageFile="~/customer.Master" AutoEventWireup="true" CodeBehind="billing.aspx.cs" Inherits="bookingproject.billing" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <title>Billing Details</title>
    <style>
        body {
            margin: 0;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: url('https://images.pexels.com/photos/5293095/pexels-photo-5293095.jpeg') no-repeat center center fixed;
            background-size: cover;
        }

        .page-container {
            display: flex;
            justify-content: center;
            align-items: flex-start;
            gap: 30px;
            margin: 50px auto;
            max-width: 1200px;
            padding: 20px;
        }

        .form-container {
            flex: 2;
            background: rgba(255, 255, 255, 0.3);
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0px 8px 20px rgba(0, 0, 0, 0.15);
            animation: fadeIn 1s ease-in-out;
        }

        h2 {
            text-align: center;
            margin-bottom: 25px;
            color: #222;
        }

        /* Two-column form */
        .form-grid {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 20px;
        }

        .form-group {
            margin-bottom: 18px;
        }

        label {
            font-weight: 600;
            display: block;
            margin-bottom: 6px;
            color: #111;
        }

        .required {
            color: red;
        }

        input, select, textarea, .aspNetDisabled {
            width: 100%;
            padding: 10px 12px;
            border: 1px solid #aaa;
            border-radius: 8px;
            box-sizing: border-box;
            font-size: 15px;
            background: rgba(255,255,255,0.5);
            transition: border-color 0.3s, box-shadow 0.3s, background 0.3s;
        }

        input:focus, select:focus, textarea:focus {
            border-color: #007bff;
            outline: none;
            box-shadow: 0px 0px 6px rgba(0, 123, 255, 0.5);
            background: rgba(255,255,255,0.9);
        }

        .btn-submit {
            width: 100%;
            padding: 12px;
            background: rgba(0, 123, 255, 0.8);
            border: none;
            border-radius: 8px;
            color: white;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
            transition: background 0.3s, transform 0.2s;
        }

        .btn-submit:hover {
            background: rgba(0, 86, 179, 0.9);
            transform: translateY(-2px);
        }

        .btn-submit:active {
            transform: scale(0.98);
        }

        /* Order Summary Box */
        .order-summary {
            flex: 1;
            background: rgba(255, 255, 255, 0.9);
            border-radius: 12px;
            box-shadow: 0px 6px 16px rgba(0,0,0,0.1);
            padding: 25px;
            font-family: Arial, sans-serif;
            animation: fadeIn 1.2s ease-in-out;
            position: sticky;
            top: 20px; /* makes it stay visible while scrolling */
        }

        .order-summary h3 {
            text-align: center;
            margin-bottom: 20px;
            color: #333;
        }

        .summary-row {
            display: flex;
            justify-content: space-between;
            margin-bottom: 15px;
            font-size: 16px;
        }

        .summary-row strong {
            font-weight: 600;
        }

        .shipping-box {
            font-size: 14px;
            margin-top: 5px;
            background: rgba(240,240,240,0.8);
            padding: 10px;
            border-radius: 8px;
        }

        .total-row {
            font-size: 18px;
            font-weight: bold;
            border-top: 1px solid #ddd;
            padding-top: 15px;
            margin-top: 15px;
            color: #222;
        }

        /* Fade in animation */
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(10px); }
            to { opacity: 1; transform: translateY(0); }
        }
    </style>
</asp:Content>


<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="page-container">
        <!-- Billing Form -->
        <div class="form-container">
            <h2>Billing Details</h2>
            <div class="form-grid">
                <div class="form-group">
                    <label>First name <span class="required">*</span></label>
                    <asp:TextBox ID="txtFirstName" runat="server" />
                    <asp:RequiredFieldValidator ID="rfvFirstName" runat="server" 
                        ControlToValidate="txtFirstName" ErrorMessage="Required" ForeColor="Red" Display="Dynamic" />
                </div>

                <div class="form-group">
                    <label>Last name <span class="required">*</span></label>
                    <asp:TextBox ID="txtLastName" runat="server" />
                    <asp:RequiredFieldValidator ID="rfvLastName" runat="server" 
                        ControlToValidate="txtLastName" ErrorMessage="Required" ForeColor="Red" Display="Dynamic" />
                </div>

                <div class="form-group">
                    <label>Country / Region <span class="required">*</span></label>
                    <div>India</div>
                </div>

                <div class="form-group">
                    <label>Street address <span class="required">*</span></label>
                    <asp:TextBox ID="txtStreet" runat="server" Placeholder="House number and street name" />
                    <asp:RequiredFieldValidator ID="rfvStreet" runat="server" 
                        ControlToValidate="txtStreet" ErrorMessage="Required" ForeColor="Red" Display="Dynamic" />
                </div>

                <div class="form-group">
                    <label>Apartment, suite, unit, etc. (optional)</label>
                    <asp:TextBox ID="txtApartment" runat="server" Placeholder="Apartment, suite, unit, etc. (optional)" />
                </div>

                <div class="form-group">
                    <label>Town / City <span class="required">*</span></label>
                    <asp:TextBox ID="txtCity" runat="server" />
                    <asp:RequiredFieldValidator ID="rfvCity" runat="server" 
                        ControlToValidate="txtCity" ErrorMessage="Required" ForeColor="Red" Display="Dynamic" />
                </div>

                <div class="form-group">
                    <label>State <span class="required">*</span></label>
                    <asp:TextBox ID="TextBox1" runat="server"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvState" runat="server" 
                        ControlToValidate="TextBox1" InitialValue="" ErrorMessage="Required" ForeColor="Red" Display="Dynamic" />
                </div>

                <div class="form-group">
                    <label>PIN <span class="required">*</span></label>
                    <asp:TextBox ID="txtPIN" runat="server" />
                    <asp:RequiredFieldValidator ID="rfvPIN" runat="server" 
                        ControlToValidate="txtPIN" ErrorMessage="Required" ForeColor="Red" Display="Dynamic" />
                </div>

                <div class="form-group">
                    <label>Phone <span class="required">*</span></label>
                    <asp:TextBox ID="txtPhone" runat="server" />
                    <asp:RequiredFieldValidator ID="rfvPhone" runat="server" 
                        ControlToValidate="txtPhone" ErrorMessage="Required" ForeColor="Red" Display="Dynamic" />
                </div>
            </div>

            <div class="form-group">
                <asp:Button ID="btnSubmit" runat="server" Text="Submit" CssClass="btn-submit" OnClick="btnSubmit_Click" />
            </div>
        </div>

        <!-- Order Summary -->
        <div class="order-summary">
            <h3>Order Summary</h3>

            <div class="summary-row">
                <strong>Subtotal</strong>
                <span><asp:Label ID="Label1" runat="server" Text="0.00"></asp:Label></span>
            </div>

            <div class="summary-row">
                <strong>Shipping</strong>
                <span>Free</span>
            </div>
            <div class="shipping-box">
                Shipping options will be updated during checkout.<br>
                <a href="#" style="color: #0073aa; text-decoration: underline;">Calculate shipping</a> 🚚
            </div>

            <div class="summary-row total-row">
                <strong>Total</strong>
                <span><asp:Label ID="Label2" runat="server" Text="0.00"></asp:Label></span>
            </div>
        </div>
    </div>
</asp:Content>
