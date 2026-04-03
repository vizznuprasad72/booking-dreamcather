using System;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace bookingproject
{
    public partial class menu : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadCategoryData();
            }
        }

        private void LoadCategoryData()
        {
            main cls = new main();
            DataList1.DataSource = cls.getdatacategory();
            DataList1.DataBind();
        }

        protected void DataList1_SelectedIndexChanged(object sender, EventArgs e)
        {
            // Not needed unless you're handling selection change
        }

        protected void LinkButton1_Click(object sender, EventArgs e)
        {
            string cid = ((LinkButton)sender).CommandArgument;
            Session["cid"] = cid;
            Response.Redirect("product2.aspx?cid=" + cid);
        }
    }
}
