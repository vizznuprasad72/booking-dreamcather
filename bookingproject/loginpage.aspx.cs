using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace bookingproject
{
    public partial class loginpage : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }
    protected void btnLogin_Click(object sender, EventArgs e)
        {
            main m = new main();
           int count=m.selectuser(txtUsername.Text, txtPassword.Text);
            if (txtUsername.Text=="admin@gmail.com" && txtPassword.Text=="pass")
            {
                Response.Redirect("dashboard.aspx");

            }
            
            else if(count == 1) 
            {
                main m1 = new main();
                DataTable Dt = new DataTable();
                Dt = m1.getuserid(txtUsername.Text);
                if (Dt.Rows.Count > 0)
                {
                    
                    Session["cusid"] = Dt.Rows[0]["cid"];
                    Response.Redirect("menu.aspx");
                }
                

            }
            else
            {
                Response.Write("<script>alert('Invalid credentials');</script>");
            }
        }
    }
} 