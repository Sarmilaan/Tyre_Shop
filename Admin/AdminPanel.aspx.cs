using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class AdminPanel : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            // Call a method to populate the GridView with user information
            PopulateUsersGrid();
        }
    }
    private void PopulateUsersGrid()
    {
        // Retrieve user information from your database or any other data source
        List<User> users = GetUserInformationFromDatabase();
        
    }
    // Sample method to retrieve user information from the database
    private List<User> GetUserInformationFromDatabase()
    {
        // Perform database query to retrieve user information
        // Example: SELECT UserId, Username, Email FROM Users
        // Execute the query and populate a List<User> with the results
        // Replace this with your actual database logic
        string connectionString = ConfigurationManager.ConnectionStrings["ConnectionString"].ConnectionString;

        using (SqlConnection connection = new SqlConnection(connectionString))
        {
            string query = "SELECT * FROM [User]";

            using (SqlCommand command = new SqlCommand(query, connection))
            {
                DataTable dt = new DataTable();
                SqlDataAdapter dtadp = new SqlDataAdapter();
                dtadp.SelectCommand = command;
                dtadp.Fill(dt);
                if(dt.Rows.Count>0)
                {
                    string name = dt.Rows[0]["name"].ToString();
                    string address = dt.Rows[0]["address"].ToString();
                    string email = dt.Rows[0]["email"].ToString();
                    string mobno = dt.Rows[0]["mobile"].ToString();
                    string adhaar = dt.Rows[0]["adhaar"].ToString();
                    string pincode = dt.Rows[0]["pincode"].ToString();
                    string gst = dt.Rows[0]["gst"].ToString();
                    string userpass = dt.Rows[0]["userpass"].ToString();
                }
                
            }
        }
        List<User> users = new List<User>
    {   
        new User { UserId = 1, Username = "user1", Email = "user1@example.com" },
        new User { UserId = 2, Username = "user2", Email = "user2@example.com" },
        // Add more users as needed
    };

        return users;
    }

    // Define a simple User class to represent user information
    public class User
    {
        public int UserId { get; set; }
        public string Username { get; set; }
        public string Email { get; set; }
        // Add more properties as needed
    }



    protected void btnAddCategories_Click(object sender, EventArgs e)
    {

    }

    protected void SqlDataSource1_Selecting(object sender, SqlDataSourceSelectingEventArgs e)
    {

    }
}