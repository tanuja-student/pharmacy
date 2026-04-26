using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

namespace Pharmacy
{
    public partial class Sales : System.Web.UI.Page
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
                LoadSales();
            }
        }

        void LoadSales()
        {
            using (SqlConnection con = new SqlConnection(cs))
            {
                con.Open();

                // LOAD SALES
                using (SqlCommand cmd = new SqlCommand(
                    "SELECT CustomerName, TotalAmount, SaleDate FROM Sales ORDER BY SaleDate ASC", con))
                {
                    using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                    {
                        DataTable dt = new DataTable();
                        da.Fill(dt);

                        gvSales.DataSource = dt;
                        gvSales.DataBind();
                    }
                }

                // TOTAL SALES
                using (SqlCommand cmdTotal = new SqlCommand(
                    "SELECT SUM(TotalAmount) FROM Sales", con))
                {
                    object result = cmdTotal.ExecuteScalar();

                    decimal total = 0;

                    if (result != DBNull.Value)
                        total = Convert.ToDecimal(result);

                    lblTotalSales.Text = "Total Sales: ₹ " + total;
                }
            }
        }
    }
}