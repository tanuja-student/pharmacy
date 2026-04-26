using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

namespace Pharmacy
{
    public partial class Login : System.Web.UI.Page
    {
        string cs = ConfigurationManager.ConnectionStrings["dbcs"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            txtPassword.Attributes["value"] = txtPassword.Text;

            if (!IsPostBack)
            {
                divRegister.Visible = false;
            }
        }

        protected void chkShow_CheckedChanged(object sender, EventArgs e)
        {
            if (chkShow.Checked)
                txtPassword.TextMode = System.Web.UI.WebControls.TextBoxMode.SingleLine;
            else
                txtPassword.TextMode = System.Web.UI.WebControls.TextBoxMode.Password;

            txtPassword.Attributes["value"] = txtPassword.Text;
        }

        protected void ddlRole_SelectedIndexChanged(object sender, EventArgs e)
        {
            divRegister.Visible = (ddlRole.SelectedValue == "User");
            txtPassword.Attributes["value"] = txtPassword.Text;
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            if (txtUsername.Text.Trim() == "" ||
                txtPassword.Text.Trim() == "" ||
                ddlRole.SelectedValue == "")
            {
                lblMsg.Text = "Please fill all fields!";
                lblMsg.ForeColor = System.Drawing.Color.Red;
                return;
            }

            using (SqlConnection con = new SqlConnection(cs))
            {
                con.Open();

                // ✅ UPDATED QUERY (ROLE ADDED)
                string query = "SELECT Role FROM Users WHERE Username=@u AND Password=@p AND Role=@r";

                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    // ✅ EXISTING PARAMETERS
                    cmd.Parameters.Add("@u", SqlDbType.NVarChar, 50).Value = txtUsername.Text.Trim();
                    cmd.Parameters.Add("@p", SqlDbType.NVarChar, 50).Value = txtPassword.Text.Trim();

                    // ✅ NEW PARAMETER (ROLE)
                    cmd.Parameters.Add("@r", SqlDbType.NVarChar, 20).Value = ddlRole.SelectedValue;

                    object result = cmd.ExecuteScalar();

                    if (result != null)
                    {
                        string dbRole = result.ToString();

                        Session["User"] = txtUsername.Text.Trim();
                        Session["Role"] = dbRole;

                        if (dbRole == "Admin")
                            Session["admin"] = true;

                        lblMsg.Text = "Login Successful!";
                        lblMsg.ForeColor = System.Drawing.Color.Green;

                        if (dbRole == "Admin")
                        {
                            Response.Redirect("AdminDashboard.aspx", false);
                            Context.ApplicationInstance.CompleteRequest();
                        }
                        else
                        {
                            Response.Redirect("UserDashboard.aspx", false);
                            Context.ApplicationInstance.CompleteRequest();
                        }
                    }
                    else
                    {
                        // ✅ UPDATED MESSAGE
                        lblMsg.Text = "Invalid Username, Password or Role!";
                        lblMsg.ForeColor = System.Drawing.Color.Red;
                    }
                }
            }
        }
    }
}