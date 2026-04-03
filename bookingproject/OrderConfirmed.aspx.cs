using System;
using System.Data;

namespace bookingproject
{
    public partial class OrderConfirmed : System.Web.UI.Page
    {
        main mc = new main();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Session["bid"] != null)
                {
                    int bid = Convert.ToInt32(Session["bid"]);
                    LoadBookingDetails(bid);
                    LoadAddressDetails(bid);
                    LoadItems(bid);
                }
            }
        }

        private void LoadBookingDetails(int bid)
        {
            DataTable dt = mc.GetBookingDetails(bid);
            if (dt.Rows.Count > 0)
            {
                lblBookingID.Text = dt.Rows[0]["bid"].ToString();
                lblDate.Text = Convert.ToDateTime(dt.Rows[0]["bdate"]).ToString("dd-MMM-yyyy");
                lblStatus.Text = (dt.Rows[0]["status"].ToString() == "3") ? "Confirmed" : "Pending";
                lblTotal.Text = dt.Rows[0]["total"].ToString();
            }
        }

        private void LoadAddressDetails(int bid)
        {
            DataTable dt = mc.GetAddress(bid);
            if (dt.Rows.Count > 0)
            {
                lblApartment.Text = dt.Rows[0]["apartment"].ToString();
                lblTown.Text = dt.Rows[0]["town"].ToString();
                lblState.Text = dt.Rows[0]["state"].ToString();
                lblPin.Text = dt.Rows[0]["pin"].ToString();
                lblPhone.Text = dt.Rows[0]["phone"].ToString();
                lblEmail.Text = dt.Rows[0]["emailaddress"].ToString();
            }
        }

        private void LoadItems(int bid)
        {
            DataTable dt = mc.GetBookedItems(bid);
            gvItems.DataSource = dt;
            gvItems.DataBind();
        }
    }
}
