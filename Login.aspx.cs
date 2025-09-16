using System;
using System.Data.SqlClient;
using System.Security.Cryptography;
using System.Text;
using System.Web.Security;
using System.Web.UI;
using System.Configuration;
namespace EDUQuiz
{
    public partial class Login : Page
    {
        protected void btnLogin_Click(object sender, EventArgs e)
        {
            if (txtUsername == null || txtPassword == null || chkRememberMe == null || lblMessage == null)
            {
                lblMessage.Text = "Page controls not initialized!";
                lblMessage.Visible = true;
                return;
            }

            string username = txtUsername.Text.Trim();
            string password = txtPassword.Text.Trim();

            if (string.IsNullOrEmpty(username) || string.IsNullOrEmpty(password))
            {
                lblMessage.Text = "Please enter username and password.";
                lblMessage.Visible = true;
                return;
            }

            var connStrSetting = System.Configuration.ConfigurationManager.ConnectionStrings["DefaultConnection"];
            if (connStrSetting == null)
            {
                lblMessage.Text = "Database connection not found!";
                lblMessage.Visible = true;
                return;
            }

            string connStr = connStrSetting.ConnectionString;

            try
            {
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    conn.Open();

                    string hashedPassword = HashPassword(password);

                    string query = "SELECT user_id, name FROM users WHERE name=@u AND password_hash=@p";
                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        cmd.Parameters.AddWithValue("@u", username);
                        cmd.Parameters.AddWithValue("@p", hashedPassword);

                        using (SqlDataReader reader = cmd.ExecuteReader())
                        {
                            if (reader.Read())
                            {
                                // ✅ Store session (fixed to "UserID")
                                Session["UserID"] = Convert.ToInt32(reader["user_id"]);
                                Session["Username"] = reader["name"].ToString();

                                FormsAuthentication.SetAuthCookie(username, chkRememberMe.Checked);

                                Response.Redirect("Classes.aspx", false);
                                Context.ApplicationInstance.CompleteRequest();
                            }
                            else
                            {
                                lblMessage.Text = "Invalid username or password.";
                                lblMessage.Visible = true;
                            }
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                lblMessage.Text = "Error: " + ex.Message;
                lblMessage.Visible = true;
            }
        }

        private string HashPassword(string password)
        {
            using (SHA256 sha256 = SHA256.Create())
            {
                byte[] bytes = sha256.ComputeHash(Encoding.UTF8.GetBytes(password));
                StringBuilder sb = new StringBuilder();
                foreach (byte b in bytes)
                {
                    sb.Append(b.ToString("x2"));
                }
                return sb.ToString();
            }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string returnUrl = Request.QueryString["ReturnUrl"];
                if (!string.IsNullOrEmpty(returnUrl) && returnUrl.ToLower().Contains("signup.aspx"))
                {
                    Response.Redirect("Signup.aspx");
                }
            }
        }
    }
}
