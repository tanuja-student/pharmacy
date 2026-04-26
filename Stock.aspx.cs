using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

namespace Pharmacy
{
    public partial class Stock : System.Web.UI.Page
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
                LoadStock();
            }
        }

        void LoadStock()
        {
            using (SqlConnection con = new SqlConnection(cs))
            {
                using (SqlCommand cmd = new SqlCommand(@"
                    SELECT 
                        MedName,
                        Price,
                        ExpiryDate,

                        CASE 
                            WHEN Quantity IS NULL OR Quantity = 0 
                            THEN 'Out of Stock'
                            ELSE CAST(Quantity AS VARCHAR)
                        END AS QuantityDisplay,

                        CASE 
                            WHEN Quantity IS NULL OR Quantity = 0 
                            THEN 'Out of Stock'
                            WHEN Quantity < 10 
                            THEN 'Low Stock'
                            ELSE 'In Stock'
                        END AS StatusText,

                        CASE 
                            WHEN Quantity IS NULL OR Quantity = 0 
                            THEN 'outstock'
                            WHEN Quantity < 10 
                            THEN 'lowstock'
                            ELSE 'instock'
                        END AS StatusClass

                    FROM Medicines
                    ORDER BY MedName ASC", con))
                {
                    using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                    {
                        DataTable dt = new DataTable();
                        da.Fill(dt);

                        gvStock.DataSource = dt;
                        gvStock.DataBind();
                    }
                }
            }
        }
    }
}