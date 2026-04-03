using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace bookingproject
{
    public partial class adminmainlogin2 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        protected void btnLogin_Click(object sender, EventArgs e)
        {
            main m = new main();
            int count = m.selectuser(txtAdminName.Text, txtAdminPassword.Text);
            if (txtAdminName.Text == "admin@gmail.com" && txtAdminPassword.Text == "pass")
            {
                Response.Redirect("dashboard.aspx");

            }
        }
    }
}