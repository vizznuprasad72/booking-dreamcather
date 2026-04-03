using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace bookingproject
{
    public partial class cancellationreport : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            main cls = new main();
            string regid = Session["cusid"].ToString();
            Repeater1.DataSource = cls.cancelledtproductreport(regid);
            Repeater1.DataBind();

        }
    }
}