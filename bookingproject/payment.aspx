<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="payment.aspx.cs" Inherits="online_book_store.payment" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head>
    <meta charset="UTF-8"/>
    <title>Payment</title>
    <link href="https://fonts.googleapis.com/css?family=Montserrat:400,700" rel="stylesheet"/>
    <link rel="stylesheet" href="payment/style.css"/>
    <meta name="robots" content="noindex,follow" />
</head>
<body>
    <form id="form1" runat="server">
        <div class="checkout-panel">
            <div class="panel-body">
                <h2 class="title">Checkout</h2>

                <div class="progress-bar">
                    <div class="step active"></div>
                    <div class="step active"></div>
                    <div class="step"></div>
                    <div class="step"></div>
                </div>

                <div class="payment-method">
                    <label for="card" class="method card">
                        <div class="card-logos">
                            <img src="payment/img/visa_logo.png" />
                            <img src="payment/img/mastercard_logo.png" />
                        </div>

                        <div class="radio-input">
                            <input id="card" type="radio" name="payment"/>
                            Pay
                            <asp:Label ID="Label1" runat="server" Text=""></asp:Label>
                            with credit card
                        </div>
                    </label>

                    <label for="paypal" class="method paypal">
                        <img src="payment/img/paypal_logo.png" />
                        <div class="radio-input">
                            <input id="paypal" type="radio" name="payment"/>
                            Pay
                            <asp:Label ID="Label2" runat="server" Text=""></asp:Label>
                            with PayPal
                        </div>
                    </label>
                </div>

                <div class="input-fields">
                    <div class="column-1">
                        <label for="cardholder">Cardholder's Name</label>
                        <input type="text" id="cardholder" />

                        <div class="small-inputs">
                            <div>
                                <label for="date">Valid thru</label>
                                <input type="text" id="date" placeholder="MM " />
                                <input type="text" id="date" placeholder="YY" />

                            </div>



                            <div>
                                <label for="verification">CVV / CVC *</label>
                                <input type="password" id="verification" />
                            </div>
                        </div>

                    </div>
                    <div class="column-2">
                        <label for="cardnumber">Card Number</label>
                        <input type="password" id="cardnumber" />

                        <span class="info">* CVV or CVC is the card security code, unique three digits number on the back of your card separate from its number.</span>
                    </div>
                </div>
            </div>

            <div class="panel-footer">
                <%--<button class="btn back-btn">Back</button>
                <button class="btn next-btn">Next Step</button>--%>
                <asp:Button ID="Button1" class="btn back-btn" runat="server" Text="Back" OnClick="Button1_Click" />
                <asp:Button ID="Button2" class="btn next-btn" runat="server" Text="Pay" OnClick="Button2_Click" />
            </div>
        </div>
    </form>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/jquery/3.1.1/jquery.min.js"></script>
    <script src="payment/script.js"></script>
    <script>
    document.addEventListener("DOMContentLoaded", function () {
        const form = document.getElementById("form1");

        const cardholder = document.getElementById("cardholder");
        const cardnumber = document.getElementById("cardnumber");
        const monthInput = document.querySelectorAll("#date")[0];
        const yearInput = document.querySelectorAll("#date")[1];
        const cvv = document.getElementById("verification");
        const payBtn = document.getElementById("<%= Button2.ClientID %>");

        payBtn.addEventListener("click", function (e) {
            let isValid = true;
            let errorMsg = "";

            // Cardholder name validation (only alphabets & spaces)
            const nameRegex = /^[A-Za-z ]+$/;
            if (!nameRegex.test(cardholder.value.trim())) {
                isValid = false;
                errorMsg += "Cardholder name must contain only letters.\n";
            }

            // Card number validation (16 digits)
            const cardRegex = /^[0-9]{16}$/;
            if (!cardRegex.test(cardnumber.value.trim())) {
                isValid = false;
                errorMsg += "Card number must be 16 digits.\n";
            }

            // Expiry month validation (01–12)
            const monthRegex = /^(0[1-9]|1[0-2])$/;
            if (!monthRegex.test(monthInput.value.trim())) {
                isValid = false;
                errorMsg += "Enter a valid month (01–12).\n";
            }

            // Expiry year validation (00–99)
            const yearRegex = /^[0-9]{2}$/;
            if (!yearRegex.test(yearInput.value.trim())) {
                isValid = false;
                errorMsg += "Enter a valid 2-digit year.\n";
            }

            // CVV validation (3 digits)
            const cvvRegex = /^[0-9]{3}$/;
            if (!cvvRegex.test(cvv.value.trim())) {
                isValid = false;
                errorMsg += "CVV must be exactly 3 digits.\n";
            }

            // If invalid, stop form submission
            if (!isValid) {
                e.preventDefault();
                alert(errorMsg);
            }
        });
    });
</script>
</body>
</html>
