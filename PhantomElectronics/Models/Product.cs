// Developer Credits:
// Yusuf Adekunbi - 8987626
// Fuhad Adegbenro - 8928197
// Onyekachukwu Oguejiofor - 8944787
// Varshith Reddy Remidi - 8992928
// Siva Rama Krishna Digumarthy - 8990106

using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web;

namespace PhantomElectronics.Models
{
    /// <summary>
    /// Represents a product and provides methods for product database operations.
    /// </summary>
    public class Product
    {
        // Product properties mapped to the database columns
        public int ProductID { get; set; }
        public string Name { get; set; }
        public string Description { get; set; }
        public decimal Price { get; set; }
        public string Category { get; set; }
        public string ImageURL { get; set; }

        /// <summary>
        /// Returns the virtual path to the product image.
        /// </summary>
        public string FullImagePath
        {
            get
            {
                return !string.IsNullOrEmpty(ImageURL) ?
                    VirtualPathUtility.ToAbsolute("~/images/" + ImageURL) :
                    string.Empty;
            }
        }

        public int StockQuantity { get; set; }
        public bool IsActive { get; set; }
        public DateTime DateAdded { get; set; }

        /// <summary>
        /// Retrieves all products from the database.
        /// </summary>
        /// <returns>A DataTable containing all products.</returns>
        public static DataTable GetAllProducts()
        {
            string query = @"SELECT ProductID, Name, Description, Price, Category, 
                                    ImageURL, StockQuantity, IsActive, DateAdded 
                             FROM Products";

            DataTable dt = DatabaseUtility.GetDataTable(query);

            // Add a computed column for the full image path
            dt.Columns.Add("FullImagePath", typeof(string),
                "IIF(ImageURL IS NULL, '', '~/images/' + ImageURL)");

            return dt;
        }

        /// <summary>
        /// Retrieves a single product based on its ID.
        /// </summary>
        /// <param name="productID">ID of the product to retrieve.</param>
        /// <returns>The matching Product object or null if not found.</returns>
        public static Product GetProductByID(int productID)
        {
            string query = "SELECT * FROM Products WHERE ProductID = @ProductID";
            SqlParameter[] parameters = {
                new SqlParameter("@ProductID", productID)
            };

            DataTable dt = DatabaseUtility.GetDataTable(query, parameters);
            if (dt.Rows.Count > 0)
            {
                DataRow row = dt.Rows[0];
                return new Product
                {
                    ProductID = Convert.ToInt32(row["ProductID"]),
                    Name = row["Name"].ToString(),
                    Description = row["Description"].ToString(),
                    Price = Convert.ToDecimal(row["Price"]),
                    Category = row["Category"].ToString(),
                    ImageURL = row["ImageURL"] != DBNull.Value ? row["ImageURL"].ToString() : null,
                    StockQuantity = Convert.ToInt32(row["StockQuantity"]),
                    IsActive = Convert.ToBoolean(row["IsActive"]),
                    DateAdded = Convert.ToDateTime(row["DateAdded"])
                };
            }
            return null;
        }

        /// <summary>
        /// Adds a new product to the database.
        /// </summary>
        /// <param name="product">Product object to add.</param>
        /// <returns>The newly created ProductID.</returns>
        public static int AddProduct(Product product)
        {
            // Clean up image path if needed
            string imageUrl = product.ImageURL;
            if (!string.IsNullOrEmpty(imageUrl))
            {
                if (imageUrl.StartsWith("~/images/"))
                    imageUrl = imageUrl.Substring("~/images/".Length);
                else if (imageUrl.StartsWith("/images/"))
                    imageUrl = imageUrl.Substring("/images/".Length);
            }

            string query = @"INSERT INTO Products (Name, Description, Price, Category, 
                                    ImageURL, StockQuantity, IsActive) 
                             VALUES (@Name, @Description, @Price, @Category, 
                                     @ImageURL, @StockQuantity, @IsActive);
                             SELECT SCOPE_IDENTITY();";

            SqlParameter[] parameters = {
                new SqlParameter("@Name", product.Name),
                new SqlParameter("@Description", product.Description ?? (object)DBNull.Value),
                new SqlParameter("@Price", product.Price),
                new SqlParameter("@Category", product.Category),
                new SqlParameter("@ImageURL", imageUrl ?? (object)DBNull.Value),
                new SqlParameter("@StockQuantity", product.StockQuantity),
                new SqlParameter("@IsActive", product.IsActive)
            };

            // Return the ID of the newly added product
            return Convert.ToInt32(DatabaseUtility.ExecuteScalar(query, parameters));
        }

        /// <summary>
        /// Updates an existing product in the database.
        /// </summary>
        /// <param name="product">Product object with updated values.</param>
        /// <returns>Number of rows affected.</returns>
        public static int UpdateProduct(Product product)
        {
            string imageUrl = product.ImageURL;
            if (!string.IsNullOrEmpty(imageUrl))
            {
                if (imageUrl.StartsWith("~/images/"))
                    imageUrl = imageUrl.Substring("~/images/".Length);
                else if (imageUrl.StartsWith("/images/"))
                    imageUrl = imageUrl.Substring("/images/".Length);
            }

            string query = @"UPDATE Products SET 
                                Name = @Name, 
                                Description = @Description, 
                                Price = @Price, 
                                Category = @Category, 
                                ImageURL = COALESCE(@ImageURL, ImageURL), 
                                StockQuantity = @StockQuantity, 
                                IsActive = @IsActive 
                             WHERE ProductID = @ProductID";

            SqlParameter[] parameters = {
                new SqlParameter("@ProductID", product.ProductID),
                new SqlParameter("@Name", product.Name),
                new SqlParameter("@Description", product.Description ?? (object)DBNull.Value),
                new SqlParameter("@Price", product.Price),
                new SqlParameter("@Category", product.Category),
                new SqlParameter("@ImageURL", imageUrl ?? (object)DBNull.Value),
                new SqlParameter("@StockQuantity", product.StockQuantity),
                new SqlParameter("@IsActive", product.IsActive)
            };

            return DatabaseUtility.ExecuteNonQuery(query, parameters);
        }

        /// <summary>
        /// Deletes a product from the database based on its ID.
        /// </summary>
        /// <param name="productID">ID of the product to delete.</param>
        /// <returns>Number of rows affected.</returns>
        public static int DeleteProduct(int productID)
        {
            string query = "DELETE FROM Products WHERE ProductID = @ProductID";
            SqlParameter[] parameters = {
                new SqlParameter("@ProductID", productID)
            };

            return DatabaseUtility.ExecuteNonQuery(query, parameters);
        }
    }
}
