
using System;
using System.Data.SqlClient;
using System.Drawing;
using System.IO;

public class ImageDatabase
{
    private string connectionString;

    public ImageDatabase(string connectionString)
    {
        this.connectionString = connectionString;
    }

    public void InsertImage(string imagePath)
    {
        // Read the image file and convert it to bytes
        byte[] imageData = File.ReadAllBytes(imagePath);

        // Prepare the SQL INSERT statement with parameters
        string query = "INSERT INTO Images (ImageData) VALUES (@ImageData)";

        // Create and open a connection to the database
        using (SqlConnection connection = new SqlConnection(connectionString))
        {
            using (SqlCommand command = new SqlCommand(query, connection))
            {
                // Add parameters to the command
                command.Parameters.AddWithValue("@ImageData", imageData);

                // Open the connection
                connection.Open();

                // Execute the INSERT command
                command.ExecuteNonQuery();
            }
        }
    }
}
