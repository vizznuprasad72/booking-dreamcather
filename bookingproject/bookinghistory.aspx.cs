using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace bookingproject
{
    public partial class bookinghistory : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["cusid"] == null)
                {
                    Response.Redirect("loginpage.aspx");
                }
                if (!IsPostBack)
                {
                    string regid = Session["cusid"].ToString();
                    main cls = new main();
                    //DateTime CurrentDate = DateTime.Today;

                    DataTable dt = cls.cartbooking(regid);

                    Repeater1.DataSource = dt;
                    Repeater1.DataBind();
                }

            }

            protected void btn_delete_Click(object sender, EventArgs e)
            {

                Button bt = new Button();
                bt = (Button)sender;
                main cls = new main();
            int qty = cls.getqty(bt.CommandName);
            int pid = cls.getpid(bt.CommandName);
            cls.updateqty2(qty, pid);
            cls.bookingdelete(bt.CommandName);
            //DateTime CurrentDate = DateTime.Today;
            string regid = Session["cusid"].ToString();
            DataTable dt = cls.cartbooking(regid);

            Repeater1.DataSource = dt;
            Repeater1.DataBind();
        }

        }

    }
