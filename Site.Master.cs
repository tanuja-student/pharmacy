using System;

namespace Pharmacy
{
    public partial class SiteMaster : System.Web.UI.MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // 🔐 ADMIN SECURITY
            if (Session["Role"] == null || Session["Role"].ToString() != "Admin")
            {
                Response.Redirect("UserLogin.aspx", false);
                Context.ApplicationInstance.CompleteRequest();
                return;
            }

            // ✅ FIXED: match Login session key
            if (lblUser != null && Session["User"] != null)
            {
                lblUser.Text = Session["User"].ToString();
            }
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();

            Response.Cache.SetCacheability(System.Web.HttpCacheability.NoCache);
            Response.Cache.SetNoStore();

            Response.Redirect("UserLogin.aspx", false);
            Context.ApplicationInstance.CompleteRequest();
        }
    }
}