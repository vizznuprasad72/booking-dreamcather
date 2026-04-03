using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace bookingproject
{
    public partial class profile : System.Web.UI.Page
    {
        main obj = new main();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                int userid = 1; // Replace with Session["userid"] after login system
                LoadProfile(userid);
            }
        }

        private void LoadProfile(int userid)
        {
            DataTable dt = obj.GetUserProfile(userid);
            if (dt.Rows.Count > 0)
            {
                txtFullname.Text = dt.Rows[0]["fullname"].ToString();
                txtEmail.Text = dt.Rows[0]["email"].ToString();
                txtPhone.Text = dt.Rows[0]["phoneno"].ToString();
            }
        }

        protected void btnUpdate_Click(object sender, EventArgs e)
        {
            int userid = 1; // Replace with Session["userid"]
            obj.UpdateUserProfile(userid, txtFullname.Text, txtEmail.Text, txtPhone.Text);
            lblMessage.Text = "Profile updated successfully!";
        }
    }
}