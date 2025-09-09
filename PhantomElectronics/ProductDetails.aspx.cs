using PhantomElectronics.Models;
using System;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;

// Yusuf Adekunbi - 8987626
// Fuhad Adegbenro - 8928197
// Onyekachukwu Oguejiofor - 8944787
// Varshith Reddy Remidi - 8992928
// Siva Rama Krishna Digumarthy - 8990106

/// <summary>
/// Product details page for displaying individual product information
/// </summary>
public partial class ProductDetails : System.Web.UI.Page
{
    /// <summary>
    /// Page load event handler
    /// </summary>
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            if (Request.QueryString["productID"] != null)
            {
                int productID = Convert.ToInt32(Request.QueryString["productID"]);
                LoadProductDetails(productID);
            }
            else
            {
                Response.Redirect("Products.aspx");
            }
        }
    }

    /// <summary>
    /// Loads product details for display
    /// </summary>
    /// <param name="productID">ID of product to display</param>
    private void LoadProductDetails(int productID)
    {
        try
        {
            Product product = Product.GetProductByID(productID);
            if (product != null)
            {
                DataTable dt = new DataTable();
                dt.Columns.Add("ProductID");
                dt.Columns.Add("Name");
                dt.Columns.Add("Description");
                dt.Columns.Add("Price", typeof(decimal));
                dt.Columns.Add("Category");
                dt.Columns.Add("ImageURL");
                dt.Columns.Add("StockQuantity", typeof(int));

                DataRow row = dt.NewRow();
                row["ProductID"] = product.ProductID;
                row["Name"] = product.Name;
                row["Description"] = product.Description;
                row["Price"] = product.Price;
                row["Category"] = product.Category;
                row["ImageURL"] = product.ImageURL;
                row["StockQuantity"] = product.StockQuantity;
                dt.Rows.Add(row);

                fvProduct.DataSource = dt;
                fvProduct.DataBind();
            }
            else
            {
                Response.Redirect("Products.aspx");
            }
        }
        catch (Exception ex)
        {
            System.Diagnostics.Debug.WriteLine($"Error loading product details: {ex.Message}");
            Response.Redirect("Products.aspx");
        }
    }

    /// <summary>
    /// Handles Add to Cart button click
    /// </summary>
    protected void btnAddToCart_Click(object sender, EventArgs e)
    {
        if (Request.QueryString["productID"] != null)
        {
            int productID = Convert.ToInt32(Request.QueryString["productID"]);
            try
            {
                Product product = Product.GetProductByID(productID);
                if (product != null)
                {
                    TextBox txtQuantity = (TextBox)fvProduct.FindControl("txtQuantity");
                    int quantity = Convert.ToInt32(txtQuantity.Text);

                    // Validate quantity doesn't exceed available stock
                    if (quantity > product.StockQuantity)
                    {
                        ScriptManager.RegisterStartupScript(this, GetType(), "showStockError",
                            "toastr.error('Quantity exceeds available stock', 'Error');", true);
                        return;
                    }

                    string imageUrl = "~/images/" + product.ImageURL;
                    CartUtility.AddToCart(product.ProductID, product.Name, product.Price, imageUrl, quantity);
                    ((SiteMaster)Master).UpdateCartCount();

                    ScriptManager.RegisterStartupScript(this, GetType(), "showToast",
                        "toastr.success('Product added to cart!', 'Success');", true);
                }
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine($"Error adding to cart: {ex.Message}");
                ScriptManager.RegisterStartupScript(this, GetType(), "showErrorToast",
                    "toastr.error('Could not add product to cart', 'Error');", true);
            }
        }
    }
}