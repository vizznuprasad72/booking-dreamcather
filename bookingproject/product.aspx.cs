using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace bookingproject
{
    public partial class product : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                main m1 = new main();
                DropDownList1.DataSource = m1.getdatacategory();
                DropDownList1.DataTextField = "cname";
                DropDownList1.DataValueField = "cid";
                DropDownList1.DataBind();
                main cls = new main();
                Repeater1.DataSource = cls.getdataproduct();
                Repeater1.DataBind();
            }

        }

        protected void btninsert_Click(object sender, EventArgs e)
        {
            main m1 = new main();
            byte[] image = null;
            HttpPostedFile File = FileUpload1.PostedFile;
            if (File.ContentLength > 0)
            {
                image = new Byte[File.ContentLength];
                File.InputStream.Read(image, 0, File.ContentLength);

            }
            if (btninsert.CommandName == "")
            {

                m1.insertproduct(txtproductname.Text, DropDownList1.SelectedValue, txtproductprice.Text, txtstock.Text, image,TextBox1.Text,TextBox2.Text);
            }
            else
            {
                m1.updateproduct(txtproductname.Text, DropDownList1.SelectedValue, txtproductprice.Text, txtstock.Text, image,TextBox1.Text, TextBox2.Text,btninsert.CommandName);
            
            }
            Repeater1.DataSource = m1.getdataproduct();
            Repeater1.DataBind();
        }
        protected void btn_edit_Click(object sender, EventArgs e)
        {
            Button bt = new Button();
            bt = (Button)sender;
            main cls = new main();
            DataTable Dt = new DataTable();
            Dt = cls.getdataproductbyid(bt.CommandName);
            if (Dt.Rows.Count > 0)
            {
                txtproductname.Text = Dt.Rows[0]["pname"].ToString();
                DropDownList1.SelectedValue = Dt.Rows[0]["cid"].ToString();
                txtproductprice.Text = Dt.Rows[0]["price"].ToString();
                txtstock.Text = Dt.Rows[0]["stock"].ToString();
                Image3.ImageUrl = "data:image/png;base64," + Convert.ToBase64String((byte[])Dt.Rows[0]["image"], 0, ((byte[])Dt.Rows[0]["image"]).Length);
                TextBox1.Text= Dt.Rows[0]["description"].ToString();
                TextBox2.Text = Dt.Rows[0]["rating"].ToString();
                btninsert.CommandName = Dt.Rows[0]["pid"].ToString();
            }
        }
        protected void btn_delete_Click(object sender, EventArgs e)
        {
            Button bt = new Button();
            bt = (Button)sender;
            main cls = new main();
            cls.deleteproduct(bt.CommandName);
            Repeater1.DataSource = cls.getdataproduct();
            Repeater1.DataBind();
        }
    }
}