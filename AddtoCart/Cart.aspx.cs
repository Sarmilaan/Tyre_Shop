using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class AddtoCart_Cart : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            LoadCart();
            //CalculateTotalPrice(); // Calculate total price on page load
            //UpdateTotalPriceLabel(); // Update lblTotalPrice after calculation
            lblTotalPrice.Text = CalculateTotalPrice().ToString();
        }
    }

    private void LoadCart()
    {
        try
        {
            if (Session["UserID"] != null)
            {
                string connectionString = ConfigurationManager.ConnectionStrings["ConnectionString"].ConnectionString;
                using (SqlConnection connection = new SqlConnection(connectionString))
                {
                    string query = "SELECT c.ProductId, p.SizeDescription, c.Quantity, p.NetTTF, p.GstTTF, p.Company, p.Image FROM Cart c INNER JOIN Products p ON c.ProductId = p.ProductId";
                    using (SqlCommand command = new SqlCommand(query, connection))
                    {
                        command.Parameters.AddWithValue("@name", Session["name"].ToString());
                        connection.Open();
                        SqlDataReader reader = command.ExecuteReader();
                        GridView1.DataSource = reader;
                        GridView1.DataBind();
                    }
                }
            }
        }
        catch (Exception ex)
        {
            // Handle the exception
            Response.Write("An error occurred while loading the cart items: " + ex.Message);
        }
    }


    protected void GridView1_RowDeleting(object sender, GridViewDeleteEventArgs e)
    {
        try
        {
            int productId = Convert.ToInt32(GridView1.DataKeys[e.RowIndex].Value);
            string connectionString = ConfigurationManager.ConnectionStrings["ConnectionString"].ConnectionString;
            using (SqlConnection connection = new SqlConnection(connectionString))
            {
                string query = "DELETE FROM Cart WHERE ProductId = @ProductId";
                using (SqlCommand command = new SqlCommand(query, connection))
                {
                    command.Parameters.AddWithValue("@ProductId", productId);
                    connection.Open();
                    command.ExecuteNonQuery();
                }
            }
            LoadCart(); // Reload cart after deletion
        }
        catch (Exception ex)
        {
            // Handle the exception
            Response.Write("An error occurred while deleting the item from the cart: " + ex.Message);
        }
    }
    protected void btnCart_Click(object sender, EventArgs e)
    {
        try
        {
            string connectionString = ConfigurationManager.ConnectionStrings["ConnectionString"].ConnectionString;
            using (SqlConnection connection = new SqlConnection(connectionString))
            {
                // Get user data
                string userQuery = "SELECT * FROM [User] WHERE name = @UserName";
                using (SqlCommand userCommand = new SqlCommand(userQuery, connection))
                {
                    userCommand.Parameters.AddWithValue("@UserName", Session["name"].ToString());
                    connection.Open();
                    SqlDataReader userReader = userCommand.ExecuteReader();
                    if (userReader.Read())
                    {
                        // Insert user data into the Bill table
                        string insertUserQuery = "INSERT INTO Bill (pname, price, quantity, subtotal, total, gstnum, gst, UserID) " +
                                                  "VALUES (@UserName, 0, 0, 0, 0, @GstNum, @UserGst, @UserID)";
                        using (SqlCommand insertUserCommand = new SqlCommand(insertUserQuery, connection))
                        {
                            insertUserCommand.Parameters.AddWithValue("@UserName", userReader["name"].ToString());
                            insertUserCommand.Parameters.AddWithValue("@GstNum", userReader["gst"].ToString()); // Assuming GST is stored in the 'gst' column
                            insertUserCommand.Parameters.AddWithValue("@UserGst", userReader["gst"].ToString());
                            insertUserCommand.Parameters.AddWithValue("@UserID", userReader["UserID"].ToString());
                            insertUserCommand.ExecuteNonQuery();
                        }
                    }
                    userReader.Close();
                }
                // Insert cart data into the Bill table
                string insertCartQuery = "INSERT INTO Bill (pname, price, quantity, subtotal, total, gstnum, gst, UserID) " +
                                         "SELECT p.SizeDescription, p.NetTTF, c.Quantity, c.Quantity * p.NetTTF, c.Quantity * (p.NetTTF + p.GstTTF), 0, 0, c.UserID " +
                                         "FROM Cart c " +
                                         "INNER JOIN Products p ON c.ProductId = p.ProductId " +
                                         "WHERE c.UserID = @UserID";
                using (SqlCommand insertCartCommand = new SqlCommand(insertCartQuery, connection))
                {
                    insertCartCommand.Parameters.AddWithValue("@UserID", Session["UserID"].ToString());
                    insertCartCommand.ExecuteNonQuery();
                }
            }
            // Update lblTotalPrice after inserting into Bill table
            lblTotalPrice.Text = CalculateTotalPrice().ToString();
        }

        catch (Exception ex)
        {
            
            // Handle the exception
            Response.Write("An error occurred while generating the bill.Contact ShopKeeper. ");
        }
    }


protected void GridView1_RowCommand(object sender, GridViewCommandEventArgs e)
    {
        if (e.CommandName == "btnDelete")
        {
            int index = Convert.ToInt32(e.CommandArgument);
            string cartID = GridView1.Rows[index].Cells[0].Text;
            string strcmd = "DELETE FROM Cart WHERE ProductID=@CartID";

            try
            {
                using (SqlConnection connection = new SqlConnection(ConfigurationManager.ConnectionStrings["ConnectionString"].ConnectionString))
                {
                    using (SqlCommand command = new SqlCommand(strcmd, connection))
                    {
                        command.Parameters.AddWithValue("@CartID", cartID);
                        connection.Open();
                        command.ExecuteNonQuery();
                    }
                }

                GridView1.DataBind();
                LoadCart();
            }
            catch (Exception ex)
            {
                // Handle the exception
                throw ex;
            }
        }

    }
    private decimal CalculateTotalPrice()
    {
        decimal totalPrice = 0;

        // Loop through each row in the GridView to calculate total price
        foreach (GridViewRow row in GridView1.Rows)
        {
            // Find controls in the row
            Label lblGstNetTTF = (Label)row.FindControl("lblGstNetTTF");
            TextBox txtQuantity = (TextBox)row.FindControl("TextBox1");

            if (lblGstNetTTF != null && txtQuantity != null)
            {
                // Parse values from controls
                decimal gstNetTTF = Convert.ToDecimal(lblGstNetTTF.Text);
                int quantity = Convert.ToInt32(txtQuantity.Text);

                // Calculate total price for the current row and add to total
                totalPrice += gstNetTTF * quantity;
            }
            else
            {
                // Handle the case where one or both controls are not found
                // Log or display an error message
            }
        }

        // Display total price in lblTotalPrice
        lblTotalPrice.Text = totalPrice.ToString();
        return totalPrice; // Return the calculated total price
    }


    protected void GridView1_SelectedIndexChanged(object sender, EventArgs e)
    {


    }

    protected void GridView1_SelectedIndexChanged1(object sender, EventArgs e)
    {
       
    }
   

}