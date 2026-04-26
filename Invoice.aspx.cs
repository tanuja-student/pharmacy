using System;
using System.Data;

namespace Pharmacy
{
    public partial class Invoice : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadInvoice();
            }
        }

        void LoadInvoice()
        {
            DataTable dt = Session["FinalBill"] as DataTable;
            string customer = Session["Customer"] != null ? Session["Customer"].ToString() : "";

            if (dt == null || dt.Rows.Count == 0)
                return;

            gvInvoice.DataSource = dt;
            gvInvoice.DataBind();

            lblCustomer.Text = "Customer: " + customer;

            decimal total = 0;

            foreach (DataRow row in dt.Rows)
            {
                total += Convert.ToDecimal(row["Total"]);
            }

            lblTotal.Text = "Grand Total: ₹ " + total;
        }
    }
}