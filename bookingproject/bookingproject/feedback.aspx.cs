using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace bookingproject
{
    public partial class feedback : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["cusid"] == null)
            {
                Response.Redirect("loginpage.aspx");
            }
        }
        protected void Button1_Click(object sender, EventArgs e)
        {
            main m1 = new main();
            string cusid = Session["cusid"].ToString();
            m1.insertfeedback(cusid, TextBox1.Text);
            Response.Write("<script>alert('Feedback successfully submitted');</script>");


        }
    }
}