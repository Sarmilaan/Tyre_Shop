using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

public partial class Admin_AddProduct : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

    }

    protected void btnAddProduct_Click(object sender, EventArgs e)
    {
        string tableName = ddlCompany.SelectedValue;

        if (ProductExistsInDatabase(tableName, txtProductId.Text))
        {
            lblErrorMsg.Text = "Product with the given ID already exists in the database.";
            lblErrorMsg.ForeColor = System.Drawing.Color.Red;
        }
        else
        {
            if (AddProductToDatabase(tableName, txtSizeDescription.Text, txtGstTTF.Text, txtNetTTF.Text, txtVehicle.Text, txtProductId.Text, FileUpload1.FileName))
            {
                lblErrorMsg.Text = "Successfully inserted data.";
                ClearInputFields();
            }
            else
            {
                lblErrorMsg.Text = "Error occurred while inserting data.";
                lblErrorMsg.ForeColor = System.Drawing.Color.Red;
            }
        }
    }

    private bool ProductExistsInDatabase(string tableName, string productId)
    {
        string connectionString = ConfigurationManager.ConnectionStrings["ConnectionString"].ConnectionString;
        string query = "SELECT COUNT(*) FROM [" + tableName + "] WHERE productId" + tableName + " = @ProductId";

        try
        {
            using (SqlConnection connection = new SqlConnection(connectionString))
            {
                using (SqlCommand command = new SqlCommand(query, connection))
                {
                    command.Parameters.AddWithValue("@ProductId", productId);
                    connection.Open();
                    int count = Convert.ToInt32(command.ExecuteScalar());
                    return count > 0;
                }
            }
        }
        catch (Exception ex)
        {
            Console.WriteLine("Error in ProductExistsInDatabase: " + ex.Message);
            return false;
        }
    }

    private bool AddProductToDatabase(string tableName, string sizeDescription, string gstTTF, string netTTF, string vehicle, string productId, string image)
    {
       

        // SQL query to insert user sign-in data into a table
        string insertQuery = "INSERT INTO "+tableName+" (productId"+tableName+", sizeanddescription" + tableName + ", company" + tableName + ", gstnetTTF" + tableName + ", netTTF" + tableName + ", vehicle" + tableName + ",image"+tableName+") " +
                             "VALUES (@ProductId, @SizeDescription, @Company, @GstTTF, @NetTTF, @Vehicle, @Image)";

        string connectionString = ConfigurationManager.ConnectionStrings["ConnectionString"].ConnectionString;

        //string query = "";

        //if (tableName == "Apollo")
        //{
        //    query = "INSERT INTO Apollo (productIdApollo, sizeanddescriptionApollo, companyApollo, gstnetTTFApollo, netTTFApollo, vehicleApollo) VALUES (@ProductId, @SizeDescription, @Company, @GstTTF, @NetTTF, @Vehicle)";
        //}
        //else if (tableName == "MRF")
        //{
        //    query = "INSERT INTO Mrf (productIdMrf, sizeanddescriptionMrf, companyMrf, gstnetTTFMrf, netTTFMrf, vehicleMrf) VALUES (@ProductId, @SizeDescription, @Company, @GstTTF, @NetTTF, @Vehicle)";
        //}

        try
        {
            using (SqlConnection connection = new SqlConnection(connectionString))
            {
                using (SqlCommand command = new SqlCommand(insertQuery, connection))
                {
                    command.Parameters.AddWithValue("@ProductId", productId);
                    command.Parameters.AddWithValue("@SizeDescription", sizeDescription);
                    command.Parameters.AddWithValue("@NetTTF", netTTF);
                    command.Parameters.AddWithValue("@GstTTF", gstTTF);
                    command.Parameters.AddWithValue("@Company", tableName);
                    command.Parameters.AddWithValue("@Vehicle", vehicle);
                    command.Parameters.AddWithValue("@Image", image);

                    connection.Open();
                    command.ExecuteNonQuery();
                    
                }
                return true;
            }
        }
        catch (Exception ex)
        {
            Console.WriteLine("Error in AddProductToDatabase: " + ex.Message);
            return false;
        }
    }

    protected void Button1_Click(object sender, EventArgs e)
    {
        string tableName = ddlCompany.SelectedValue;

        if (DeleteProductFromDatabase(tableName, txtProductId.Text))
        {
            lblErrorMsg.Text = "Product deleted successfully.";
            lblErrorMsg.ForeColor = System.Drawing.Color.Green;
        }
        else
        {
            lblErrorMsg.Text = "Product with given ID does not exist.";
            lblErrorMsg.ForeColor = System.Drawing.Color.Red;
        }
    }

    private bool DeleteProductFromDatabase(string tableName, string productId)
    {
        string connectionString = ConfigurationManager.ConnectionStrings["ConnectionString"].ConnectionString;
        string query = "DELETE FROM [" + tableName + "] WHERE productId" + tableName + " = @ProductId";

        try
        {
            using (SqlConnection connection = new SqlConnection(connectionString))
            {
                using (SqlCommand command = new SqlCommand(query, connection))
                {
                    command.Parameters.AddWithValue("@ProductId", productId);

                    connection.Open();
                    int rowsAffected = command.ExecuteNonQuery();
                    return rowsAffected > 0;
                }
            }
        }
        catch (Exception ex)
        {
            Console.WriteLine("Error in DeleteProductFromDatabase: " + ex.Message);
            return false;
        }
    }

    private void ClearInputFields()
    {
        txtSizeDescription.Text = "";
        txtGstTTF.Text = "";
        txtNetTTF.Text = "";
        txtVehicle.Text = "";
    }
}
