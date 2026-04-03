using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace bookingproject
{
    public partial class billing : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            main cls = new main();
            Label1.Text = Session["grandtot"].ToString();
            Label2.Text = Session["grandtot"].ToString();
        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {


            main m = new main();
            m.insertbilling(txtFirstName.Text, txtLastName.Text, txtStreet.Text, txtApartment.Text, txtCity.Text, TextBox1.Text, txtPIN.Text, txtPhone.Text,Session["bid"].ToString());
            // For pages without UpdatePanels or ScriptManager
            string message = "Done.";
            ClientScript.RegisterStartupScript(this.GetType(), "alertKey", "alert('" + message + "');", true);
            Response.Redirect("payment.aspx");

        }
    }
}