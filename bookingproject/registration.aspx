<%@ Page Language="C#" AutoEventWireup="true" CodeFile="registration.aspx.cs" Inherits="bookingproject.registration" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="UTF-8" />
    <title>Dreamcatcher Registration</title>
    <style>
        html, body {
            height: 100%;
            margin: 0;
            padding: 0;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: url('https://images.pexels.com/photos/963276/pexels-photo-963276.jpeg') no-repeat center center fixed;
            background-size: cover;
            display: flex;
            justify-content: center;
            align-items: center;
            position: relative;
        }

        body::before {
            content: "";
            position: fixed;
            top: 0; left: 0; right: 0; bottom: 0;
            background: rgba(0, 0, 0, 0.5);
            z-index: 0;
        }

        .registration-container {
            position: relative;
            z-index: 1;
            background: rgba(255, 255, 255, 0.85);
            border-radius: 15px;
            box-shadow: 0 8px 30px rgba(0, 0, 0, 0.3);
            padding: 40px 35px;
            width: 360px;
            text-align: center;
        }

        .registration-container h2 {
            margin-bottom: 30px;
            font-size: 32px;
            color: #4A2F73;
            font-weight: 700;
            text-shadow: 0 0 8px rgba(74, 47, 115, 0.7);
        }

        .registration-container input,
        .registration-container button {
            width: 75%;
            margin: 12px auto;
            display: block;
            padding: 12px 16px;
            border: 2px solid #ccc;
            border-radius: 10px;
            font-size: 16px;
            text-align: center;
        }

        .registration-container input:focus {
            border-color: #6A5ACD;
            box-shadow: 0 0 8px #6A5ACD;
        }

        .registration-container button {
            width: 100%;
            padding: 14px;
            margin-top: 25px;
            background-color: #6A5ACD;
            border: none;
            color: white;
            font-size: 18px;
            font-weight: 600;
            cursor: pointer;
            box-shadow: 0 0 10px #6A5ACD;
        }

        .registration-container button:hover {
            background-color: #4A2F73;
            box-shadow: 0 0 15px #4A2F73;
        }

        .validator {
            color: red;
            font-size: 12px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="registration-container">
            <h2>Register Account</h2>

            <asp:TextBox ID="txtFullName" runat="server" Placeholder="Full Name" CssClass="input"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfvFullName" runat="server" ControlToValidate="txtFullName" ErrorMessage="Full Name is required" CssClass="validator" Display="Dynamic" />

            <asp:TextBox ID="txtUsername" runat="server" Placeholder="Username" CssClass="input"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfvUsername" runat="server" ControlToValidate="txtUsername" ErrorMessage="Username is required" CssClass="validator" Display="Dynamic" />

            <asp:TextBox ID="txtPhone" runat="server" Placeholder="Phone Number" CssClass="input"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfvPhone" runat="server" ControlToValidate="txtPhone" ErrorMessage="Phone number is required" CssClass="validator" Display="Dynamic" />

            <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" Placeholder="Password" CssClass="input"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfvPassword" runat="server" ControlToValidate="txtPassword" ErrorMessage="Password is required" CssClass="validator" Display="Dynamic" />

            <asp:TextBox ID="txtConfirmPassword" runat="server" TextMode="Password" Placeholder="Confirm Password" CssClass="input"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfvConfirmPassword" runat="server" ControlToValidate="txtConfirmPassword" ErrorMessage="Confirm your password" CssClass="validator" Display="Dynamic" />
            <asp:CompareValidator ID="cvPasswords" runat="server" ControlToCompare="txtPassword" ControlToValidate="txtConfirmPassword" ErrorMessage="Passwords do not match" CssClass="validator" Display="Dynamic" />

            <asp:Button ID="btnRegister" runat="server" Text="Register" OnClick="btnRegister_Click" />
        </div>
    </form>

    <!-- JavaScript Validation Script -->
    <script>
        document.getElementById("form1").addEventListener("submit", function (e) {
            let isValid = true;

            // Clear previous custom error messages
            const validators = document.querySelectorAll('.validator.custom');
            validators.forEach(v => v.remove());

            function showError(input, message) {
                const error = document.createElement("div");
                error.className = "validator custom";
                error.textContent = message;
                input.parentNode.insertBefore(error, input.nextSibling);
                isValid = false;
            }

            const fullName = document.getElementById("<%= txtFullName.ClientID %>");
            const username = document.getElementById("<%= txtUsername.ClientID %>");
            const phone = document.getElementById("<%= txtPhone.ClientID %>");
            const password = document.getElementById("<%= txtPassword.ClientID %>");
            const confirmPassword = document.getElementById("<%= txtConfirmPassword.ClientID %>");

            // Full Name validation
            const namePattern = /^[A-Za-z\s'-]+$/;
            const fullNameVal = fullName.value.trim();
            if (fullNameVal === "") {
                showError(fullName, "Full Name is required.");
            } else if (!namePattern.test(fullNameVal)) {
                showError(fullName, "Full Name must contain only letters, spaces, hyphens, or apostrophes.");
            }

            // Username validation
            if (username.value.trim() === "") {
                showError(username, "Username is required.");
            }

            // Phone validation - exactly 10 digits
            const phonePattern = /^\d{10}$/;
            if (!phonePattern.test(phone.value.trim())) {
                showError(phone, "Enter a valid 10-digit phone number.");
            }

            // Password validation - at least 6 characters, one letter and one number
            const passwordVal = password.value;
            if (passwordVal.length < 6 || !/[A-Za-z]/.test(passwordVal) || !/\d/.test(passwordVal)) {
                showError(password, "Password must be at least 6 characters long and contain both letters and numbers.");
            }

            // Confirm Password validation
            if (passwordVal !== confirmPassword.value) {
                showError(confirmPassword, "Passwords do not match.");
            }

            // Prevent form submission if any field is invalid
            if (!isValid) {
                e.preventDefault();
            }
        });
    </script>
</body>
</html>

