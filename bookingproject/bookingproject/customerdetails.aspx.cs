using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace bookingproject
{
    public partial class customerdetails : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindCustomerData();
            }
        }
             private void BindCustomerData()
        {
            try
            {
                main mc = new main();
                DataTable dt = mc.GetAllCustomers();
                GridViewCustomers.DataSource = dt;
                GridViewCustomers.DataBind();
            }
            catch (Exception ex)
            {
                // Optional: show error message
                Response.Write("<script>alert('Error: " + ex.Message + "');</script>");
            }
        }
    }
}