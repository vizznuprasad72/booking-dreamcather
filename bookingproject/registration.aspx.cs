using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace bookingproject
{
    public partial class registration : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        protected void btnRegister_Click(object sender, EventArgs e)
        {
            main m = new main();
            m.insertuser(txtFullName.Text , txtUsername.Text, txtPhone.Text, txtPassword.Text);
            Response.Redirect("loginpage.aspx");
        }

    }
}
    
