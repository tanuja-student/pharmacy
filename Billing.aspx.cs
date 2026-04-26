using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI.WebControls;

namespace Pharmacy
{
    public partial class Billing : System.Web.UI.Page
    {
        string cs = ConfigurationManager.ConnectionStrings["dbcs"].ConnectionString;
        DataTable dt;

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
                LoadMedicines();

                dt = new DataTable();
                dt.Columns.Add("MedId");
                dt.Columns.Add("MedName");
                dt.Columns.Add("Quantity");
                dt.Columns.Add("Price");
                dt.Columns.Add("Total");

                Session["BillTable"] = dt;
            }
        }

        // LOAD MEDICINES
        void LoadMedicines()
        {
            using (SqlConnection con = new SqlConnection(cs))
            {
                SqlDataAdapter da = new SqlDataAdapter(
                    "SELECT MedId, MedName FROM Medicines", con);

                DataTable dtMed = new DataTable();
                da.Fill(dtMed);

                ddlMedicine.DataSource = dtMed;
                ddlMedicine.DataTextField = "MedName";
                ddlMedicine.DataValueField = "MedId";
                ddlMedicine.DataBind();
            }

            ddlMedicine.Items.Insert(0,
                new ListItem("-- Select Medicine --", "0"));
        }

        // AUTO PRICE
        protected void ddlMedicine_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (ddlMedicine.SelectedValue != "0")
            {
                using (SqlConnection con = new SqlConnection(cs))
                {
                    SqlCommand cmd = new SqlCommand(
                        "SELECT Price FROM Medicines WHERE MedId=@id", con);

                    // ✅ SAFE PARAMETER
                    cmd.Parameters.Add("@id", SqlDbType.Int).Value = Convert.ToInt32(ddlMedicine.SelectedValue);

                    con.Open();
                    object price = cmd.ExecuteScalar();

                    txtPrice.Text = price != null ? price.ToString() : "";
                }
            }
            else
            {
                txtPrice.Text = "";
            }
        }

        // ADD ITEM
        protected void btnAdd_Click(object sender, EventArgs e)
        {
            dt = (DataTable)Session["BillTable"];

            if (ddlMedicine.SelectedValue == "0" ||
                txtQty.Text == "" ||
                txtPrice.Text == "")
            {
                return;
            }

            DataRow dr = dt.NewRow();

            dr["MedId"] = ddlMedicine.SelectedValue;
            dr["MedName"] = ddlMedicine.SelectedItem.Text;
            dr["Quantity"] = txtQty.Text;
            dr["Price"] = txtPrice.Text;

            decimal qty = Convert.ToDecimal(txtQty.Text);
            decimal price = Convert.ToDecimal(txtPrice.Text);

            dr["Total"] = qty * price;

            dt.Rows.Add(dr);

            Session["BillTable"] = dt;

            BindGrid();
            CalculateTotal();
        }

        // BIND GRID
        void BindGrid()
        {
            dt = (DataTable)Session["BillTable"];
            gvBill.DataSource = dt;
            gvBill.DataBind();
        }

        // TOTAL
        void CalculateTotal()
        {
            dt = (DataTable)Session["BillTable"];

            decimal total = 0;

            foreach (DataRow row in dt.Rows)
            {
                total += Convert.ToDecimal(row["Total"]);
            }

            lblTotal.Text = "Total: ₹ " + total;
        }

        // EDIT
        protected void gvBill_RowEditing(object sender, GridViewEditEventArgs e)
        {
            gvBill.EditIndex = e.NewEditIndex;
            BindGrid();
        }

        // CANCEL
        protected void gvBill_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            gvBill.EditIndex = -1;
            BindGrid();
        }

        // UPDATE
        protected void gvBill_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            dt = (DataTable)Session["BillTable"];

            int index = e.RowIndex;
            GridViewRow row = gvBill.Rows[index];

            string qty = ((TextBox)row.Cells[1].Controls[0]).Text;

            decimal quantity = Convert.ToDecimal(qty);
            decimal price = Convert.ToDecimal(dt.Rows[index]["Price"]);

            dt.Rows[index]["Quantity"] = quantity;
            dt.Rows[index]["Total"] = quantity * price;

            Session["BillTable"] = dt;

            gvBill.EditIndex = -1;

            BindGrid();
            CalculateTotal();
        }

        // DELETE
        protected void gvBill_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            dt = (DataTable)Session["BillTable"];

            dt.Rows.RemoveAt(e.RowIndex);

            Session["BillTable"] = dt;

            BindGrid();
            CalculateTotal();
        }

        // ✅ GENERATE BILL + SAVE SALES
        protected void btnSave_Click(object sender, EventArgs e)
        {
            dt = (DataTable)Session["BillTable"];

            if (dt == null || dt.Rows.Count == 0)
                return;

            decimal finalTotal = 0;

            foreach (DataRow row in dt.Rows)
            {
                finalTotal += Convert.ToDecimal(row["Total"]);
            }

            using (SqlConnection con = new SqlConnection(cs))
            {
                SqlCommand cmd = new SqlCommand(
                    "INSERT INTO Sales (CustomerName, TotalAmount) VALUES (@name, @total)", con);

                // ✅ SAFE PARAMETERS
                cmd.Parameters.Add("@name", SqlDbType.NVarChar, 100).Value = txtCustomer.Text.Trim();
                cmd.Parameters.Add("@total", SqlDbType.Decimal).Value = finalTotal;

                con.Open();
                cmd.ExecuteNonQuery();
            }

            Session["FinalBill"] = dt;
            Session["Customer"] = txtCustomer.Text;

            // 🔐 SAFE REDIRECT
            Response.Redirect("Invoice.aspx", false);
            Context.ApplicationInstance.CompleteRequest();
        }
    }
}