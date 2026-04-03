using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace bookingproject
{
    public partial class product1 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            main cls = new main();
            if (!IsPostBack)
            {
                DataList1.DataSource = cls.getdataproduct();
                DataList1.DataBind();
            }
        }
    }
}
