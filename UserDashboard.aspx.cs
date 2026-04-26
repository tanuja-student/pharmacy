using System;
using System.Data.SqlClient;
using System.Configuration;
using System.Text;

namespace Pharmacy
{
    public partial class Dashboard : System.Web.UI.Page
    {
        string cs = ConfigurationManager.ConnectionStrings["dbcs"].ConnectionString;

        public string salesLabels = "";
        public string salesData = "";

        public string stockLabels = "";
        public string stockData = "";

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
                LoadSalesChart();
                LoadStockChart();
            }
        }

        // 📊 SALES CHART (Last 5 Days)
        private void LoadSalesChart()
        {
            using (SqlConnection con = new SqlConnection(cs))
            {
                SqlCommand cmd = new SqlCommand(
                    "SELECT TOP 5 CONVERT(varchar, SaleDate, 106) as Date, TotalAmount " +
                    "FROM Sales ORDER BY SaleDate DESC",
                    con);

                con.Open();
                SqlDataReader dr = cmd.ExecuteReader();

                StringBuilder lbl = new StringBuilder();
                StringBuilder data = new StringBuilder();

                while (dr.Read())
                {
                    lbl.Append("'" + dr["Date"].ToString() + "',");
                    data.Append(dr["TotalAmount"].ToString() + ",");
                }

                salesLabels = lbl.ToString().TrimEnd(',');
                salesData = data.ToString().TrimEnd(',');
            }
        }

        // 📦 STOCK CHART
        private void LoadStockChart()
        {
            using (SqlConnection con = new SqlConnection(cs))
            {
                SqlCommand cmd = new SqlCommand(
                    "SELECT " +
                    "SUM(CASE WHEN Quantity <= 10 THEN 1 ELSE 0 END) AS LowStock, " +
                    "SUM(CASE WHEN Quantity > 10 THEN 1 ELSE 0 END) AS Available " +
                    "FROM Medicines",
                    con);

                con.Open();
                SqlDataReader dr = cmd.ExecuteReader();

                if (dr.Read())
                {
                    stockLabels = "'Low Stock','Available'";
                    stockData = dr["LowStock"] + "," + dr["Available"];
                }
            }
        }
    }
}