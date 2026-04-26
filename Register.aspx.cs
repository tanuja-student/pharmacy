using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace pharmacy2
{
    public partial class Register : System.Web.UI.Page
    {
        string cs = ConfigurationManager.ConnectionStrings["dbcs"].ConnectionString;

        protected void btnRegister_Click(object sender, EventArgs e)
        {
            try
            {
                using (SqlConnection con = new SqlConnection(cs))
                {
                    // ✅ ROLE ADDED HERE
                    string query = @"INSERT INTO Users 
                    (FullName, Username, Email, Password, Gender, Mobile, Address, Role) 
                    VALUES 
                    (@Name,@User,@Email,@Pass,@Gender,@Mobile,@Address,'User')";

                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        // ✅ SAME PARAMETERS (NO CHANGE)
                        cmd.Parameters.Add("@Name", SqlDbType.NVarChar, 100).Value = txtName.Text.Trim();
                        cmd.Parameters.Add("@User", SqlDbType.NVarChar, 50).Value = txtUsername.Text.Trim();
                        cmd.Parameters.Add("@Email", SqlDbType.NVarChar, 100).Value = txtEmail.Text.Trim();
                        cmd.Parameters.Add("@Pass", SqlDbType.NVarChar, 50).Value = txtPassword.Text.Trim();
                        cmd.Parameters.Add("@Gender", SqlDbType.NVarChar, 10).Value = ddlGender.SelectedValue;
                        cmd.Parameters.Add("@Mobile", SqlDbType.NVarChar, 15).Value = txtMobile.Text.Trim();
                        cmd.Parameters.Add("@Address", SqlDbType.NVarChar, 200).Value = txtAddress.Text.Trim();

                        con.Open();
                        int i = cmd.ExecuteNonQuery();

                        if (i > 0)
                        {
                            Response.Redirect("UserLogin.aspx");
                        }
                        else
                        {
                            lblMsg.ForeColor = System.Drawing.Color.Red;
                            lblMsg.Text = "Registration Failed!";
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                lblMsg.ForeColor = System.Drawing.Color.Red;
                lblMsg.Text = ex.Message;
            }
        }
    }
}