using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace bookingproject
{
    public partial class customer_report : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            main n2 = new main();
            if (!IsPostBack)
            {

                DropDownList1.DataSource = n2.getdatacategory();
                DropDownList1.DataTextField = "cname";
                DropDownList1.DataValueField = "cid";
                DropDownList1.DataBind();
                //  a = DropDownList1.DataValueField;
            }
        }
    

        protected void Button1_Click(object sender, EventArgs e)
        {
            main cls = new main();
            cls.productreport(DropDownList1.SelectedValue);
            string a = DropDownList1.SelectedValue;
            string regid = Session["cusid"].ToString();
            Repeater1.DataSource = cls.custproductreport(a, regid);
            Repeater1.DataBind();

        }

        
    }
}