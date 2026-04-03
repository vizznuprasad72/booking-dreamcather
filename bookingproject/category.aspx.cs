using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace bookingproject
{
    public partial class category : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                main cls = new main();
                Repeater1.DataSource = cls.getdatacategory();
                Repeater1.DataBind();
            }

        }

        protected void btn_insert_Click(object sender, EventArgs e)
        {
            main m1 = new main();
            byte[] imgByte = null;
            HttpPostedFile File = FileUpload1.PostedFile;
            if (File.ContentLength > 0)
            {
                imgByte = new Byte[File.ContentLength];
                File.InputStream.Read(imgByte, 0, File.ContentLength);

            }
            
            if(btninsert.CommandName=="")
            {
                m1.insertcategory(txtcname.Text, imgByte);
            }
            else
            {
                m1.updatecategory(txtcname.Text, imgByte, btninsert.CommandName);
            }
            Repeater1.DataSource = m1.getdatacategory();
            Repeater1.DataBind();
        }
        protected void btn_edit_Click(object sender, EventArgs e)
        {
            Button bt = new Button();
            bt = (Button)sender;
            main cls = new main();
            DataTable Dt = new DataTable();
            Dt = cls.getdetails(bt.CommandName);
            if (Dt.Rows.Count > 0)
            {
                txtcname.Text = Dt.Rows[0]["cname"].ToString();
                Image3.ImageUrl = "data:image/png;base64," + Convert.ToBase64String((byte[])Dt.Rows[0]["cimage"], 0, ((byte[])Dt.Rows[0]["cimage"]).Length);
                btninsert.CommandName = Dt.Rows[0]["cid"].ToString();
            }
            Repeater1.DataSource = cls.getdatacategory();
            Repeater1.DataBind();
        }
        protected void btn_delete_Click(object sender, EventArgs e)
        {
            Button bt = new Button();
            bt = (Button)sender;
            main cls = new main();
            cls.deletecategory(bt.CommandName);
            Repeater1.DataSource = cls.getdatacategory();
            Repeater1.DataBind();
        }


        protected void Repeater1_ItemCommand(object source, RepeaterCommandEventArgs e)
        {

        }
    }
}