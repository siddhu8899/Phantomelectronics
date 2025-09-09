// Developer Credits:
// Yusuf Adekunbi - 8987626
// Fuhad Adegbenro - 8928197
// Onyekachukwu Oguejiofor - 8944787
// Varshith Reddy Remidi - 8992928
// Siva Rama Krishna Digumarthy - 8990106

using PhantomElectronics.Models;
using System;
using System.Web;
using System.Web.Security;
using System.Web.UI;

/// <summary>
/// Admin Login page for authenticating administrators of the Phantom Electronics system
/// </summary>
/// <remarks>
/// Provides secure authentication using Forms Authentication with:
/// <list type="bullet">
/// <item><description>Username/password validation</description></item>
/// <item><description>Secure cookie handling</description></item>
/// <item><description>Basic brute force protection</description></item>
/// <item><description>Session redirection</description></item>
/// </list>
/// </remarks>
public partial class AdminLogin : System.Web.UI.Page
{
    /// <summary>
    /// Handles the page load event
    /// </summary>
    /// <param name="sender">The source of the event</param>
    /// <param name="e">Event arguments containing data related to the event</param>
    protected void Page_Load(object sender, EventArgs e)
    {
        // Redirect already authenticated users to admin dashboard
        if (User.Identity.IsAuthenticated)
        {
            Response.Redirect("~/Admin.aspx");
        }
    }

    /// <summary>
    /// Handles the login button click event
    /// </summary>
    /// <param name="sender">The source of the event</param>
    /// <param name="e">Event arguments containing data related to the event</param>
    protected void btnLogin_Click(object sender, EventArgs e)
    {
        // Only proceed if page validation passed
        if (Page.IsValid)
        {
            try
            {
                string username = txtUsername.Text.Trim();
                string password = txtPassword.Text.Trim();

                // Authenticate admin credentials against data store
                if (AdminUtility.AuthenticateAdmin(username, password))
                {
                    // Create authentication ticket with 30-minute expiration
                    FormsAuthenticationTicket ticket = new FormsAuthenticationTicket(
                        version: 1,
                        name: username,
                        issueDate: DateTime.Now,
                        expiration: DateTime.Now.AddMinutes(30),
                        isPersistent: false,
                        userData: "Admin",  // User role
                        cookiePath: FormsAuthentication.FormsCookiePath);

                    // Encrypt the ticket for security
                    string encrypted = FormsAuthentication.Encrypt(ticket);

                    // Create secure HTTP-only cookie
                    HttpCookie cookie = new HttpCookie(
                        name: FormsAuthentication.FormsCookieName,
                        value: encrypted)
                    {
                        HttpOnly = true // Prevent client-side script access
                    };

                    // Add cookie to response
                    Response.Cookies.Add(cookie);

                    // Redirect to admin dashboard
                    Response.Redirect("~/Admin.aspx");
                }
                else
                {
                    ShowError("Invalid username or password");
                }
            }
            catch (Exception ex)
            {
                ShowError("Login error: " + ex.Message);
            }
        }
    }

    /// <summary>
    /// Displays an error message to the user and implements basic security delay
    /// </summary>
    /// <param name="message">The error message to display</param>
    /// <remarks>
    /// Includes a 2-second delay as basic protection against brute force attacks
    /// </remarks>
    private void ShowError(string message)
    {
        lblMessage.Text = message;
        lblMessage.Visible = true;

        // Basic brute force protection - introduces delay after failed attempt
        System.Threading.Thread.Sleep(2000);
    }
}