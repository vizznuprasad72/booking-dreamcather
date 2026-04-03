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
        public void insertproduct(string pname, string cid, string price, string stock, byte[] image, string description, string rating)
        {
            SqlCommand cmd = new SqlCommand("INSERT INTO product(pname,cid,price,stock,image,status,description,rating)VALUES(@pname,@cid,@price,@stock,@image,1,@description,@rating)", sqlcon);
            cmd.Parameters.AddWithValue("@pname", pname);
            cmd.Parameters.AddWithValue("@cid", cid);
            cmd.Parameters.AddWithValue("@price", price);
            cmd.Parameters.AddWithValue("@stock", stock);
            cmd.Parameters.AddWithValue("@rating", rating);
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
        internal DataTable gethotdeals()
        {
            DataTable dt = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter("select * from product where status=1 and rating=5", sqlcon);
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
                SqlCommand cmd = new SqlCommand("update category set cname=@cname where cid=@id", sqlcon);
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
            SqlDataAdapter adpt = new SqlDataAdapter("select * from product where status=1", sqlcon);
            adpt.Fill(dt);
            sqlcon.Close();
            return dt;
        }
        internal DataTable getdataproductbyid(string id)
        {
            DataTable dt = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter("select * from product where pid=@id", sqlcon);
            adpt.SelectCommand.Parameters.AddWithValue("@id", id);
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
        public void updateproduct(string pname, string cid, string price, string stock, byte[] image, string description, string rating, string id)
        {
            if (image != null)
            {
                SqlCommand cmd = new SqlCommand("update product set pname=@pname,cid=@cid,price=@price,stock=@stock,image=@image,description=@description,rating=@rating where pid=@id", sqlcon);

                cmd.Parameters.AddWithValue("@pname", pname);
                cmd.Parameters.AddWithValue("@cid", cid);
                cmd.Parameters.AddWithValue("@price", price);
                cmd.Parameters.AddWithValue("@stock", stock);
                cmd.Parameters.AddWithValue("@rating", rating);
                cmd.Parameters.AddWithValue("@image", image);
                cmd.Parameters.AddWithValue("@id", id);
                cmd.Parameters.AddWithValue("@descrption", description);
                cmd.ExecuteNonQuery();
            }
            else
            {
                SqlCommand cmd = new SqlCommand("update product set pname=@pname,cid=@cid,price=@price,stock=@stock,description=@description,rating=@rating where pid=@id", sqlcon);
                cmd.Parameters.AddWithValue("@id", id);
                cmd.Parameters.AddWithValue("@pname", pname);
                cmd.Parameters.AddWithValue("@cid", cid);
                cmd.Parameters.AddWithValue("@price", price);
                cmd.Parameters.AddWithValue("@stock", stock);
                cmd.Parameters.AddWithValue("@rating", rating);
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
        public void insertcart(int cid, string pid, int price, int qty, int total)
        {
            SqlCommand cmd = new SqlCommand("INSERT INTO bookeditems (cid,status,pid,price,qty,total)VALUES(@cid,1,@pid,@price,@qty,@total)", sqlcon);
            cmd.Parameters.AddWithValue("@cid", cid); cmd.Parameters.AddWithValue("@pid", pid); cmd.Parameters.AddWithValue("@price", price); cmd.Parameters.AddWithValue("@qty", qty); cmd.Parameters.AddWithValue("@total", total);
            cmd.ExecuteNonQuery();
        }
        internal DataTable viewcart(string cid)
        {
            DataTable dt = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter("select b.*,p.* from bookeditems b join product p on b.pid=p.pid  where b.status = 1 and b.cid=@cid", sqlcon);
            adpt.SelectCommand.Parameters.AddWithValue("@cid", cid);

            adpt.Fill(dt);
            return dt;
        }
        internal decimal viewcarttotal(string cid)
        {
            DataTable dt = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter("select sum(total) from bookeditems b join product p on b.pid=p.pid where b.status = 1 and b.cid=@cid", sqlcon);
            adpt.SelectCommand.Parameters.AddWithValue("@cid", cid);
            decimal total = 0;
            adpt.Fill(dt);
            if (dt.Rows.Count > 0 && dt.Rows[0][0] != DBNull.Value)
            {
                total = Convert.ToDecimal(dt.Rows[0][0]);
            }


            return total;
        }
        public void cartdelete(string id)
        {
            SqlCommand cmd = new SqlCommand("update bookeditems set status=2 where bitemid=@bid ", sqlcon);
            cmd.Parameters.AddWithValue("@bid", id);
            cmd.ExecuteNonQuery();
            sqlcon.Close();
        }
        public void deletebooking(string id)
        {
            SqlCommand cmd = new SqlCommand("update bookeditems set status=5 where bitemid=@id", sqlcon);

            cmd.Parameters.AddWithValue("@id", id);
            cmd.ExecuteNonQuery();

        }
        public void updatebooking(string cid, string bid)
        {
            SqlCommand cmd = new SqlCommand("update bookeditems set status=2,bid=@bid where status=1 and cid=@cid", sqlcon);
            SqlCommand cmd2 = new SqlCommand("update booking1 set status=2 where bid=@bid", sqlcon);
            cmd.Parameters.AddWithValue("@bid", bid);
            cmd.Parameters.AddWithValue("@cid", cid);
            cmd2.Parameters.AddWithValue("@bid", bid);
            cmd.ExecuteNonQuery();
            cmd2.ExecuteNonQuery();
        }
        public void updatebookingpay(string bid)
        {
            SqlCommand cmd = new SqlCommand("update booking1 set status=3 where bid=@bid ", sqlcon);
            SqlCommand cmd2 = new SqlCommand("update bookeditems set status=3 where bid=@bid", sqlcon);
            cmd.Parameters.AddWithValue("@bid", bid);
            cmd2.Parameters.AddWithValue("@bid", bid);
            cmd.ExecuteNonQuery();
            cmd2.ExecuteNonQuery();
        }
        public int countcart(string cusid)
        {
            sqlcon.Close();
            sqlcon.Open();
            SqlCommand cmd = new SqlCommand("select count(*) from bookeditems where cid=@cusid and status=1", sqlcon);
            cmd.Parameters.AddWithValue("@cusid", cusid);
            int cartcount = int.Parse(cmd.ExecuteScalar().ToString());
            sqlcon.Close();
            return cartcount;
        }
        public void insertbilling(string firstname, string lastname, string address, string apartment, string town, string state, string pin, string phone, string bid)
        {
            SqlCommand cmd = new SqlCommand("INSERT INTO billing (firstname,lastname,address,apartment,town,state,pin,phone,bid)VALUES(@firstname,@lastname,@address,@apartment,@town,@state,@pin,@phone,@bid)", sqlcon);
            cmd.Parameters.AddWithValue("@firstname", firstname);
            cmd.Parameters.AddWithValue("@lastname", lastname);
            cmd.Parameters.AddWithValue("@address", address);
            cmd.Parameters.AddWithValue("@apartment", apartment);
            cmd.Parameters.AddWithValue("@town", town);
            cmd.Parameters.AddWithValue("@state", state);
            cmd.Parameters.AddWithValue("@pin", pin);
            cmd.Parameters.AddWithValue("@phone", phone);
            cmd.Parameters.AddWithValue("@bid", bid);
            cmd.ExecuteNonQuery();
        }

        internal DataTable getdatabydate(String cdate)
        {
            DataTable dt = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter("select b.*,p.pname,bi.* from booking1 b  join bookeditems bi on b.bid=bi.bid join product p on bi.pid=p.pid  where b.bdate=@cdate AND b.status=3", sqlcon);
            adpt.SelectCommand.Parameters.AddWithValue("@cdate", cdate);
            adpt.Fill(dt);
            return dt;

        }
        internal DataTable getdatabydate1()
        {
            DataTable dt = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter("select b.*,p.pname,bi.* from booking1 b  join bookeditems bi on b.bid=bi.bid join product p on bi.pid=p.pid  where b.status=3", sqlcon);
            adpt.Fill(dt);
            return dt;

        }
        internal DataTable productreport(string id)
        {
            DataTable dt = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter("select * from product where cid=@cid and status=1", sqlcon);
            adpt.SelectCommand.Parameters.AddWithValue("@cid", id);
            adpt.Fill(dt);
            return dt;
        }
        public DataTable getMoviebySearch(String keyword)
        {
            string query = "SELECT cname,cid FROM category WHERE cname LIKE @search + '%' ORDER BY cname";
            SqlCommand cmd = new SqlCommand(query, sqlcon);
            cmd.Parameters.AddWithValue("@search", keyword);
            SqlDataAdapter adapter = new SqlDataAdapter(cmd);
            DataTable dt = new DataTable();
            adapter.Fill(dt);
            return dt;
        }
        internal DataTable custproductreport(string id, string cusid)
        {
            DataTable dt = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter("select b.*,p.pname,bi.* from booking1 b  join bookeditems bi on b.bid=bi.bid join product p on bi.pid=p.pid where p.cid=@cid and (b.status=3 or b.status=2) AND b.cid=@cusid", sqlcon);
            adpt.SelectCommand.Parameters.AddWithValue("@cid", id);
            adpt.SelectCommand.Parameters.AddWithValue("@cusid", cusid);
            adpt.Fill(dt);
            return dt;
        }

        internal DataTable getcustdatabydate(String bdate, string cusid)
        {
            DataTable dt = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter("select b.*,p.pname,bi.* from booking1 b join bookeditems bi on b.bid=bi.bid join product p on bi.pid=p.pid  where b.bdate=@bdate AND (b.status=2 or b.status=3) AND b.cid=@cusid", sqlcon);
            adpt.SelectCommand.Parameters.AddWithValue("@bdate", bdate);
            adpt.SelectCommand.Parameters.AddWithValue("@cusid", cusid);
            adpt.Fill(dt);
            return dt;
        }
        public void insertfeedback(string cusid, string feed)
        {
            SqlCommand cmd = new SqlCommand("Insert into feedback(feed,cusid,status)values(@feed,@cusid,1)", sqlcon);
            cmd.Parameters.AddWithValue("@feed", feed);
            cmd.Parameters.AddWithValue("@cusid", cusid);

            cmd.ExecuteNonQuery();

        }
        internal DataTable cartbooking(string cid)
        {
            SqlDataAdapter adpt = new SqlDataAdapter("select p.image,p.pname,b.*,bi.* from booking1 b join bookeditems bi on b.bid=bi.bid  join product p on p.pid=bi.pid  where bi.status=3 and b.cid=@cid", sqlcon);
            adpt.SelectCommand.Parameters.AddWithValue("@cid", cid);
            DataTable dt = new DataTable();
            adpt.Fill(dt);
            return dt;
        }
        public void bookingdelete(string bid)
        {
            SqlCommand cmd = new SqlCommand("update bookeditems set status= 4 where  bitemid=@bid ", sqlcon);

            cmd.Parameters.AddWithValue("@bid", bid);
            cmd.ExecuteNonQuery();

        }
        internal DataTable cancelledtproductreport(string regid)
        {
            DataTable dt = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter("select b.*,bi.*,p.pname from booking1 b  join bookeditems bi on b.bid=bi.bid  join product p on bi.pid=p.pid where bi.status=4 and b.cid=@regid", sqlcon);
            adpt.SelectCommand.Parameters.AddWithValue("@regid", regid);
            adpt.Fill(dt);
            return dt;
        }
        public DataTable GetUserProfile(int userid)
        {
            SqlCommand cmd = new SqlCommand("SELECT fullname, email, phoneno FROM Users WHERE userid=@userid", sqlcon);
            cmd.Parameters.AddWithValue("@userid", userid);

            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataTable dt = new DataTable();
            da.Fill(dt);

            return dt;
        }

        public void UpdateUserProfile(int userid, string fullname, string email, string phoneno)
        {
            SqlCommand cmd = new SqlCommand("UPDATE Users SET fullname=@fullname, email=@email, phoneno=@phoneno WHERE userid=@userid", sqlcon);
            cmd.Parameters.AddWithValue("@fullname", fullname);
            cmd.Parameters.AddWithValue("@email", email);
            cmd.Parameters.AddWithValue("@phoneno", phoneno);
            cmd.Parameters.AddWithValue("@userid", userid);
            
            cmd.ExecuteNonQuery();
            sqlcon.Close();
        }
        public int InsertBooking(int cid, DateTime bdate, string total)
        {
            int bookid = 0;
            string query = "INSERT INTO booking1 (cid,bdate, status,total) OUTPUT INSERTED.bid VALUES (@cid,@bdate, 1,@total)";

            using (SqlCommand cmd = new SqlCommand(query, sqlcon))
            {
                cmd.Parameters.AddWithValue("@cid", cid);
                cmd.Parameters.AddWithValue("@bdate", bdate);
                cmd.Parameters.AddWithValue("@total", total);
                bookid = Convert.ToInt32(cmd.ExecuteScalar());
            }

            return bookid;
        }
        public DataTable GetBookingDetails(int bid)
        {
            SqlDataAdapter da = new SqlDataAdapter("SELECT bid, bdate, status, total FROM booking1 WHERE bid=@bid", sqlcon);
            da.SelectCommand.Parameters.AddWithValue("@bid", bid);
            DataTable dt = new DataTable();
            da.Fill(dt);
            return dt;
        }

        // Get Address by Booking ID
        public DataTable GetAddress(int bid)
        {
            SqlDataAdapter da = new SqlDataAdapter("SELECT * FROM billing WHERE bid=@bid", sqlcon);
            da.SelectCommand.Parameters.AddWithValue("@bid", bid);
            DataTable dt = new DataTable();
            da.Fill(dt);
            return dt;
        }

        // Get Booked Items
        public DataTable GetBookedItems(int bid)
        {
            SqlDataAdapter da = new SqlDataAdapter("SELECT p.pname, b.qty, b.price, b.total FROM bookeditems b join product p on b.pid=p.pid WHERE b.bid=@bid", sqlcon);
            da.SelectCommand.Parameters.AddWithValue("@bid", bid);
            DataTable dt = new DataTable();
            da.Fill(dt);
            return dt;
        }

        public int GetTotalBookings()
        {
            SqlCommand cmd = new SqlCommand("SELECT COUNT(*) FROM booking1", sqlcon);
            int total = (int)cmd.ExecuteScalar();
            return total;
        }

        // Get total customers
        public int GetTotalCustomers()
        {
            SqlCommand cmd = new SqlCommand("SELECT COUNT(*) FROM Users", sqlcon);
            int total = (int)cmd.ExecuteScalar();
            return total;
        }

        // Get total revenue
        public int GetTotalRevenue()
        {
            SqlCommand cmd = new SqlCommand("SELECT ISNULL(SUM(total),0) FROM booking1", sqlcon);
            int revenue = (int)cmd.ExecuteScalar();
            return revenue;
        }

        // Get monthly booking report
        public DataTable GetMonthlyBookings()
        {
            SqlCommand cmd = new SqlCommand(@"
                SELECT FORMAT(b.bdate, 'MMM') AS Month,
       COUNT(bi.bid) AS TotalBookings
FROM booking1 b
JOIN bookeditems bi ON b.bid = bi.bid
GROUP BY FORMAT(b.bdate, 'MMM'), DATEPART(MONTH, b.bdate)
ORDER BY DATEPART(MONTH, b.bdate);
", sqlcon);

            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataTable dt = new DataTable();
            da.Fill(dt);
            return dt;
        }

        // Get status-wise report
        public DataTable GetStatusReport()
        {
            SqlCommand cmd = new SqlCommand(@"
                SELECT status, COUNT(*) AS Total 
                FROM bookeditems
                GROUP BY status", sqlcon);

            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataTable dt = new DataTable();
            da.Fill(dt);
            return dt;
        }
        internal DataTable getfeedbacks()
        {
            DataTable dt = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter("select f.*,u.email,u.fullname from feedback f join Users u on u.userid=f.cusid", sqlcon);
            adpt.Fill(dt);
            return dt;
        }
        internal DataTable getquantity(string pid)
        {

            SqlDataAdapter cmd = new SqlDataAdapter("select stock from product where pid=@pid", sqlcon);
            cmd.SelectCommand.Parameters.AddWithValue("@pid", pid);
            DataTable dt = new DataTable();
            cmd.Fill(dt);
            return dt;
        }
        public void updateqty(string pid, int qty)
        {
            SqlCommand cmd = new SqlCommand("update product set stock=stock-@qty where pid=@pid", sqlcon);
            cmd.Parameters.AddWithValue("@qty", qty);
            cmd.Parameters.AddWithValue("@pid", pid);
            cmd.ExecuteNonQuery();
        }
        public int getqty(string pid)
        {
            SqlCommand cmd = new SqlCommand("select qty from bookeditems where bitemid=@pid", sqlcon);
            cmd.Parameters.AddWithValue("@pid", pid);
            int stock = (int)cmd.ExecuteScalar();
            return stock;
        }
        public int getpid(string pid)
        {
            SqlCommand cmd = new SqlCommand("select pid from bookeditems where bitemid=@pid", sqlcon);
            cmd.Parameters.AddWithValue("@pid", pid);
            int prid = (int)cmd.ExecuteScalar();
            return prid;
        }
        public void updateqty2(int qty, int pid)
        {
            SqlCommand cmd = new SqlCommand("update product set stock=stock+@qty where pid=@pid", sqlcon);
            cmd.Parameters.AddWithValue("@qty", qty);
            cmd.Parameters.AddWithValue("@pid", pid);
            cmd.ExecuteNonQuery();
        }
        public DataTable GetAllCustomers()
        {
            DataTable dt = new DataTable();
                string query = "SELECT userid, fullname, email, phoneno FROM Users";
                using (SqlCommand cmd = new SqlCommand(query, sqlcon))
                {
                    try
                    {
                        //con.Open();
                        SqlDataAdapter da = new SqlDataAdapter(cmd);
                        da.Fill(dt);
                    }
                    catch (Exception ex)
                    {
                        // Handle exceptions
                        throw new Exception("Error fetching customer data: " + ex.Message);
                    }
                }
            return dt;

            
        }
    }
}








