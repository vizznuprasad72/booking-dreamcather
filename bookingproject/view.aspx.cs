using System;
using System.Data;
using System.Web.UI.WebControls;

namespace bookingproject
{
    public partial class view : System.Web.UI.Page
    {
        main m = new main(); // Create object of the main class

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                TextBoxQuantity.Attributes["min"] = 1.ToString();
                string pid = Request.QueryString["pid"];
                Session["pid"]= Request.QueryString["pid"];// Assuming you pass 'cid' in the URL
                if (!string.IsNullOrEmpty(pid))
                {
                    LoadProduct(pid);
                    DataTable dt = m.getquantity(Request.QueryString["pid"]);
                    if (dt.Rows.Count == 0)
                    {
                        Label1.Text = "OUT OF STOCK";
                        TextBoxQuantity.Visible = false;
                    }
                    else
                    {
                        TextBoxQuantity.Text = 1.ToString();
                    }
                    
                }
            }
        }

        private void LoadProduct(string pid)
        {
            DataTable dt = m.getview(pid);
            if (dt.Rows.Count > 0)
            {
                DataRow row = dt.Rows[0];

                LabelPName.Text = row["pname"].ToString();
                HiddenPName.Value = row["pname"].ToString();

                LabelPrice.Text = row["price"].ToString();
                HiddenPrice.Value = row["price"].ToString();

                LabelCName.Text = row["cname"].ToString();
                LabelDescription.Text = row["description"].ToString();

                byte[] imageData = (byte[])row["image"];
                string base64String = Convert.ToBase64String(imageData);
                Image1.ImageUrl = "data:image/png;base64," + base64String;

                LinkButton1.CommandArgument = row["pid"].ToString();
            }
        }

        protected void LinkButton1_Click(object sender, EventArgs e)
        {
            if (Session["cusid"] != null)
            {
                string pid = LinkButton1.CommandArgument;
                int quantity = int.Parse(TextBoxQuantity.Text);
                int cusid = Convert.ToInt32(Session["cusid"]);
                DateTime bdate = DateTime.Today;
                int price = int.Parse(HiddenPrice.Value);
                string pname = HiddenPName.Value;
                int total = quantity * price;
                Session["qty"] = quantity;
                m.updateqty(Request.QueryString["pid"].ToString(), quantity);
                m.insertcart(cusid,  pid, price, quantity, total);
                Response.Redirect("cart.aspx");
            }
            else
            {
                Response.Redirect("loginpage.aspx");
            }
            
           
        }

        protected void TextBoxQuantity_TextChanged(object sender, EventArgs e)
        {
            main cls = new main();
            DataTable dt= cls.getquantity(Request.QueryString["pid"]);
            if (dt.Rows.Count > 0)
            {
                string qty = dt.Rows[0]["stock"].ToString();
                     if (Convert.ToInt32(TextBoxQuantity.Text) > Convert.ToInt32(qty))
                {
                    Label1.Text = "Out Of Stock";
                }
                else
                {
                    Label1.Text = "";
                }
            }
            
             
           
            
        }
    }
}
