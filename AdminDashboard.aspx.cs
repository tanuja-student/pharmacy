using System;
using System.Data.SqlClient;
using System.Configuration;

namespace pharmacy2
{
    public partial class AdminDashboard : System.Web.UI.Page
    {
        string cs = ConfigurationManager.ConnectionStrings["dbcs"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["Role"] == null || Session["Role"].ToString() != "Admin")
            {
                Response.Redirect("UserLogin.aspx");
            }

            if (!IsPostBack)
            {
                LoadDashboard();
            }
        }

        void LoadDashboard()
        {
            using (SqlConnection con = new SqlConnection(cs))
            {
                con.Open();

                SqlCommand cmd1 = new SqlCommand("SELECT COUNT(*) FROM Medicines", con);
                lblMed.Text = cmd1.ExecuteScalar().ToString();

                SqlCommand cmd2 = new SqlCommand("SELECT COUNT(*) FROM Users", con);
                lblUsers.Text = cmd2.ExecuteScalar().ToString();

                SqlCommand cmd3 = new SqlCommand("SELECT COUNT(*) FROM Medicines WHERE Quantity < 10", con);
                lblStock.Text = cmd3.ExecuteScalar().ToString();

                SqlCommand cmd4 = new SqlCommand("SELECT COUNT(*) FROM Medicines WHERE ExpiryDate < GETDATE()", con);
                lblExpiry.Text = cmd4.ExecuteScalar().ToString();

                int expiredCount = 0;
                int nearExpiryCount = 0;

                SqlCommand cmd5 = new SqlCommand("SELECT AddedDate FROM Medicines", con);
                SqlDataReader dr = cmd5.ExecuteReader();

                while (dr.Read())
                {
                    DateTime added = Convert.ToDateTime(dr["AddedDate"]);
                    DateTime expiry = added.AddYears(1);

                    int daysLeft = (expiry - DateTime.Now).Days;

                    if (daysLeft < 0)
                        expiredCount++;
                    else if (daysLeft <= 30)
                        nearExpiryCount++;
                }

                dr.Close();

                if (expiredCount > 0 || nearExpiryCount > 0)
                {
                    string script =
                        "setTimeout(function(){ showExpiryPopup(" +
                        expiredCount + "," + nearExpiryCount + "); }, 500);";

                    ClientScript.RegisterStartupScript(this.GetType(),
                        "popup",
                        script,
                        true);
                }
            }
        }
    }
}