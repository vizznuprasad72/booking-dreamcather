<%@ Page Title="" Language="C#" MasterPageFile="~/customer.Master" AutoEventWireup="true" CodeBehind="feedback.aspx.cs" Inherits="bookingproject.feedback" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
     <style type="text/css">
        .feedback-container {
            max-width: 700px;
            margin: 30px auto;
            padding: 30px;
            background: #fff;
            border-radius: 12px;
            box-shadow: 0 8px 24px rgba(0,0,0,0.1);
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
       
        .feedback-title {
            text-align: center;
            color: #2c3e50;
            margin-bottom: 25px;
            font-weight: 600;
            font-size: 28px;
        }
       
        .feedback-subtitle {
            text-align: center;
            color: #7f8c8d;
            margin-bottom: 30px;
            font-size: 16px;
        }
       
        .form-group {
            margin-bottom: 20px;
        }
       
        .form-label {
            display: block;
            margin-bottom: 8px;
            color: #2c3e50;
            font-weight: 500;
        }
       
        .feedback-textbox {
            width: 100%;
            min-height: 200px;
            padding: 15px;
            border: 1px solid #ddd;
            border-radius: 8px;
            font-family: inherit;
            font-size: 16px;
            line-height: 1.5;
            transition: all 0.3s ease;
            resize: vertical;
            box-sizing: border-box;
        }
       
        .feedback-textbox:focus {
            outline: none;
            border-color: #3498db;
            box-shadow: 0 0 0 3px rgba(52, 152, 219, 0.2);
        }
       
        .submit-btn {
            background: #3498db;
            color: white;
            border: none;
            padding: 12px 30px;
            font-size: 16px;
            border-radius: 8px;
            cursor: pointer;
            transition: all 0.3s ease;
            display: block;
            margin: 0 auto;
            font-weight: 600;
            min-width: 150px;
        }
       
        .submit-btn:hover {
            background: #2980b9;
            transform: translateY(-2px);
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
        }
       
        .character-count {
            text-align: right;
            color: #95a5a6;
            font-size: 14px;
            margin-top: 5px;
        }
       
        .rating-container {
            text-align: center;
            margin-bottom: 20px;
        }
       
        .rating-label {
            margin-right: 10px;
            color: #2c3e50;
            font-weight: 500;
        }
       
        .rating-stars {
            display: inline-block;
        }
       
        .rating-stars input[type="radio"] {
            display: none;
        }
       
        .rating-stars label {
            float: right;
            padding: 5px;
            font-size: 30px;
            color: #ddd;
            cursor: pointer;
            transition: color 0.3s;
        }
       
        .rating-stars input[type="radio"]:checked ~ label,
        .rating-stars label:hover,
        .rating-stars label:hover ~ label {
            color: #f39c12;
        }
       
        .thank-you-message {
            text-align: center;
            padding: 20px;
            background: #eaf7ff;
            border-radius: 8px;
            margin-top: 20px;
            display: none;
            color: #3498db;
        }
       
        @media (max-width: 768px) {
            .feedback-container {
                margin: 15px;
                padding: 20px;
            }
           
            .feedback-title {
                font-size: 24px;
            }
        }
    </style>

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="feedback-container">
        <h1 class="feedback-title">Share Your Feedback</h1>
        <p class="feedback-subtitle">We value your opinion and would love to hear about your experience</p>
       
        <div class="rating-container">
            <span class="rating-label">Rate your experience:</span>
            <div class="rating-stars">
                <input type="radio" id="star5" name="rating" value="5" />
                <label for="star5">★</label>
                <input type="radio" id="star4" name="rating" value="4" />
                <label for="star4">★</label>
                <input type="radio" id="star3" name="rating" value="3" />
                <label for="star3">★</label>
                <input type="radio" id="star2" name="rating" value="2" />
                <label for="star2">★</label>
                <input type="radio" id="star1" name="rating" value="1" />
                <label for="star1">★</label>
            </div>
        </div>
       
        <div class="form-group">
            <label class="form-label" for="<%= TextBox1.ClientID %>">Your Feedback</label>
            <asp:TextBox ID="TextBox1" runat="server" TextMode="MultiLine" CssClass="feedback-textbox"
                placeholder="Please share your thoughts, suggestions, or any issues you encountered..."></asp:TextBox>
            <div class="character-count">Maximum 1000 characters</div>
        </div>
       
        <asp:Button ID="Button1" runat="server" OnClick="Button1_Click" Text="Submit Feedback" CssClass="submit-btn" />
       
        <div id="thankYouMessage" class="thank-you-message">
            Thank you for your valuable feedback!
        </div>
    </div>

    <script type="text/javascript">
        function updateCharacterCount() {
            var textbox = document.getElementById("<%= TextBox1.ClientID %>");
            var countElement = textbox.nextElementSibling;
            var maxLength = 1000;
            var currentLength = textbox.value.length;
           
            countElement.innerHTML = currentLength + "/" + maxLength + " characters";
           
            if (currentLength > maxLength * 0.9) {
                countElement.style.color = "#e74c3c";
            } else {
                countElement.style.color = "#95a5a6";
            }
        }
       
        document.getElementById("<%= TextBox1.ClientID %>").addEventListener("input", updateCharacterCount);
       
        // Initialize character count on page load
        window.onload = function() {
            updateCharacterCount();
        };
    </script>
</asp:Content>
