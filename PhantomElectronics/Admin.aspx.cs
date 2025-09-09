// Developer Credits:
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
using System.Web.Security;
using System.Web;
using System.IO;

namespace PhantomElectronics
{
    /// <summary>
    /// Admin page for managing products and orders in the Phantom Electronics system
    /// </summary>
    /// <remarks>
    /// Provides functionality for:
    /// <list type="bullet">
    /// <item><description>Viewing, adding, editing, and deleting products</description></item>
    /// <item><description>Viewing order information</description></item>
    /// <item><description>Admin session management</description></item>
    /// </list>
    /// </remarks>
    public partial class Admin : System.Web.UI.Page
    {
        // UI Control Declarations
        protected Label lblMessage;
        protected GridView gvProducts;
        protected GridView gvOrders;
        protected TextBox txtNewName;
        protected TextBox txtNewDescription;
        protected TextBox txtNewPrice;
        protected TextBox txtNewCategory;
        protected TextBox txtNewStock;
        protected CheckBox chkNewActive;
        protected Button btnAddProduct;
        protected Button btnLogout;

        /// <summary>
        /// Handles the page load event
        /// </summary>
        /// <param name="sender">The source of the event</param>
        /// <param name="e">Event arguments containing data related to the event</param>
        protected void Page_Load(object sender, EventArgs e)
        {
            // Check authentication
            if (!User.Identity.IsAuthenticated)
            {
                FormsAuthentication.RedirectToLoginPage();
                return;
            }

            // Only load data on initial page load, not postbacks
            if (!IsPostBack)
            {
                LoadProducts();
                LoadOrders();
            }
        }

        /// <summary>
        /// Displays a message to the user with specified styling
        /// </summary>
        /// <param name="message">The message text to display</param>
        /// <param name="alertType">Bootstrap alert type (success, info, warning, danger)</param>
        private void ShowMessage(string message, string alertType)
        {
            lblMessage.Text = message;
            lblMessage.CssClass = $"alert alert-{alertType} alert-dismissible fade show";
            lblMessage.Visible = true;
        }

        /// <summary>
        /// Loads all products from the database into the products GridView
        /// </summary>
        private void LoadProducts()
        {
            try
            {
                DataTable dt = Product.GetAllProducts();
                gvProducts.DataSource = dt;
                gvProducts.DataBind();
            }
            catch (Exception ex)
            {
                ShowMessage($"Error loading products: {ex.Message}", "danger");
            }
        }

        /// <summary>
        /// Loads all orders from the database into the orders GridView
        /// </summary>
        private void LoadOrders()
        {
            try
            {
                // TODO: Implement actual order loading logic
                DataTable dt = new DataTable();
                gvOrders.DataSource = dt;
                gvOrders.DataBind();
            }
            catch (Exception ex)
            {
                ShowMessage($"Error loading orders: {ex.Message}", "danger");
            }
        }

        /// <summary>
        /// Handles the row editing event for the products GridView
        /// </summary>
        protected void gvProducts_RowEditing(object sender, GridViewEditEventArgs e)
        {
            gvProducts.EditIndex = e.NewEditIndex;
            LoadProducts();
        }

        /// <summary>
        /// Handles the row updating event for the products GridView
        /// </summary>
        protected void gvProducts_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            try
            {
                int productID = Convert.ToInt32(gvProducts.DataKeys[e.RowIndex].Value);
                GridViewRow row = gvProducts.Rows[e.RowIndex];

                // Get the current product to preserve the image if not changed
                Product currentProduct = Product.GetProductByID(productID);

                // Create updated product object
                Product product = new Product
                {
                    ProductID = productID,
                    Name = ((TextBox)row.FindControl("txtName")).Text,
                    Description = ((TextBox)row.FindControl("txtDescription")).Text,
                    Price = Convert.ToDecimal(((TextBox)row.FindControl("txtPrice")).Text),
                    Category = ((TextBox)row.FindControl("txtCategory")).Text,
                    ImageURL = currentProduct.ImageURL, // Default to current image
                    StockQuantity = Convert.ToInt32(((TextBox)row.FindControl("txtStockQuantity")).Text),
                    IsActive = ((CheckBox)row.FindControl("chkActive")).Checked
                };

                // Handle image upload if a new file is provided
                FileUpload fileUpload = (FileUpload)row.FindControl("fileProductImage");
                if (fileUpload != null && fileUpload.HasFile)
                {
                    // Delete old image if it exists
                    if (!string.IsNullOrEmpty(currentProduct.ImageURL))
                    {
                        string oldFilePath = Server.MapPath("~/images/" + currentProduct.ImageURL);
                        if (File.Exists(oldFilePath))
                        {
                            File.Delete(oldFilePath);
                        }
                    }

                    // Save new image with GUID filename to prevent conflicts
                    string fileName = Guid.NewGuid().ToString() + Path.GetExtension(fileUpload.FileName);
                    fileUpload.SaveAs(Server.MapPath("~/images/") + fileName);
                    product.ImageURL = fileName;
                }

                int rowsAffected = Product.UpdateProduct(product);

                if (rowsAffected > 0)
                {
                    ShowMessage("Product updated successfully!", "success");
                }
                else
                {
                    ShowMessage("No changes were made to the product.", "info");
                }

                gvProducts.EditIndex = -1;
                LoadProducts();
            }
            catch (Exception ex)
            {
                ShowMessage($"Error updating product: {ex.Message}", "danger");
                gvProducts.EditIndex = -1;
                LoadProducts();
            }
        }

        /// <summary>
        /// Handles the row edit cancel event for the products GridView
        /// </summary>
        protected void gvProducts_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            gvProducts.EditIndex = -1;
            LoadProducts();
        }

        /// <summary>
        /// Handles the row deleting event for the products GridView
        /// </summary>
        protected void gvProducts_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            try
            {
                int productID = Convert.ToInt32(gvProducts.DataKeys[e.RowIndex].Value);

                // Get product before deleting to remove the image file
                Product product = Product.GetProductByID(productID);
                if (!string.IsNullOrEmpty(product.ImageURL))
                {
                    string filePath = Server.MapPath("~/images/" + product.ImageURL);
                    if (File.Exists(filePath))
                    {
                        File.Delete(filePath);
                    }
                }

                int rowsAffected = Product.DeleteProduct(productID);
                if (rowsAffected > 0)
                {
                    ShowMessage("Product deleted successfully!", "success");
                }
                else
                {
                    ShowMessage("Failed to delete product.", "warning");
                }
                LoadProducts();
            }
            catch (Exception ex)
            {
                ShowMessage($"Error deleting product: {ex.Message}", "danger");
                LoadProducts();
            }
        }

        /// <summary>
        /// Handles the row data bound event for the products GridView
        /// </summary>
        protected void gvProducts_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            // Add confirmation dialog for delete operations
            if (e.Row.RowType == DataControlRowType.DataRow)
            {
                foreach (Control control in e.Row.Cells[e.Row.Cells.Count - 1].Controls)
                {
                    if (control is LinkButton && ((LinkButton)control).CommandName == "Delete")
                    {
                        ((LinkButton)control).Attributes["onclick"] =
                            "return confirm('Are you sure you want to delete this product?');";
                        break;
                    }
                }
            }
        }

        /// <summary>
        /// Handles the add product button click event
        /// </summary>
        protected void btnAddProduct_Click(object sender, EventArgs e)
        {
            try
            {
                // Find the FileUpload control in the modal
                FileUpload fileUpload = (FileUpload)FindControl("fileNewProductImage");
                if (fileUpload == null && Master != null)
                {
                    // Try finding it in the Master page if not found directly
                    fileUpload = (FileUpload)Master.FindControl("MainContent").FindControl("fileNewProductImage");
                }

                // Create new product from form inputs
                Product product = new Product
                {
                    Name = txtNewName.Text,
                    Description = txtNewDescription.Text,
                    Price = Convert.ToDecimal(txtNewPrice.Text),
                    Category = txtNewCategory.Text,
                    StockQuantity = Convert.ToInt32(txtNewStock.Text),
                    IsActive = chkNewActive.Checked,
                    ImageURL = null // Initialize as null
                };

                // Handle image upload for new product
                if (fileUpload != null && fileUpload.HasFile)
                {
                    // Ensure images directory exists
                    string imagesDir = Server.MapPath("~/images/");
                    if (!Directory.Exists(imagesDir))
                    {
                        Directory.CreateDirectory(imagesDir);
                    }

                    // Save new image with GUID filename
                    string fileName = Guid.NewGuid().ToString() + Path.GetExtension(fileUpload.FileName);
                    string filePath = Path.Combine(imagesDir, fileName);
                    fileUpload.SaveAs(filePath);
                    product.ImageURL = fileName;
                }

                // Add product to database
                int productID = Product.AddProduct(product);
                if (productID > 0)
                {
                    ShowMessage("Product added successfully!", "success");

                    // Clear form
                    txtNewName.Text = "";
                    txtNewDescription.Text = "";
                    txtNewPrice.Text = "";
                    txtNewCategory.Text = "";
                    txtNewStock.Text = "";
                    chkNewActive.Checked = true;

                    // Clear file upload if found
                    if (fileUpload != null)
                    {
                        fileUpload.Attributes.Clear();
                    }

                    // Close modal via JavaScript
                    ScriptManager.RegisterStartupScript(this, GetType(), "hideModal",
                        "$('#addProductModal').modal('hide');", true);

                    // Refresh product list
                    LoadProducts();
                }
                else
                {
                    ShowMessage("Failed to add product.", "warning");
                }
            }
            catch (Exception ex)
            {
                ShowMessage($"Error adding product: {ex.Message}", "danger");
            }
        }

        /// <summary>
        /// Handles the logout button click event
        /// </summary>
        protected void btnLogout_Click(object sender, EventArgs e)
        {
            // Sign out of forms authentication
            FormsAuthentication.SignOut();

            // Clear session
            Session.Clear();
            Session.Abandon();

            // Clear authentication cookie
            HttpCookie authCookie = new HttpCookie(FormsAuthentication.FormsCookieName, "")
            {
                Expires = DateTime.Now.AddYears(-1)
            };
            Response.Cookies.Add(authCookie);

            // Clear session cookie
            HttpCookie sessionCookie = new HttpCookie("ASP.NET_SessionId", "")
            {
                Expires = DateTime.Now.AddYears(-1)
            };
            Response.Cookies.Add(sessionCookie);

            // Redirect to login page
            Response.Redirect("~/AdminLogin.aspx");
        }
    }
}