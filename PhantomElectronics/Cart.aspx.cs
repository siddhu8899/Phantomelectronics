// Developer Credits:
// Yusuf Adekunbi - 8987626
// Fuhad Adegbenro - 8928197
// Onyekachukwu Oguejiofor - 8944787
// Varshith Reddy Remidi - 8992928
// Siva Rama Krishna Digumarthy - 8990106

using System;
using System.Collections.Generic;
using System.Web.UI;
using System.Web.UI.WebControls;
using PhantomElectronics.Models;

/// <summary>
/// Shopping Cart page for managing customer's cart items
/// </summary>
/// <remarks>
/// Provides functionality for:
/// <list type="bullet">
/// <item><description>Viewing cart items</description></item>
/// <item><description>Removing items from cart</description></item>
/// <item><description>Clearing the entire cart</description></item>
/// <item><description>Proceeding to checkout</description></item>
/// <item><description>Displaying real-time cart total</description></item>
/// </list>
/// </remarks>
public partial class Cart : System.Web.UI.Page
{
    /// <summary>
    /// Handles the page load event
    /// </summary>
    /// <param name="sender">The source of the event</param>
    /// <param name="e">Event arguments containing data related to the event</param>
    protected void Page_Load(object sender, EventArgs e)
    {
        // Only bind cart data on initial page load, not postbacks
        if (!IsPostBack)
        {
            BindCart();
        }
    }

    /// <summary>
    /// Binds the cart data to the GridView and updates the cart total
    /// </summary>
    private void BindCart()
    {
        // Get current cart items
        List<CartItem> cart = CartUtility.GetCart();

        // Bind to GridView
        gvCart.DataSource = cart;
        gvCart.DataBind();

        // Calculate and display cart total
        decimal cartTotal = CartUtility.GetCartTotal();
        if (cart.Count > 0 && gvCart.FooterRow != null)
        {
            gvCart.FooterRow.Cells[2].Text = "Total: " + cartTotal.ToString("C");
        }

        // Update cart count in master page
        ((SiteMaster)Master).UpdateCartCount();
    }

    /// <summary>
    /// Handles the row deleting event for the cart GridView
    /// </summary>
    /// <param name="sender">The source of the event</param>
    /// <param name="e">Event arguments containing row deletion data</param>
    protected void gvCart_RowDeleting(object sender, GridViewDeleteEventArgs e)
    {
        // Get product ID from data keys
        int productID = Convert.ToInt32(gvCart.DataKeys[e.RowIndex].Value);

        // Remove item from cart
        CartUtility.RemoveFromCart(productID);

        // Refresh cart display
        BindCart();

        // Show success notification
        ScriptManager.RegisterStartupScript(this, GetType(), "showToast",
            "toastr.success('Item removed from cart');", true);
    }

    /// <summary>
    /// Handles the checkout button click event
    /// </summary>
    /// <param name="sender">The source of the event</param>
    /// <param name="e">Event arguments</param>
    protected void btnCheckout_Click(object sender, EventArgs e)
    {
        // Redirect to checkout page
        Response.Redirect("Checkout.aspx");
    }

    /// <summary>
    /// Handles the empty cart button click event
    /// </summary>
    /// <param name="sender">The source of the event</param>
    /// <param name="e">Event arguments</param>
    protected void btnEmptyCart_Click(object sender, EventArgs e)
    {
        // Clear all items from cart
        CartUtility.ClearCart();

        // Refresh cart display
        BindCart();

        // Show success notification
        ScriptManager.RegisterStartupScript(this, GetType(), "showToast",
            "toastr.success('Cart cleared successfully');", true);
    }
}