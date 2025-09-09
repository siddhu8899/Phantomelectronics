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

/// <summary>
/// Utility class for handling all database operations such as queries, updates, and scalar executions.
/// </summary>
public static class DatabaseUtility
{
    // Connection string retrieved from Web.config
    private static readonly string connectionString = ConfigurationManager.ConnectionStrings["PhantomElectronicsDB"].ConnectionString;

    /// <summary>
    /// Executes a SQL query and returns the result as a DataTable.
    /// </summary>
    /// <param name="query">SQL query to execute.</param>
    /// <param name="parameters">Optional SQL parameters.</param>
    /// <returns>DataTable containing the query result.</returns>
    public static DataTable GetDataTable(string query, SqlParameter[] parameters = null)
    {
        DataTable dt = new DataTable();

        // Using block ensures the connection is closed/disposed properly
        using (SqlConnection connection = new SqlConnection(connectionString))
        {
            using (SqlCommand command = new SqlCommand(query, connection))
            {
                // Add parameters if provided
                if (parameters != null)
                {
                    command.Parameters.AddRange(parameters);
                }

                connection.Open();

                // SqlDataAdapter fills the DataTable with the result of the query
                using (SqlDataAdapter adapter = new SqlDataAdapter(command))
                {
                    adapter.Fill(dt);
                }
            }
        }

        return dt;
    }

    /// <summary>
    /// Executes a SQL command that does not return any data (e.g., INSERT, UPDATE, DELETE).
    /// </summary>
    /// <param name="query">SQL query to execute.</param>
    /// <param name="parameters">Optional SQL parameters.</param>
    /// <returns>The number of rows affected by the command.</returns>
    public static int ExecuteNonQuery(string query, SqlParameter[] parameters = null)
    {
        int rowsAffected = 0;

        using (SqlConnection connection = new SqlConnection(connectionString))
        {
            using (SqlCommand command = new SqlCommand(query, connection))
            {
                // Add parameters if any
                if (parameters != null)
                {
                    command.Parameters.AddRange(parameters);
                }

                connection.Open();
                rowsAffected = command.ExecuteNonQuery(); // Executes and returns affected rows
            }
        }

        return rowsAffected;
    }

    /// <summary>
    /// Executes a SQL command and returns a single value (first column of the first row).
    /// </summary>
    /// <param name="query">SQL query to execute.</param>
    /// <param name="parameters">Optional SQL parameters.</param>
    /// <returns>The first column of the first row in the result set.</returns>
    public static object ExecuteScalar(string query, SqlParameter[] parameters = null)
    {
        object result = null;

        using (SqlConnection connection = new SqlConnection(connectionString))
        {
            using (SqlCommand command = new SqlCommand(query, connection))
            {
                if (parameters != null)
                {
                    command.Parameters.AddRange(parameters);
                }

                connection.Open();
                result = command.ExecuteScalar(); // Gets a single value
            }
        }

        return result;
    }
}
