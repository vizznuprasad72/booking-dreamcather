using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace bookingproject
{
    public partial class product2 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {

                main m = new main();
                String cid = Request.QueryString["cid"].ToString();


                // string ab = Session["language"].ToString();

                DataList1.DataSource = m.viewitem(cid);
                DataList1.DataBind();
            }

            }

        protected void DataList1_ItemDataBound(object sender, DataListItemEventArgs e)
        {
            if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
            {
                Label lblActual = (Label)e.Item.FindControl("lblActualPrice");
                Label lblDiscount = (Label)e.Item.FindControl("lblDiscountPrice");

                decimal price = Convert.ToDecimal(DataBinder.Eval(e.Item.DataItem, "price"));
                decimal actualPrice = price * 1.1m; // 10% more

                lblActual.Text = "₹" + actualPrice.ToString("0.00");
                lblDiscount.Text = "₹" + price.ToString("0.00");
            }
        }

    }
}