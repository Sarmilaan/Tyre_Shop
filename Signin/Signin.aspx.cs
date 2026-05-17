using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class Login : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

        // Ensure that validation is enabled for this page
        this.UnobtrusiveValidationMode = UnobtrusiveValidationMode.None;
    }

    protected void StoreSignInData(string username, string password, string email, string mobile, string adhaar, string pincode, string gst, string address)
    {
        // Connection string to your database
        string connectionString = ConfigurationManager.ConnectionStrings["ConnectionString"].ConnectionString;

        // SQL query to check if a user with the same email or mobile number already exists
        string checkQuery = "SELECT COUNT(*) FROM [User] WHERE [email] = @email OR [mobile] = @mobile OR [adhaar]=@adhaar OR [gst]=@gst ";

        // SQL query to insert user sign-in data into a table
        string insertQuery = "INSERT INTO [User] ([name], [userpass], [email], [mobile], [adhaar], [pincode], [gst], [address]) " +
                             "VALUES (@name, @userpass, @email, @mobile, @adhaar, @pincode, @gst, @address)";

        // Create a connection to the database
        using (SqlConnection connection = new SqlConnection(connectionString))
        {
            // Check if a user with the same email or mobile number already exists
            using (SqlCommand checkCommand = new SqlCommand(checkQuery, connection))
            {
                checkCommand.Parameters.AddWithValue("@email", email);
                checkCommand.Parameters.AddWithValue("@mobile", mobile);
                checkCommand.Parameters.AddWithValue("@adhaar", adhaar);
                checkCommand.Parameters.AddWithValue("@gst", gst);

                connection.Open();
                int existingUsersCount = (int)checkCommand.ExecuteScalar();
                connection.Close();

                if (existingUsersCount > 0)
                {
                    lblError.Text = "User with the same details already exists.";
                    lblError.ForeColor = System.Drawing.Color.Red;
                    return;
                }
            }

            // Create a command to execute the insert SQL query
            using (SqlCommand insertCommand = new SqlCommand(insertQuery, connection))
            {
                // Add parameters to the insert command
                insertCommand.Parameters.AddWithValue("@name", username);
                insertCommand.Parameters.AddWithValue("@userpass", password);
                insertCommand.Parameters.AddWithValue("@email", email);
                insertCommand.Parameters.AddWithValue("@mobile", mobile);
                insertCommand.Parameters.AddWithValue("@adhaar", adhaar);
                insertCommand.Parameters.AddWithValue("@pincode", pincode);
                insertCommand.Parameters.AddWithValue("@gst", gst);
                insertCommand.Parameters.AddWithValue("@address", address);

                try
                {
                    // Open the database connection
                    connection.Open();
                    // Execute the insert SQL query
                    insertCommand.ExecuteNonQuery();
                    // Redirect to the login page after successful sign-in
                    Response.Redirect("~/Login/Login.aspx");
                }
                catch (Exception ex)
                {
                    // Handle any database connection or query errors
                    lblError.Text = "Error: " + ex.Message;
                    lblError.ForeColor = System.Drawing.Color.Red;
                }
            }
        }
    }


    protected void btnSignin_Click(object sender, EventArgs e)
    {
        // Retrieve user sign-in data from form fields
        string username = txtName.Text;
        string password = txtPassword.Text;
        string email = txtEmail.Text;
        string mobile = txtMobNum.Text;
        string adhaar = txtAdhaar.Text;
        string pincode = txtPincode.Text;
        string gst = txtGst.Text;
        string address = txtAddress.Text;

        // Store user sign-in data into the database
        StoreSignInData(username, password, email, mobile, adhaar, pincode, gst, address);
    }
}
