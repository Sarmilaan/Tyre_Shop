using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class Categories_MRF : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

    }
    protected void DataList1_ItemCommand(object source, DataListCommandEventArgs e)
    {
        if (e.CommandName == "AddToCart")
        {
            int productId = Convert.ToInt32(e.CommandArgument);
            TextBox txtQuantity = (TextBox)e.Item.FindControl("TextBox1");
            int quantity = Convert.ToInt32(txtQuantity.Text);

            if (Session["name"] != null)
            {
                // Redirect the user to the Cart page
               Response.Redirect("~/Login/Login.aspx");
            }
            else
            {
                // User is logged in, proceed to add item to cart
                // Add the product to the Cart table
                AddToCart(productId, txtQuantity.Text);
            }
            // User is not logged in, redirect to the login page
            Response.Redirect("~/AddtoCart/Cart.aspx");
        }
    }

    protected void cmdAddToCart(object sender, CommandEventArgs e)
    {

    }
    private void AddToCart(int productId, string quantity)
    {
        try
        {
            string connectionString = ConfigurationManager.ConnectionStrings["ConnectionString"].ConnectionString;
            using (SqlConnection connection = new SqlConnection(connectionString))
            {
                string query = "INSERT INTO Cart (ProductId, SizeDescription, Quantity, NetTTF, GstTTF, Company, Image) SELECT productIdMrf, sizeanddescriptionMrf, @Quantity, netTTFMrf, gstnetTTFMrf, companyMrf, imageMrf FROM Mrf WHERE productIdMrf = @ProductId; ";
                using (SqlCommand command = new SqlCommand(query, connection))
                {
                    // Assuming you can retrieve these values from the DataList control
                    string sizeDescription = ""; // Get the size description from the DataList control
                    decimal netTTF = 0; // Get the net TTF from the DataList control
                    decimal gstTTF = 0; // Get the GST TTF from the DataList control
                    string company = ""; // Get the company from the DataList control
                    string image = ""; // Get the image URL from the DataList control

                    command.Parameters.AddWithValue("@ProductId", productId);
                    command.Parameters.AddWithValue("@SizeDescription", sizeDescription);
                    command.Parameters.AddWithValue("@Quantity", quantity);
                    command.Parameters.AddWithValue("@NetTTF", netTTF);
                    command.Parameters.AddWithValue("@GstTTF", gstTTF);
                    command.Parameters.AddWithValue("@Company", company);
                    command.Parameters.AddWithValue("@Image", image);

                    connection.Open();
                    command.ExecuteNonQuery();
                }
                // Insert billing details into Bill table
                string billQuery = "INSERT INTO Bill (pname, price, quantity, subtotal, total, gstnum, gst, UserID) SELECT ProductId, SizeDescription, Quantity, NetTTF, GstTTF, Company, Image FROM Cart WHERE ProductId = @ProductId";
                using (SqlCommand billCommand = new SqlCommand(billQuery, connection))
                {
                    billCommand.Parameters.AddWithValue("@Id", productId);
                    billCommand.Parameters.AddWithValue("@Quantity", quantity);
                    billCommand.Parameters.AddWithValue("@gstnum", 18); // Example GST number
                    billCommand.Parameters.AddWithValue("@pname", Session["name"].ToString());

                    billCommand.ExecuteNonQuery();
                }
            }
        }
        catch (Exception ex)
        {
            // Handle the exception
            Response.Write("An error occurred while adding the item to the cart: " + ex.Message);
        }
    }
    protected void SqlDataSource1_Selecting(object sender, SqlDataSourceSelectingEventArgs e)
    {

    }
}