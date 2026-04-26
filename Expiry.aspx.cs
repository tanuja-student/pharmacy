using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI.WebControls;

namespace pharmacy2
{
    public partial class Expiry : System.Web.UI.Page
    {
        string cs = ConfigurationManager.ConnectionStrings["dbcs"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            // ADMIN SECURITY
            if (Session["Role"] == null || Session["Role"].ToString() != "Admin")
            {
                Response.Redirect("UserLogin.aspx");
            }

            if (!IsPostBack)
            {
                LoadExpiryData();
            }
        }

        void LoadExpiryData()
        {
            using (SqlConnection con = new SqlConnection(cs))
            {
                string query = @"
                SELECT 
                    MedID,
                    MedName,
                    Company,

                    DATEADD(YEAR,1,AddedDate) AS ExpiryDate,

                    CASE 
                        WHEN DATEADD(YEAR,1,AddedDate) < GETDATE() THEN 'Expired'
                        WHEN DATEADD(YEAR,1,AddedDate) <= DATEADD(DAY,30,GETDATE()) THEN 'Near Expiry'
                        ELSE 'Safe'
                    END AS Status

                FROM Medicines
                WHERE DATEADD(YEAR,1,AddedDate) <= DATEADD(DAY,30,GETDATE())
                ORDER BY ExpiryDate ASC";

                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                    {
                        DataTable dt = new DataTable();
                        da.Fill(dt);

                        gvExpiry.DataSource = dt;
                        gvExpiry.DataBind();
                    }
                }
            }
        }

        // ROW COLOR LOGIC
        protected void gvExpiry_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType == DataControlRowType.DataRow)
            {
                string status = e.Row.Cells[4].Text;

                if (status == "Expired")
                {
                    e.Row.CssClass = "expired";
                }
                else if (status == "Near Expiry")
                {
                    e.Row.CssClass = "near";
                }
                else
                {
                    e.Row.CssClass = "safe";
                }
            }
        }
    }
}