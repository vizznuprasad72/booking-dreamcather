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
        

        protected void LinkButton1_Click(object sender, EventArgs e)
        {
           
            
                

                    main cls = new main();
                    DataList1.DataSource = cls.getdatacategory();
                    DataList1.DataBind();
                
            

        }
    }
}