using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace bookingproject
{
    public partial class dashboard : System.Web.UI.Page
    {
        main mc = new main();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                lblTotalBookings.Text = mc.GetTotalBookings().ToString();
                lblTotalCustomers.Text = mc.GetTotalCustomers().ToString();
                lblTotalRevenue.Text = mc.GetTotalRevenue().ToString();

                // Monthly Bookings Chart
                DataTable dt = mc.GetMonthlyBookings();
                string months = string.Join(",", dt.AsEnumerable().Select(r => r["Month"].ToString()));
                string monthlyData = string.Join(",", dt.AsEnumerable().Select(r => r["TotalBookings"].ToString()));
                hfMonths.Value = months;
                hfMonthlyData.Value = monthlyData;

                // Status Report Chart
                DataTable dt2 = mc.GetStatusReport();

                // Map status codes to labels
                string statusLabels = string.Join(",", dt2.AsEnumerable().Select(r =>
                {
                    switch (r["status"].ToString())
                    {
                        case "2": return "Booked";
                        case "3": return "Paid";
                        case "4": return "Cancelled";
                        default: return "Unknown";
                    }
                }));

                string statusData = string.Join(",", dt2.AsEnumerable().Select(r => r["Total"].ToString()));

                hfStatusLabels.Value = statusLabels;
                hfStatusData.Value = statusData;

            }
        }
    }
}