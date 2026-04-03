using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace bookingproject
{
    public partial class adminfeedback : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            main m = new main();
            
            dlFeedback.DataSource= m.getfeedbacks();
            dlFeedback.DataBind();

        }
    }
}