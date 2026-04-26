using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

namespace pharmacy2
{
    public partial class ViewUsers : System.Web.UI.Page
    {
        string cs = ConfigurationManager.ConnectionStrings["dbcs"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            // 🔐 ONLY ADMIN ACCESS
            if (Session["Role"] == null || Session["Role"].ToString() != "Admin")
            {
                Response.Redirect("UserLogin.aspx");
            }

            if (!IsPostBack)
            {
                LoadUsers();
            }
        }

        // 🔄 LOAD USERS
        void LoadUsers()
        {
            using (SqlConnection con = new SqlConnection(cs))
            {
                SqlDataAdapter da = new SqlDataAdapter("SELECT * FROM Users", con);
                DataTable dt = new DataTable();
                da.Fill(dt);

                gvUsers.DataSource = dt;
                gvUsers.DataBind();
            }
        }

        // ✏️ EDIT
        protected void gvUsers_RowEditing(object sender, System.Web.UI.WebControls.GridViewEditEventArgs e)
        {
            gvUsers.EditIndex = e.NewEditIndex;
            LoadUsers();
        }

        // ❌ CANCEL
        protected void gvUsers_RowCancelingEdit(object sender, System.Web.UI.WebControls.GridViewCancelEditEventArgs e)
        {
            gvUsers.EditIndex = -1;
            LoadUsers();
        }

        // ✔ UPDATE
        protected void gvUsers_RowUpdating(object sender, System.Web.UI.WebControls.GridViewUpdateEventArgs e)
        {
            int id = Convert.ToInt32(gvUsers.DataKeys[e.RowIndex].Value);

            string username = ((System.Web.UI.WebControls.TextBox)
                gvUsers.Rows[e.RowIndex].Cells[1].Controls[0]).Text;

            var ddl = (System.Web.UI.WebControls.DropDownList)
                gvUsers.Rows[e.RowIndex].FindControl("ddlEditRole");

            string role = ddl.SelectedValue;

            using (SqlConnection con = new SqlConnection(cs))
            {
                string query = "UPDATE Users SET Username=@u, Role=@r WHERE UserID=@id";

                SqlCommand cmd = new SqlCommand(query, con);

                // ✅ SAFE PARAMETERS
                cmd.Parameters.Add("@u", SqlDbType.NVarChar, 50).Value = username;
                cmd.Parameters.Add("@r", SqlDbType.NVarChar, 20).Value = role;
                cmd.Parameters.Add("@id", SqlDbType.Int).Value = id;

                con.Open();
                cmd.ExecuteNonQuery();
            }

            gvUsers.EditIndex = -1;
            LoadUsers();
        }

        // 🗑 DELETE
        protected void gvUsers_RowDeleting(object sender, System.Web.UI.WebControls.GridViewDeleteEventArgs e)
        {
            int id = Convert.ToInt32(gvUsers.DataKeys[e.RowIndex].Value);

            using (SqlConnection con = new SqlConnection(cs))
            {
                SqlCommand cmd = new SqlCommand("DELETE FROM Users WHERE UserID=@id", con);

                // ✅ SAFE PARAMETER
                cmd.Parameters.Add("@id", SqlDbType.Int).Value = id;

                con.Open();
                cmd.ExecuteNonQuery();
            }

            LoadUsers();
        }

        // 🔽 SET DROPDOWN VALUE
        protected void gvUsers_RowDataBound(object sender, System.Web.UI.WebControls.GridViewRowEventArgs e)
        {
            if (e.Row.RowType == System.Web.UI.WebControls.DataControlRowType.DataRow &&
                (e.Row.RowState & System.Web.UI.WebControls.DataControlRowState.Edit) > 0)
            {
                var ddl = (System.Web.UI.WebControls.DropDownList)e.Row.FindControl("ddlEditRole");

                if (ddl != null)
                {
                    string role = e.Row.Cells[2].Text;

                    if (ddl.Items.FindByValue(role) != null)
                    {
                        ddl.SelectedValue = role;
                    }
                }
            }
        }
    }
}