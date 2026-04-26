using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

namespace pharmacy2
{
    public partial class AddMedicine : System.Web.UI.Page
    {
        string cs = ConfigurationManager.ConnectionStrings["dbcs"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["Role"] == null || Session["Role"].ToString() != "Admin")
            {
                Response.Redirect("UserLogin.aspx");
            }
        }

        protected void btnAdd_Click(object sender, EventArgs e)
        {
            if (txtMedName.Text == "" ||
                txtCompany.Text == "" ||
                txtPrice.Text == "" ||
                txtQuantity.Text == "" ||
                txtAddedDate.Text == "")
            {
                lblMsg.CssClass = "error";
                lblMsg.Text = "⚠ Please fill all fields!";
                return;
            }

            decimal price;
            int qty;
            DateTime addedDate;
            DateTime expiryDate;

            if (!decimal.TryParse(txtPrice.Text, out price))
            {
                lblMsg.CssClass = "error";
                lblMsg.Text = "⚠ Invalid price!";
                return;
            }

            if (!int.TryParse(txtQuantity.Text, out qty))
            {
                lblMsg.CssClass = "error";
                lblMsg.Text = "⚠ Invalid quantity!";
                return;
            }

            if (!DateTime.TryParse(txtAddedDate.Text, out addedDate))
            {
                lblMsg.CssClass = "error";
                lblMsg.Text = "⚠ Invalid added date!";
                return;
            }

            try
            {
                expiryDate = addedDate.AddYears(1);

                using (SqlConnection con = new SqlConnection(cs))
                {
                    string query = @"INSERT INTO Medicines
                    (MedName, Company, Price, Quantity, AddedDate, ExpiryDate)
                    VALUES
                    (@MedName, @Company, @Price, @Quantity, @AddedDate, @ExpiryDate)";

                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        // ✅ FIXED PARAMETERS
                        cmd.Parameters.Add("@MedName", SqlDbType.NVarChar, 100).Value = txtMedName.Text.Trim();
                        cmd.Parameters.Add("@Company", SqlDbType.NVarChar, 100).Value = txtCompany.Text.Trim();
                        cmd.Parameters.Add("@Price", SqlDbType.Decimal).Value = price;
                        cmd.Parameters.Add("@Quantity", SqlDbType.Int).Value = qty;
                        cmd.Parameters.Add("@AddedDate", SqlDbType.DateTime).Value = addedDate;
                        cmd.Parameters.Add("@ExpiryDate", SqlDbType.DateTime).Value = expiryDate;

                        con.Open();
                        cmd.ExecuteNonQuery();
                    }
                }

                txtMedName.Text = "";
                txtCompany.Text = "";
                txtPrice.Text = "";
                txtQuantity.Text = "";
                txtAddedDate.Text = "";

                lblMsg.CssClass = "success";
                lblMsg.Text = "✔ Medicine added successfully!";
            }
            catch (Exception ex)
            {
                lblMsg.CssClass = "error";
                lblMsg.Text = "Error: " + ex.Message;
            }
        }
    }
}