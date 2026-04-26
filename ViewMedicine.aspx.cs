using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI.WebControls;

namespace pharmacy2
{
    public partial class ViewMedicine : System.Web.UI.Page
    {
        string cs = ConfigurationManager.ConnectionStrings["dbcs"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["Role"] == null || Session["Role"].ToString() != "Admin")
            {
                Response.Redirect("UserLogin.aspx");
            }

            if (!IsPostBack)
            {
                LoadData();
            }
        }

        void LoadData()
        {
            using (SqlConnection con = new SqlConnection(cs))
            {
                SqlDataAdapter da = new SqlDataAdapter(
                    "SELECT MedID, MedName, Company, Price, Quantity, AddedDate FROM Medicines", con);

                DataTable dt = new DataTable();
                da.Fill(dt);

                gvMedicine.DataSource = dt;
                gvMedicine.DataBind();
            }
        }

        protected void gvMedicine_RowEditing(object sender, GridViewEditEventArgs e)
        {
            gvMedicine.EditIndex = e.NewEditIndex;
            LoadData();
        }

        protected void gvMedicine_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            gvMedicine.EditIndex = -1;
            LoadData();
        }

        protected void gvMedicine_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            int id = Convert.ToInt32(gvMedicine.DataKeys[e.RowIndex].Value);
            GridViewRow row = gvMedicine.Rows[e.RowIndex];

            string name = ((TextBox)row.FindControl("txtName")).Text;
            string company = ((TextBox)row.FindControl("txtCompany")).Text;
            decimal price = Convert.ToDecimal(((TextBox)row.FindControl("txtPrice")).Text);
            int qty = Convert.ToInt32(((TextBox)row.FindControl("txtQty")).Text);
            DateTime added = Convert.ToDateTime(((TextBox)row.FindControl("txtAdded")).Text);

            using (SqlConnection con = new SqlConnection(cs))
            {
                con.Open();

                using (SqlCommand cmd = new SqlCommand(@"UPDATE Medicines SET
                    MedName=@n,
                    Company=@c,
                    Price=@p,
                    Quantity=@q,
                    AddedDate=@a
                    WHERE MedID=@id", con))
                {
                    // ✅ FIXED PARAMETERS
                    cmd.Parameters.Add("@n", SqlDbType.NVarChar, 100).Value = name.Trim();
                    cmd.Parameters.Add("@c", SqlDbType.NVarChar, 100).Value = company.Trim();
                    cmd.Parameters.Add("@p", SqlDbType.Decimal).Value = price;
                    cmd.Parameters.Add("@q", SqlDbType.Int).Value = qty;
                    cmd.Parameters.Add("@a", SqlDbType.DateTime).Value = added;
                    cmd.Parameters.Add("@id", SqlDbType.Int).Value = id;

                    cmd.ExecuteNonQuery();
                }
            }

            gvMedicine.EditIndex = -1;
            LoadData();
        }

        protected void gvMedicine_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            int id = Convert.ToInt32(gvMedicine.DataKeys[e.RowIndex].Value);

            using (SqlConnection con = new SqlConnection(cs))
            {
                con.Open();

                using (SqlCommand cmd = new SqlCommand(
                    "DELETE FROM Medicines WHERE MedID=@id", con))
                {
                    // ✅ FIXED PARAMETER
                    cmd.Parameters.Add("@id", SqlDbType.Int).Value = id;

                    cmd.ExecuteNonQuery();
                }
            }

            LoadData();
        }
    }
}