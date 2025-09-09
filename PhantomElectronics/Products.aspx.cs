// Yusuf Adekunbi - 8987626
// Fuhad Adegbenro - 8928197
// Onyekachukwu Oguejiofor - 8944787
// Varshith Reddy Remidi - 8992928
// Siva Rama Krishna Digumarthy - 8990106


using System;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;
using PhantomElectronics.Models;



/// <summary>
/// Products page for displaying and filtering available products
/// </summary>
public partial class Products : System.Web.UI.Page
{
    /// <summary>
    /// Page load event handler
    /// </summary>
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            LoadAllProducts();
        }
    }

    /// <summary>
    /// Loads all products without filtering
    /// </summary>
    private void LoadAllProducts()
    {
        DataTable dt = Product.GetAllProducts();
        BindProducts(dt);
    }

    /// <summary>
    /// Filters products based on selected category
    /// </summary>
    protected void FilterProducts(object sender, EventArgs e)
    {
        var button = (LinkButton)sender;
        string category = button.CommandArgument;

        if (category == "All Products")
        {
            LoadAllProducts();
        }
        else
        {
            DataTable dt = Product.GetAllProducts();
            DataView dv = new DataView(dt);
            dv.RowFilter = $"Category = '{category}'";
            BindProducts(dv.ToTable());
        }
    }

    /// <summary>
    /// Binds products to the repeater control
    /// </summary>
    private void BindProducts(DataTable dt)
    {
        if (dt.Rows.Count > 0)
        {
            rptProducts.DataSource = dt;
            rptProducts.DataBind();
           // pnlNoProducts.Visible = false;
        }
        else
        {
            rptProducts.DataSource = null;
            rptProducts.DataBind();
           // pnlNoProducts.Visible = true;
        }
    }

    /// <summary>
    /// Handles Add to Cart button clicks
    /// </summary>
    protected void rptProducts_ItemCommand(object source, RepeaterCommandEventArgs e)
    {
        if (e.CommandName == "AddToCart")
        {
            int productID = Convert.ToInt32(e.CommandArgument);
            DataTable dt = Product.GetAllProducts();
            DataView dv = new DataView(dt);
            dv.RowFilter = $"ProductID = {productID}";

            if (dv.Count > 0)
            {
                string name = dv[0]["Name"].ToString();
                decimal price = Convert.ToDecimal(dv[0]["Price"]);
                string imageURL = "~/images/" + dv[0]["ImageURL"].ToString();

                CartUtility.AddToCart(productID, name, price, imageURL);
                ((SiteMaster)Master).UpdateCartCount();

                ScriptManager.RegisterStartupScript(this, GetType(), "showToast",
                    "toastr.success('Product added to cart!', 'Success');", true);
            }
        }
    }

    /// <summary>
    /// Truncates long descriptions for card display
    /// </summary>
    public string TruncateDescription(string description)
    {
        if (string.IsNullOrEmpty(description))
        {
            return string.Empty;
        }

        const int maxLength = 100;
        if (description.Length > maxLength)
        {
            return description.Substring(0, maxLength) + "...";
        }
        return description;
    }
}