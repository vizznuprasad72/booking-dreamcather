<%@ Page Title="" Language="C#" MasterPageFile="~/admin.Master" AutoEventWireup="true" CodeBehind="report.aspx.cs" Inherits="bookingproject.report" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
     <style type="text/css">
        /* Container Table */
        .auto-style1 {
            width: 100%;
            max-width: 900px;
            margin: 30px auto;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        /* Label Cells */
        .auto-style3 {
            width: 122px;
            height: 30px;
            font-weight: 600;
            color: #2c3e50;
            font-size: 14px;
            padding-top: 6px;
        }
        /* Input Cells */
        .auto-style4 {
            height: 30px;
        }

        /* Date input styling */
        input[type="date"], input[type="text"] {
            width: 180px;
            padding: 6px 10px;
            border: 1.5px solid #3498db;
            border-radius: 6px;
            font-size: 14px;
            transition: border-color 0.3s ease;
        }
        input[type="date"]:focus {
            outline: none;
            border-color: #2980b9;
            box-shadow: 0 0 8px rgba(41, 128, 185, 0.5);
        }

        /* Button Styling */
        input[type="submit"], .btn-custom, asp\:Button {
            background-color: #2980b9;
            color: white !important;
            border: none;
            padding: 10px 18px;
            font-weight: 700;
            font-size: 14px;
            border-radius: 6px;
            cursor: pointer;
            transition: background-color 0.3s ease, transform 0.15s ease;
            box-shadow: 0 3px 6px rgba(41, 128, 185, 0.4);
            user-select: none;
        }
        input[type="submit"]:hover, .btn-custom:hover, asp\:Button:hover {
            background-color: #1c5980;
            transform: scale(1.05);
        }
        input[type="submit"]:active, .btn-custom:active, asp\:Button:active {
            transform: scale(0.95);
        }

        /* Table Styling */
        table#example {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
            font-size: 15px;
     
            box-shadow: 0 3px 10px rgba(0,0,0,0.1);
            animation: fadeIn 0.5s ease forwards;
            opacity: 0; /* start hidden for fade in */
            border-radius: 6px;
            overflow: hidden;
        }
        table#example thead {
            background-color: #2980b9;
            color: white;
        }
        table#example th, table#example td {
            padding: 12px 18px;
            border-bottom: 1px solid #ddd;
            text-align: left;
        }
        table#example tbody tr:hover {
            background-color: #61ca18;
            cursor: pointer;
        }

        /* Fade-in animation */
        @keyframes fadeIn {
            to {
                opacity: 1;
            }
        }
    </style>
     <script type="text/javascript">
        window.onload=function () {
            var today=new Date().toISOString().split('T')[0];
            var dateInput=document.getElementById('<%=TextBox1.ClientID %>');           
            dateInput.setAttribute('max',today);
        };

         function validateDate() {
             var dateInput = document.getElementById('<%=TextBox1.ClientID %>');
             var selectedDate = dateInput.value;
             var today = new Date().toISOString().split('T')[0];

             if (selectedDate !== today) {
                 alert('You can only select today\'s date.');
                 dateInput.value = today;
                 return false;
             }
             return true;
         }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
     <form runat="server">
    <table class="auto-style1">
        <tr>
            <td class="auto-style3">Date</td>
            <td class="auto-style4">
                <asp:TextBox ID="TextBox1" runat="server" TextMode="Date"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td class="auto-style2">&nbsp;</td>
            <td>
                <asp:Button ID="Button1" runat="server" OnClick="Button1_Click" Text="Click" CssClass="btn-custom" />
            </td>
        </tr>
        <tr>
            <td class="auto-style2">&nbsp;</td>
            <td>
                <asp:Repeater ID="Repeater1" runat="server">
                    <HeaderTemplate>
                        <table border="1" id="example" class="table table-striped table-fixed table-dark">
                            <thead>
                                <tr>
                                    <th>Bid</th>
                                    <th>Product Name</th>
                                    <th>Quantity</th>
                                    <th>Price</th>
                                    <th>Total price</th>
                                </tr>
                            </thead>
                            <tbody>
                    </HeaderTemplate>
                    <ItemTemplate>
                        <tr>
                            <td><%# Eval("bid") %></td>
                            <td><%# Eval("pname") %></td>
                            <td><%# Eval("qty") %></td>
                            <td><%# Eval("price") %></td>
                               <td><%# Eval("total") %></td>
                        </tr>
                    </ItemTemplate>
                    <FooterTemplate>
                            </tbody>
                        </table>
                    </FooterTemplate>
                </asp:Repeater>
            </td>
        </tr>
    </table>
         </form>
</asp:Content>

