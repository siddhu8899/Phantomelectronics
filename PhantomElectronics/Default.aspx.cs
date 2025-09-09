// Developer Credits:
// Yusuf Adekunbi - 8987626
// Fuhad Adegbenro - 8928197
// Onyekachukwu Oguejiofor - 8944787
// Varshith Reddy Remidi - 8992928
// Siva Rama Krishna Digumarthy - 8990106

using PhantomElectronics.Models;
using System;
using System.Data;

/// <summary>
/// Default (Home) page for Phantom Electronics e-commerce website
/// </summary>
/// <remarks>
/// Displays featured products and provides navigation to main product catalog.
/// Features include:
/// <list type="bullet">
/// <item><description>Display of 3 most recently added products</description></item>
/// <item><description>Product image resolution handling</description></item>
/// <item><description>Description truncation for consistent display</description></item>
/// <item><description>Error-safe data loading</description></item>
/// </list>
/// </remarks>
public partial class _Default : System.Web.UI.Page
{
    /// <summary>
    /// Handles the page load event
    /// </summary>
    /// <param name="sender">The source of the event</param>
    /// <param name="e">Event arguments containing data related to the event</param>
    protected void Page_Load(object sender, EventArgs e)
    {
        // Only load featured products on initial page load, not postbacks
        if (!IsPostBack)
        {
            LoadFeaturedProducts();
        }
    }

    /// <summary>
    /// Loads and displays featured products (3 most recent additions)
    /// </summary>
    /// <remarks>
    /// Performs the following operations:
    /// 1. Retrieves all products from database
    /// 2. Resolves image URLs to full paths
    /// 3. Selects 3 most recently added products
    /// 4. Binds to the featured products repeater
    /// </remarks>
    private void LoadFeaturedProducts()
    {
        try
        {
            // Get all products from database
            DataTable dt = Product.GetAllProducts();

            if (dt.Rows.Count > 0)
            {
                // Add column with resolved image paths (prepends ~/images/ to ImageURL)
                dt.Columns.Add("ResolvedImageURL", typeof(string),
                    "IIF(ImageURL IS NULL OR ImageURL = '', '', '~/images/' + ImageURL)");

                // Create table for featured products with same structure
                DataTable featured = dt.Clone();

                // Sort by DateAdded to get newest products first
                DataView dv = new DataView(dt);
                dv.Sort = "DateAdded DESC";

                // Select top 3 most recent products
                for (int i = 0; i < Math.Min(3, dv.Count); i++)
                {
                    featured.ImportRow(dv[i].Row);
                }

                // Bind to repeater control
                rptFeaturedProducts.DataSource = featured;
                rptFeaturedProducts.DataBind();
            }
        }
        catch (Exception ex)
        {
            // Log error to debug output (consider implementing proper logging)
            System.Diagnostics.Debug.WriteLine($"Error loading featured products: {ex.Message}");
        }
    }

    /// <summary>
    /// Truncates product descriptions for consistent display
    /// </summary>
    /// <param name="description">The full product description</param>
    /// <returns>Truncated description (100 chars max) with ellipsis if shortened</returns>
    public string TruncateDescription(string description)
    {
        if (string.IsNullOrEmpty(description))
        {
            return string.Empty;
        }

        const int maxLength = 100;
        return description.Length > maxLength ?
            description.Substring(0, maxLength) + "..." :
            description;
    }

    /// <summary>
    /// Handles the Shop Now button click event
    /// </summary>
    /// <param name="sender">The source of the event</param>
    /// <param name="e">Event arguments</param>
    protected void btnShopNow_Click(object sender, EventArgs e)
    {
        // Redirect to full products catalog
        Response.Redirect("Products.aspx");
    }
}