// Developer Credits:
// Yusuf Adekunbi - 8987626
// Fuhad Adegbenro - 8928197
// Onyekachukwu Oguejiofor - 8944787
// Varshith Reddy Remidi - 8992928
// Siva Rama Krishna Digumarthy - 8990106

using System;
using System.Data;
using System.Data.SqlClient;

namespace PhantomElectronics.Models
{
    /// <summary>
    /// Provides utility methods for admin-related operations such as authentication 
    /// and retrieving product information for administrative purposes.
    /// </summary>
    public static class AdminUtility
    {
        /// <summary>
        /// Authenticates an admin user by verifying the provided username and password 
        /// against the records in the AdminCredentials table.
        /// </summary>
        /// <param name="username">The admin's username.</param>
        /// <param name="password">The admin's password.</param>
        /// <returns>
        /// Returns true if the username and password match a record in the database; otherwise, false.
        /// </returns>
        public static bool AuthenticateAdmin(string username, string password)
        {
            // Return false immediately if username or password is null or whitespace
            if (string.IsNullOrWhiteSpace(username) || string.IsNullOrWhiteSpace(password))
                return false;

            // SQL query to validate admin credentials
            string query = "SELECT COUNT(*) FROM AdminCredentials WHERE Username = @Username AND Password = @Password";

            // Prepare parameters to prevent SQL injection
            SqlParameter[] parameters = {
                new SqlParameter("@Username", SqlDbType.NVarChar) { Value = username },
                new SqlParameter("@Password", SqlDbType.NVarChar) { Value = password }
            };

            // Execute the scalar query using DatabaseUtility
            object result = DatabaseUtility.ExecuteScalar(query, parameters);

            // Return true if one matching record is found
            if (result != null && int.TryParse(result.ToString(), out int count))
            {
                return count == 1;
            }

            // Authentication failed
            return false;
        }

        /// <summary>
        /// Retrieves all products from the Products table, ordered by the date they were added (descending).
        /// </summary>
        /// <returns>A DataTable containing all product records for administrative viewing.</returns>
        public static DataTable GetAllProductsForAdmin()
        {
            // SQL query to fetch all product data for the admin panel
            string query = "SELECT * FROM Products ORDER BY DateAdded DESC";

            // Use DatabaseUtility to execute the query and return a DataTable
            return DatabaseUtility.GetDataTable(query);
        }
    }
}
