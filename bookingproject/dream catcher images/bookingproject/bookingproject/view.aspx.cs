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
                string cid = Request.QueryString["pid"]; // Assuming you pass 'cid' in the URL
                if (!string.IsNullOrEmpty(cid))
                {
                    LoadProduct(cid);
                }
            }
        }

        private void LoadProduct(string cid)
        {
            DataTable dt = m.viewitem(cid);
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
            string pid = LinkButton1.CommandArgument;
            int quantity = int.Parse(TextBoxQuantity.Text);

            // Booking logic here using pid and quantity
        }
    }
}
