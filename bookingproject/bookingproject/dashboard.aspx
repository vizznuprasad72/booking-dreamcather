<%@ Page Title="" Language="C#" MasterPageFile="~/admin.Master" AutoEventWireup="true" CodeBehind="dashboard.aspx.cs" Inherits="bookingproject.dashboard" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    <style>
        .dashboard-container {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 25px;
            margin: 20px;
        }
        .card {
            background: #fff;
            border-radius: 15px;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
            padding: 20px;
            text-align: center;
        }
        .card h2 {
            font-size: 22px;
            margin-bottom: 10px;
        }
        .card p {
            font-size: 28px;
            font-weight: bold;
            color: #4CAF50;
        }
        .chart-container {
            margin: 30px auto;
            width: 90%;
            background: #fff;
            border-radius: 15px;
            padding: 20px;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <form runat="server">
    <div class="dashboard-container">
        <div class="card">
            <h2>Total Bookings</h2>
            <p><asp:Label ID="lblTotalBookings" runat="server" /></p>
        </div>
        <div class="card">
            <h2>Total Customers</h2>
            <p><asp:Label ID="lblTotalCustomers" runat="server" /></p>
        </div>
        <div class="card">
            <h2>Total Revenue</h2>
            <p>₹<asp:Label ID="lblTotalRevenue" runat="server" /></p>
        </div>
    </div>

    <div class="chart-container">
        <h2>Monthly Bookings</h2>
        <canvas id="monthlyChart"></canvas>
    </div>

    <div class="chart-container">
        <h2>Status Report</h2>
        <canvas id="statusChart"></canvas>
    </div>

    <asp:HiddenField ID="hfMonths" runat="server" />
    <asp:HiddenField ID="hfMonthlyData" runat="server" />
    <asp:HiddenField ID="hfStatusLabels" runat="server" />
    <asp:HiddenField ID="hfStatusData" runat="server" />

    <script>
        window.onload = function () {
            // Monthly Bookings Chart
            var months = document.getElementById("<%=hfMonths.ClientID%>").value.split(",");
            var monthlyData = document.getElementById("<%=hfMonthlyData.ClientID%>").value.split(",").map(Number);

            new Chart(document.getElementById('monthlyChart'), {
                type: 'bar',
                data: {
                    labels: months,
                    datasets: [{
                        label: 'Bookings',
                        data: monthlyData,
                        backgroundColor: 'rgba(62,149,205,0.7)',
                        borderColor: '#3e95cd',
                        borderWidth: 1
                    }]
                },
                options: {
                    responsive: true,
                    plugins: {
                        legend: {
                            display: true
                        }
                    },
                    scales: {
                        x: {
                            title: {
                                display: true,
                                text: "Months"
                            }
                        },
                        y: {
                            beginAtZero: true,
                            title: {
                                display: true,
                                text: "Number of Bookings"
                            }
                        }
                    }
                }
            });

            // Status Report Chart
            var statusLabels = document.getElementById("<%=hfStatusLabels.ClientID%>").value.split(",");
            var statusData = document.getElementById("<%=hfStatusData.ClientID%>").value.split(",").map(Number);

            new Chart(document.getElementById('statusChart'), {
                type: 'pie',
                data: {
                    labels: statusLabels,
                    datasets: [{
                        label: 'Bookings by Status',
                        data: statusData,
                        backgroundColor: ['#4CAF50','#FF9800','#F44336','#2196F3']
                    }]
                }
            });
        };
    </script>
        </form>
    </asp:Content>