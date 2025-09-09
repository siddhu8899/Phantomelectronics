using PhantomElectronics.Models;
using System;
using System.Web;
using System.Web.Security;
using System.Web.UI;


// Yusuf Adekunbi - 8987626
// Fuhad Adegbenro - 8928197
// Onyekachukwu Oguejiofor - 8944787
// Varshith Reddy Remidi - 8992928
// Siva Rama Krishna Digumarthy - 8990106

/// <summary>
/// Master page for Phantom Electronics website
/// </summary>
public partial class SiteMaster : System.Web.UI.MasterPage
{
    /// <summary>
    /// Updates the cart count displayed in the navigation bar
    /// </summary>
    public void UpdateCartCount()
    {
        int count = CartUtility.GetTotalQuantity();
        lblCartCount.Text = count.ToString();

        // Register script to animate the cart count if it's a postback
        if (IsPostBack)
        {
            ScriptManager.RegisterStartupScript(this, GetType(), "cartAnimation",
                "$('.cart-count').addClass('changed'); setTimeout(function() { $('.cart-count').removeClass('changed'); }, 500);", true);
        }
    }

    /// <summary>
    /// Page load event handler
    /// </summary>
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            UpdateCartCount();

            // Clear any existing authentication if not on admin page
            if (!Request.Path.Contains("Admin") && !Request.Path.Contains("AdminLogin"))
            {
                FormsAuthentication.SignOut();
                Session.Clear();
            }
        }
    }

    /// <summary>
    /// Logout button click event handler
    /// </summary>
    protected void Logout_Click(object sender, EventArgs e)
    {
        FormsAuthentication.SignOut();
        Session.Clear();
        Session.Abandon();

        // Clear authentication cookie
        HttpCookie authCookie = new HttpCookie(FormsAuthentication.FormsCookieName, "")
        {
            Expires = DateTime.Now.AddYears(-1)
        };
        Response.Cookies.Add(authCookie);

        // Redirect to home page
        Response.Redirect("~/Default.aspx");
    }
}