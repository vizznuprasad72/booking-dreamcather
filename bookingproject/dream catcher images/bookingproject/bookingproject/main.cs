using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;

namespace bookingproject
{
    public class main : connection
    {
        public void insertadmin(string adname, string ademail, string adpassword)
        {
            SqlCommand cmd = new SqlCommand("INSERT INTO admin(adname,ademail,adpassword)VALUES(@adname,@ademail,@adpassword)", sqlcon);
            cmd.Parameters.AddWithValue("@adname", adname);
            cmd.Parameters.AddWithValue("@ademail", ademail);
            cmd.Parameters.AddWithValue("@adpassword", adpassword);
            cmd.ExecuteNonQuery();

        }
        public void insertcategory(string cname, byte[] cimage)
        {
            SqlCommand cmd = new SqlCommand("INSERT INTO category(cname,cimage,cstatus)VALUES(@cname,@cimage,1)", sqlcon);
            cmd.Parameters.AddWithValue("@cname", cname);
            cmd.Parameters.AddWithValue("@cimage", cimage);
            cmd.ExecuteNonQuery();

        }
        public void insertproduct(string pname, string cid, string price, string stock, byte[] image, string description)
        {
            SqlCommand cmd = new SqlCommand("INSERT INTO product(pname,cid,price,stock,image,status,description)VALUES(@pname,@cid,@price,@stock,@image,1,@description)", sqlcon);
            cmd.Parameters.AddWithValue("@pname", pname);
            cmd.Parameters.AddWithValue("@cid", cid);
            cmd.Parameters.AddWithValue("@price", price);
            cmd.Parameters.AddWithValue("@stock", stock);
            cmd.Parameters.AddWithValue("@image", image);
            cmd.Parameters.AddWithValue("@description", description);
            cmd.ExecuteNonQuery();

        }
        internal DataTable getdatacategory()
        {
            DataTable dt = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter("select * from category where cstatus=1", sqlcon);
            adpt.Fill(dt);
            sqlcon.Close();
            return dt;
        }
        public void updatecategory(string cname, byte[] image, string id)
        {
            if (image != null)
            {
                SqlCommand cmd = new SqlCommand("update category set cname=@cname,cimage=@image where cid=@id", sqlcon);

                cmd.Parameters.AddWithValue("@cname", cname);
                cmd.Parameters.AddWithValue("@image", image);
                cmd.Parameters.AddWithValue("@id", id);
                cmd.ExecuteNonQuery();
            }
            else
            {
                SqlCommand cmd = new SqlCommand("update product set cname=@cname, where cid=@id", sqlcon);
                cmd.Parameters.AddWithValue("@id", id);
                cmd.Parameters.AddWithValue("@cname", cname);

                cmd.ExecuteNonQuery();
            }
        }
        public void deletecategory(string id)
        {
            SqlCommand cmd = new SqlCommand("update category set cstatus=2 where cid=@id", sqlcon);

            cmd.Parameters.AddWithValue("@id", id);
            cmd.ExecuteNonQuery();

        }

        internal DataTable getdataproduct()
        {
            DataTable dt = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter("select * from product", sqlcon);
            adpt.Fill(dt);
            sqlcon.Close();
            return dt;
        }
        internal DataTable getdetails(string id)
        {
            DataTable dt = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter("select * from category where cid=@id", sqlcon);
            adpt.SelectCommand.Parameters.AddWithValue("@id", id);
            adpt.Fill(dt);
            sqlcon.Close();
            return dt;
        }
        public void updateproduct(string pname, string cid, string price, string stock, byte[] image, string id,string description)
        {
            if (image != null)
            {
                SqlCommand cmd = new SqlCommand("update product set pname=@pname,cid=@cid,price=@price,stock=@stock,image=@image,description=@description where pid=@id", sqlcon);

                cmd.Parameters.AddWithValue("@pname", pname);
                cmd.Parameters.AddWithValue("@cid", cid);
                cmd.Parameters.AddWithValue("@price", price);
                cmd.Parameters.AddWithValue("@stock", stock);
                cmd.Parameters.AddWithValue("@image", image);
                cmd.Parameters.AddWithValue("@id", id);
                cmd.Parameters.AddWithValue("@descrption",description);
                cmd.ExecuteNonQuery();
            }
            else
            {
                SqlCommand cmd = new SqlCommand("update product set pname=@pname,cid=@cid,price=@price,stock=@stock,description=@description where pid=@id", sqlcon);
                cmd.Parameters.AddWithValue("@id", id);
                cmd.Parameters.AddWithValue("@pname", pname);
                cmd.Parameters.AddWithValue("@cid", cid);
                cmd.Parameters.AddWithValue("@price", price);
                cmd.Parameters.AddWithValue("@stock", stock);
                cmd.Parameters.AddWithValue("@description", description);
                cmd.ExecuteNonQuery();
            }
        }
        public void deleteproduct(string id)
        {
            SqlCommand cmd = new SqlCommand("update product set status=2 where pid=@id", sqlcon);

            cmd.Parameters.AddWithValue("@id", id);
            cmd.ExecuteNonQuery();

        }

        public void insertuser(string fullname, string email, string phoneno, string password)
        {
            SqlCommand cmd = new SqlCommand("INSERT INTO Users (fullname,email,phoneno,password)VALUES(@fullname,@email,@phoneno,@password)", sqlcon);
            cmd.Parameters.AddWithValue("@fullname", fullname);
            cmd.Parameters.AddWithValue("@email", email);
            cmd.Parameters.AddWithValue("@phoneno", phoneno);
            cmd.Parameters.AddWithValue("@password", password);
            cmd.ExecuteNonQuery();

        }
        public int selectuser(string email, string password)
        {
            string query = "SELECT COUNT(*) FROM Users WHERE email = @email AND password = @password";
            using (SqlCommand cmd = new SqlCommand(query, sqlcon))
            {
                cmd.Parameters.AddWithValue("@email", email);
                cmd.Parameters.AddWithValue("@password", password);

                

                int count = (int)cmd.ExecuteScalar();
                return count;
            }
        }
        internal DataTable viewitem(String cid)
        {
            DataTable dt = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter("select * from product where cid=@id", sqlcon);
            adpt.SelectCommand.Parameters.AddWithValue("@id", cid);

            adpt.Fill(dt);
            return dt;
        }
        internal DataTable getview(string pid)
        {
            DataTable dt = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter("select p.* ,c.cname from product p join category c on p.cid=c.cid where pid=@pid", sqlcon);
            adpt.SelectCommand.Parameters.AddWithValue("@pid", pid);
            adpt.Fill(dt);
            sqlcon.Close();
            return dt;
        }
        internal DataTable getuserid(String cmail)
        {
            DataTable dt = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter("select userid as cid from users where email=@cmail", sqlcon);
            adpt.SelectCommand.Parameters.AddWithValue("@cmail", cmail);
            adpt.Fill(dt);
            return dt;
        }
        public void insertcart(string cid, string bdate, int status, string pid, string price, string qty, int total,string pname)
        {
            SqlCommand cmd = new SqlCommand("INSERT INTO booking1 (cid,bdate,status,pid,price,qty,total,pname)VALUES(@cid,@bdate,@status,@pid,@price,@qty,@total,@pname)", sqlcon);
            cmd.Parameters.AddWithValue("@cid", cid);
            cmd.Parameters.AddWithValue("@bdate", bdate);
            cmd.Parameters.AddWithValue("@status", status); cmd.Parameters.AddWithValue("@pid", pid); cmd.Parameters.AddWithValue("@price", price); cmd.Parameters.AddWithValue("@qty", qty); cmd.Parameters.AddWithValue("@total", total); cmd.Parameters.AddWithValue("@pname",pname);
            cmd.ExecuteNonQuery();
        }
        internal DataTable insertcart(string cid)
        {
            DataTable dt = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter("select b.*,p.* from booking1 b join product p on b.pid=p.pid where b.status = 2 and b.cid=@cid", sqlcon);
            adpt.SelectCommand.Parameters.AddWithValue("@cid", cid);

            adpt.Fill(dt);
            return dt;
        }
        public void cartdelete(string id)
        {
            SqlCommand cmd = new SqlCommand("update booking1 set status=2 where bid=@bid ", sqlcon);
            cmd.Parameters.AddWithValue("@bid", id);
            cmd.ExecuteNonQuery();
            sqlcon.Close();
        }
        public void deletebooking(string id)
        {
            SqlCommand cmd = new SqlCommand("update booking1 set status=1 where bid=@id", sqlcon);

            cmd.Parameters.AddWithValue("@id", id);
            cmd.ExecuteNonQuery();

        }

    }
}








