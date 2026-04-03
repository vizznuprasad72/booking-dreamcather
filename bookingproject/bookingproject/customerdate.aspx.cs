using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace bookingproject
{
    public partial class customerdate : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        protected void Button1_Click(object sender, EventArgs e)
        {
            main m1 = new main();
            string cusid = Session["cusid"].ToString();
            Repeater1.DataSource = m1.getcustdatabydate(Convert.ToDateTime(TextBox1.Text).ToString("yyyy-MM-dd"), cusid);
            Repeater1.DataBind();
        }
    }
}