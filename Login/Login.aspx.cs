using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Configuration;

public partial class Login_Login : Page
{


    protected void Page_Load(object sender, EventArgs e)
    {

    }
    protected void btnUserLogin_Click(object sender, EventArgs e)
    {
    }

    protected void btnLogin_Click(object sender, EventArgs e)
    {
        // Trim inputs to remove leading and trailing whitespace
        string email = txtEmail.Text.Trim();
        string password = txtPassword.Text.Trim();

        // Check if email and password fields are empty
        if (string.IsNullOrWhiteSpace(email) || string.IsNullOrWhiteSpace(password))
        {
            lblErrorMessage.Text = "Please enter both email and password";
            lblErrorMessage.ForeColor = System.Drawing.Color.Red;
            return; // Exit the method
        }

        // Determine if the user is logging in as an admin or a regular user
        bool isAdmin = ddlRole.SelectedValue == "Admin";
        bool isUser = ddlRole.SelectedValue == "User";
        // Establish SQL connection
        string  ConnectionString = ConfigurationManager.ConnectionStrings["ConnectionString"].ConnectionString;

        using (SqlConnection con = new SqlConnection(ConnectionString))
        {
            // Prepare SQL command with parameters
            SqlCommand cmd = new SqlCommand(isAdmin ? "SELECT * FROM dbo.Admin WHERE email=@txtEmail AND pass=@txtPassword" :
                                                      "SELECT * FROM dbo.[User] WHERE email=@txtEmail AND userpass=@txtPassword", con);
            cmd.Parameters.AddWithValue("@txtEmail", txtEmail.Text);
            cmd.Parameters.AddWithValue("@txtPassword", txtPassword.Text);

            // Prepare SQL data adapter and data table
            SqlDataAdapter sda = new SqlDataAdapter(cmd);
            DataTable dt = new DataTable();

            try
            {
                con.Open();
                // Fill the data table with results from SQL query
                sda.Fill(dt);
            }
            catch (Exception ex)
            {
                // Handle any database connection or query errors
                lblErrorMessage.Text = "No Role Choosen!";
                lblErrorMessage.ForeColor = System.Drawing.Color.Red;
                return; // Exit the method
            }
            finally
            {
                con.Close(); // Close the connection
            }

            // Check if any rows were returned from the query
            if (dt.Rows.Count > 0)
            {
                // Redirect to homepage upon successful login
                if (isAdmin)
                {
                    Response.Redirect("~/Admin/AdminPanel.aspx");
                }
                if (isUser)
                {
                    Response.Redirect("~/Homepage/Homepage.aspx");
                }
            }
            else
            {
                // Display error message for incorrect login credentials
                lblErrorMessage.Text = "Your username and password are incorrect";
                lblErrorMessage.ForeColor = System.Drawing.Color.Red;
            }
        }
    }


    protected void btn_Click(object sender, EventArgs e)
    {

    }
}