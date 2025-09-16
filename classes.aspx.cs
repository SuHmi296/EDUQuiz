using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace EDUQuiz
{
    public partial class Classes : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["DefaultConnection"].ConnectionString;
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadClasses();
            }
        }

        private void LoadClasses()
        {
            if (Session["UserID"] == null)
            {
                Response.Redirect("Login.aspx");
                return;
            }

            int user_id = Convert.ToInt32(Session["UserID"]);
           

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string query = @"
            SELECT class_id, name, description, created_at
            FROM classes
            WHERE user_id = @user_id
            ORDER BY created_at DESC";

                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@user_id", user_id);

                    conn.Open();
                    SqlDataAdapter da = new SqlDataAdapter(cmd);
                    DataTable dt = new DataTable();
                    da.Fill(dt);

                    // Show "No classes" message if DataTable is empty
                    lblNoClasses.Visible = dt.Rows.Count == 0;

                    // Bind data to Repeater
                    rptClasses.DataSource = dt;
                    rptClasses.DataBind();
                }
            }
        }

        protected void rptClasses_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "OpenClass")
            {
                string classId = e.CommandArgument.ToString();
                Response.Redirect("Openclass.aspx?class_id=" + classId);
            }
        }


        protected void btnJoinClass_Click(object sender, EventArgs e)
        {
            string classCode = txtJoinClassCode.Text.Trim();

            if (string.IsNullOrEmpty(classCode))
            {
                ClientScript.RegisterStartupScript(
                    this.GetType(),
                    "alert",
                    "alert('Please enter a class code.');",
                    true
                );
            }
            else
            {
                ClientScript.RegisterStartupScript(
                    this.GetType(),
                    "alert",
                    $"alert('Joining class with code: {classCode}');",
                    true
                );
            }
        }



        protected void btnCreateClass_Click(object sender, EventArgs e)
        {
            // ✅ Get logged-in user ID from session
            if (Session["UserID"] == null)
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "warn", "alert('User not logged in.');", true);
                return;
            }

            int user_id = Convert.ToInt32(Session["UserID"]);

            string className = txtClassName.Text.Trim();
            string section = txtSection.Text.Trim();
            string subject = txtSubject.Text.Trim();
            string description = txtRoom.Text.Trim();

            if (string.IsNullOrEmpty(className))
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "warn", "alert('Class name is required.');", true);
                return;
            }

            string connStr = System.Configuration.ConfigurationManager
                .ConnectionStrings["DefaultConnection"]
                .ConnectionString;

            try
            {
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    string query = @"
                INSERT INTO classes (name, section, subject, description, created_at, user_id) 
                VALUES (@name, @section, @subject, @description, GETDATE(), @user_id)";

                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        cmd.Parameters.AddWithValue("@name", className);
                        cmd.Parameters.AddWithValue("@section", string.IsNullOrEmpty(section) ? (object)DBNull.Value : section);
                        cmd.Parameters.AddWithValue("@subject", string.IsNullOrEmpty(subject) ? (object)DBNull.Value : subject);
                        cmd.Parameters.AddWithValue("@description", string.IsNullOrEmpty(description) ? (object)DBNull.Value : description);
                        cmd.Parameters.AddWithValue("@user_id", user_id);

                        conn.Open();
                        cmd.ExecuteNonQuery();
                    }
                }

                // ✅ Redirect to classes.aspx after success
                Response.Redirect("classes.aspx", false);
                Context.ApplicationInstance.CompleteRequest();
            }
            catch (Exception ex)
            {
                string errorMessage = ex.Message.Replace("'", "\\'").Replace("\r", "").Replace("\n", "");
                ScriptManager.RegisterStartupScript(this, this.GetType(), "err", $"alert('Error: {errorMessage}');", true);

                System.Diagnostics.Debug.WriteLine("❌ Error creating class: " + ex);
            }
        }

    }
}
