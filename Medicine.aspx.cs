using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace pharmacy2
{
    public partial class Medicine : System.Web.UI.Page
    {
        string cs = ConfigurationManager.ConnectionStrings["dbcs"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            // 🔐 SECURE LOGIN CHECK
            if (Session["Role"] == null)
            {
                Response.Redirect("UserLogin.aspx", false);
                Context.ApplicationInstance.CompleteRequest();
                return;
            }

            if (!IsPostBack)
            {
                LoadMedicine();
            }
        }

        // LOAD DATA
        void LoadMedicine()
        {
            using (SqlConnection con = new SqlConnection(cs))
            {
                using (SqlCommand cmd = new SqlCommand(
                    "SELECT MedId, MedName, Company, Price, Quantity, AddedDate, ExpiryDate FROM Medicines", con))
                {
                    using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                    {
                        DataTable dt = new DataTable();
                        da.Fill(dt);

                        gvMedicineUser.DataSource = dt;
                        gvMedicineUser.DataBind();
                    }
                }
            }
        }

        // SEARCH
        protected void btnSearch_Click(object sender, EventArgs e)
        {
            using (SqlConnection con = new SqlConnection(cs))
            {
                using (SqlCommand cmd = new SqlCommand(
                    "SELECT MedId, MedName, Company, Price, Quantity, AddedDate, ExpiryDate FROM Medicines WHERE MedName LIKE @name", con))
                {
                    // ✅ SAFE PARAMETER
                    cmd.Parameters.Add("@name", SqlDbType.NVarChar, 100).Value = "%" + txtSearch.Text.Trim() + "%";

                    using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                    {
                        DataTable dt = new DataTable();
                        da.Fill(dt);

                        gvMedicineUser.DataSource = dt;
                        gvMedicineUser.DataBind();
                    }
                }
            }
        }

        // SAFE STATUS (NO ERROR)
        protected void gvMedicine_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType == DataControlRowType.DataRow)
            {
                Label lblStatus = (Label)e.Row.FindControl("lblStatus");

                int qty = 0;
                object qtyObj = DataBinder.Eval(e.Row.DataItem, "Quantity");
                if (qtyObj != DBNull.Value)
                    int.TryParse(qtyObj.ToString(), out qty);

                DateTime expiry = DateTime.MaxValue;
                object expObj = DataBinder.Eval(e.Row.DataItem, "ExpiryDate");

                if (expObj != DBNull.Value)
                    DateTime.TryParse(expObj.ToString(), out expiry);

                if (expObj != DBNull.Value && expiry < DateTime.Today)
                {
                    lblStatus.Text = "Expired";
                    lblStatus.CssClass = "expired";
                    e.Row.BackColor = System.Drawing.Color.MistyRose;
                }
                else if (qty > 0)
                {
                    lblStatus.Text = "Available";
                    lblStatus.CssClass = "available";
                }
                else
                {
                    lblStatus.Text = "Out of Stock";
                    lblStatus.CssClass = "out";
                }
            }
        }
    }
}