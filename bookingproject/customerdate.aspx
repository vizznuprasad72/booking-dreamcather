<%@ Page Title="" Language="C#" MasterPageFile="~/customer.Master" AutoEventWireup="true" CodeBehind="customerdate.aspx.cs" Inherits="bookingproject.customerdate" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
     <style>
        /* Wrapper */
        .report-wrapper {
            max-width: 900px;
            margin: 40px auto;
            padding: 30px;
            background: #ffffff;
            border-radius: 20px;
            box-shadow: 0 6px 20px rgba(0,0,0,0.1);
            border: 3px solid #fca5a5;
            animation: fadeIn 0.8s ease;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }

        .report-title {
            text-align: center;
            font-size: 28px;
            font-weight: bold;
            color: #b91c1c;
            margin-bottom: 25px;
        }

        /* Input Row */
        .form-row {
            text-align: center;
            margin-bottom: 25px;
        }

        .form-row label {
            font-size: 16px;
            font-weight: bold;
            margin-right: 10px;
            color: #991b1b;
        }

        .form-control {
            padding: 10px 14px;
            font-size: 16px;
            border-radius: 12px;
            border: 2px solid #fca5a5;
            outline: none;
            transition: 0.3s;
        }

        .form-control:focus {
            border-color: #dc2626;
            box-shadow: 0 0 8px rgba(220, 38, 38, 0.4);
        }

        .btn-custom {
            background: linear-gradient(135deg, #ef4444, #b91c1c);
            color: #fff;
            font-weight: bold;
            border: none;
            border-radius: 12px;
            padding: 10px 24px;
            font-size: 16px;
            cursor: pointer;
            margin-left: 12px;
            transition: transform 0.2s, background 0.3s;
        }

        .btn-custom:hover {
            transform: scale(1.05);
            background: linear-gradient(135deg, #dc2626, #991b1b);
        }

        /* Report Table */
        .report-table {
            width: 100%;
            border-collapse: collapse;
            border-radius: 12px;
            overflow: hidden;
            margin-top: 20px;
        }

        .report-table thead {
            background: linear-gradient(90deg, #fecaca, #f87171);
        }

        .report-table th,
        .report-table td {
            padding: 12px 16px;
            text-align: center;
            border-bottom: 1px solid #f0f0f0;
        }

        .report-table th {
            color: #7f1d1d;
            font-size: 16px;
        }

        .report-table tr:nth-child(even) {
            background-color: #fff5f5;
        }

        .report-table tr:hover {
            background-color: #ffe5e5;
            transition: 0.3s;
        }
    </style>

    <script type="text/javascript">
        window.onload = function () {
            // Get today's date in yyyy-mm-dd format
            var today = new Date().toISOString().split('T')[0];
            var dateInput = document.getElementById('<%= TextBox1.ClientID %>');

            // Allow only current date
            //dateInput.setAttribute('min', today);
            dateInput.setAttribute('max', today);
        };

        function validateDate() {
            var dateInput = document.getElementById('<%= TextBox1.ClientID %>');
            var selectedDate = dateInput.value;
            var today = new Date().toISOString().split('T')[0];

            if (selectedDate !== today) {
                alert('You can only select today\'s date.');
                dateInput.value = today; // Reset to today
                return false;
            }
            return true;
        }
    </script>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="report-wrapper">
        <h2 class="report-title">📅 Date Wise Booking Report</h2>

        <!-- Date Input -->
        <div class="form-row">
            <label for="TextBox1">Select Date:</label>
            <asp:TextBox ID="TextBox1" runat="server" TextMode="Date" CssClass="form-control"></asp:TextBox>
            <asp:Button ID="Button1" runat="server" OnClientClick="return validateDate();" OnClick="Button1_Click" Text="Show Report" CssClass="btn-custom" />
        </div>

        <!-- Report Table -->
        <asp:Repeater ID="Repeater1" runat="server">
            <HeaderTemplate>
                <table class="report-table">
                    <thead>
                        <tr>
                            <th>🆔 Bid</th>
                            <th>🎁 Product Name</th>
                            <th>📦 Quantity</th>
                            <th>💵 Price</th>
                            <th>💰 Total Price</th>
                        </tr>
                    </thead>
                    <tbody>
            </HeaderTemplate>
            <ItemTemplate>
                <tr>
                    <td><%# Eval("bid") %></td>
                    <td><%# Eval("pname") %></td>
                    <td><%# Eval("qty") %></td>
                    <td>₹<%# Eval("price") %></td>
                    <td>₹<%# Eval("total") %></td>
                </tr>
            </ItemTemplate>
            <FooterTemplate>
                    </tbody>
                </table>
            </FooterTemplate>
        </asp:Repeater>
    </div>
</asp:Content>
