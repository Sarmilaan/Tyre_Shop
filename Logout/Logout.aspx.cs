using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class Logout_Logout : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        
        if (!User.Identity.IsAuthenticated)
        {
            // Perform logout operation (invalidate session, clear cookies, etc.)
            
            FormsAuthentication.SignOut();
            Session.Abandon();
            Response.Cookies["ASP.NET_SessionId"].Expires = DateTime.Now.AddMonths(-1);
            // Redirect to the login page
            Response.Redirect("~/Login/Login.aspx");
        }
       
    }
}
