using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace bookingproject
{
    public partial class hot_deals : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            main m = new main();
            rptProducts.DataSource = m.gethotdeals();
            rptProducts.DataBind();
        }

        protected void lnhotdeal_Click(object sender, EventArgs e)
        {
            Button bt = new Button();
            bt = (Button)sender;
            Response.Redirect("view.aspx?pid=" + bt.CommandName);
        }
    }
}