// Yusuf Adekunbi - 8987626
// Fuhad Adegbenro - 8928197
// Onyekachukwu Oguejiofor - 8944787
// Varshith Reddy Remidi - 8992928
// Siva Rama Krishna Digumarthy - 8990106

using System;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class Checkout : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            // Initialize year dropdown with current year + next 7 years
            int currentYear = DateTime.Now.Year;
            for (int i = 0; i < 8; i++)
            {
                //ddlExpYear.Items.Add(new ListItem((currentYear + i).ToString()));
            }

            // You can add any other initialization code here
            // For example, pre-fill user details if they're logged in
        }
    }

    protected void btnContinueShopping_Click(object sender, EventArgs e)
    {
        Response.Redirect("Products.aspx");
    }

    protected void btnPlaceOrder_Click(object sender, EventArgs e)
    {
        if (Page.IsValid)
        {
            try
            {
                // Process the order here
                // 1. Save customer information
                // 2. Process payment (in a real app, this would connect to a payment gateway)
                // 3. Create order record in database
                // 4. Clear the cart
                // 5. Redirect to order confirmation page

                // For now, we'll just show a success message and redirect
                ScriptManager.RegisterStartupScript(this, GetType(), "showToast",
                    "toastr.success('Your order has been placed successfully!'); setTimeout(function(){ window.location.href = 'Default.aspx'; }, 2000);", true);
            }
            catch (Exception ex)
            {
                // Log the error and show a message to the user
                ScriptManager.RegisterStartupScript(this, GetType(), "showToast",
                    $"toastr.error('Error placing order: {ex.Message.Replace("'", "")}');", true);
            }
        }
    }
}