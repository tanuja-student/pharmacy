using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

namespace pharmacy2
{
    public partial class Users : System.Web.UI.Page
    {
        string cs = ConfigurationManager.ConnectionStrings["dbcs"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            // 🔐 ONLY ADMIN ACCESS
            if (Session["Role"] == null || Session["Role"].ToString() != "Admin")
            {
                Response.Redirect("UserLogin.aspx");
            }
        }

        protected void btnAddUser_Click(object sender, EventArgs e)
        {
            // ✅ VALIDATION
            if (txtUsername.Text.Trim() == "" ||
                txtPassword.Text.Trim() == "" ||
                ddlRole.SelectedValue == "")
            {
                lblMsg.CssClass = "msg error";
                lblMsg.Text = "⚠ Please fill all fields!";
                return;
            }

            try
            {
                using (SqlConnection con = new SqlConnection(cs))
                {
                    string query = @"INSERT INTO Users
                    (Username, Password, Role)
                    VALUES
                    (@Username, @Password, @Role)";

                    SqlCommand cmd = new SqlCommand(query, con);

                    // ✅ SAFE PARAMETERS (avoid AddWithValue)
                    cmd.Parameters.Add("@Username", SqlDbType.NVarChar, 50).Value = txtUsername.Text.Trim();
                    cmd.Parameters.Add("@Password", SqlDbType.NVarChar, 50).Value = txtPassword.Text.Trim();
                    cmd.Parameters.Add("@Role", SqlDbType.NVarChar, 20).Value = ddlRole.SelectedValue;

                    con.Open();
                    cmd.ExecuteNonQuery();
                }

                // CLEAR
                txtUsername.Text = "";
                txtPassword.Text = "";
                ddlRole.SelectedIndex = 0;

                lblMsg.CssClass = "msg success";
                lblMsg.Text = "✔ User added successfully!";
            }
            catch (Exception ex)
            {
                lblMsg.CssClass = "msg error";
                lblMsg.Text = "Error: " + ex.Message;
            }
        }
    }
}