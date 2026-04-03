using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace bookingproject
{
    public partial class customer : System.Web.UI.MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            main m = new main();
            if (!IsPostBack)
            {
                rptCategories.DataSource =m.getdatacategory();
                rptCategories.DataBind();
            }
            
            if (Session["cusid"] != null)
            {
                loggedin.Visible = true;
                loggedout.Visible = false;
                cartplace.Visible = true;
                loginplace.Visible = true;
                int num = m.countcart(Session["cusid"].ToString());
                lblcartcount.Text = num.ToString();
            }
            else
            {
                loggedout.Visible = true;
                loggedin.Visible = false;
                cartplace.Visible = false;
                loginplace.Visible = false;
            }
            
        }
        protected void btnlogout_Click(object sender, EventArgs e)
        {
            Session["cusid"] = null;
            loggedin.Visible = false;
            loggedout.Visible = true;
            cartplace.Visible = false;
            loginplace.Visible = false;
            Response.AddHeader("Refresh", "0");
        }
        protected void txtSearch_TextChanged(object sender, EventArgs e)
        {
            string keyword = TextBox1.Text.Trim();

            if (!string.IsNullOrEmpty(keyword))
            {
                main mi = new main();
                DataTable dt = mi.getMoviebySearch(keyword);


                if (dt.Rows.Count > 0)
                {
                    lstSuggestions.DataSource = dt;
                    lstSuggestions.DataTextField = "cname";
                    lstSuggestions.DataValueField = "cid";
                    lstSuggestions.DataBind();
                    lstSuggestions.Visible = true;
                }
                else
                {
                    lstSuggestions.Visible = false;
                }
            }
            else
            {
                lstSuggestions.Visible = false;
            }
        }

        protected void lstSuggestions_SelectedIndexChanged(object sender, EventArgs e)
        {
            string selectedproductId = lstSuggestions.SelectedValue;

            if (!string.IsNullOrEmpty(selectedproductId))
            {
               
                Response.Redirect("product2.aspx?cid=" + selectedproductId);
            }
        }
    }
}