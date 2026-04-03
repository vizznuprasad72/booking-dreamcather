using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace bookingproject
{
    public partial class cart : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            main cls = new main();
            if (!IsPostBack)
            {
                Repeater1.DataSource = cls.insertcart(Session["cid"].ToString());
                Repeater1.DataBind();
            }

        }
        protected void btn_delete_Click(object sender, EventArgs e)
        {
            Button bt = new Button();
            bt = (Button)sender;
            main cls = new main();
            cls.deletebooking(bt.CommandName);
        }
    }
}