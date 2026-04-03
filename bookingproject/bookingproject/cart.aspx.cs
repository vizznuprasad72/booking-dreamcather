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
        main cls = new main();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["cusid"] ==null)
            {
                Response.Redirect("loginpage.aspx");
            }
            main cls = new main();
            if (!IsPostBack)
            {
                loadcart();
            }


        }
        protected void loadcart()
        {
            main cls = new main();
            lblGrandTotal.Text = "" + cls.viewcarttotal(Session["cusid"].ToString());
            Session["grandtot"]= cls.viewcarttotal(Session["cusid"].ToString());
            Label1.Text = "" + cls.viewcarttotal(Session["cusid"].ToString());
            Label2.Text = "" + cls.viewcarttotal(Session["cusid"].ToString());
            Repeater1.DataSource = cls.viewcart(Session["cusid"].ToString());
            Repeater1.DataBind();
        }
        protected void btn_delete_Click(object sender, EventArgs e)
        {
            Button bt = new Button();
            bt = (Button)sender;
            main cls = new main();
            int qty=cls.getqty(bt.CommandName);
            int pid = cls.getpid(bt.CommandName);
            cls.updateqty2(qty, pid);
            cls.deletebooking(bt.CommandName);
            loadcart();
        }

        protected void Repeater1_ItemCommand(object source, RepeaterCommandEventArgs e)
        {

        }
        protected void Button1_Click(object sender, EventArgs e)
        {
            main m = new main();
            if (Session["bid"] == null)
            {
                
                int cusid = Convert.ToInt32(Session["cusid"]);
                DateTime bdate = DateTime.Today;
                int bid = m.InsertBooking(cusid, bdate,Session["grandtot"].ToString());
                Session["bid"] = bid;
            }
            cls.updatebooking(Session["cusid"].ToString(),Session["bid"].ToString());
            Response.Redirect("billing.aspx");
        }

    }
}