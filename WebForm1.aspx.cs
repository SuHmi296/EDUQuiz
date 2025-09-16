using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.UI;

namespace EDUQuiz
{
    public partial class WebForm1 : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        // Join Class button event
        protected void btnJoinClass_Click(object sender, EventArgs e)
        {
            if (Session["UserID"] == null)
            {
                Response.Redirect("Login.aspx");
                return;
            }

            int userId = Convert.ToInt32(Session["UserID"]);
            string classCode = txtJoinClassCode.Text.Trim();

            if (string.IsNullOrEmpty(classCode))
            {
                lblJoinMessage.Text = "⚠ Please enter a class code.";
                return;
            }

            string connStr = ConfigurationManager.ConnectionStrings["DefaultConnection"].ConnectionString;
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                conn.Open();

                // 1. Check if class code exists
                string checkClassQuery = "SELECT class_id FROM classes WHERE class_code = @ClassCode";
                using (SqlCommand cmd = new SqlCommand(checkClassQuery, conn))
                {
                    cmd.Parameters.AddWithValue("@ClassCode", classCode);
                    object result = cmd.ExecuteScalar();

                    if (result == null)
                    {
                        lblJoinMessage.Text = "❌ Invalid class code.";
                        return;
                    }

                    int classId = Convert.ToInt32(result);

                    // 2. Check if already enrolled
                    string checkEnrollQuery = "SELECT COUNT(*) FROM enrollments WHERE user_id = @UserID AND class_id = @ClassID";
                    using (SqlCommand checkCmd = new SqlCommand(checkEnrollQuery, conn))
                    {
                        checkCmd.Parameters.AddWithValue("@UserID", userId);
                        checkCmd.Parameters.AddWithValue("@ClassID", classId);

                        int count = (int)checkCmd.ExecuteScalar();
                        if (count > 0)
                        {
                            lblJoinMessage.Text = "⚠ You are already enrolled in this class.";
                            return;
                        }
                    }

                    // 3. Insert into Enrollments
                    string insertQuery = "INSERT INTO enrollments (user_id, class_id, enrolled_at) VALUES (@UserID, @ClassID, GETDATE())";
                    using (SqlCommand insertCmd = new SqlCommand(insertQuery, conn))
                    {
                        insertCmd.Parameters.AddWithValue("@UserID", userId);
                        insertCmd.Parameters.AddWithValue("@ClassID", classId);

                        insertCmd.ExecuteNonQuery();
                    }

                    // 4. Redirect to enrolled classes page
                    Response.Redirect("Enrollment.aspx");
                }
            }
        }


        // Create Class button event
        protected void btnCreateClass_Click(object sender, EventArgs e)
        {
            string className = txtClassName.Text.Trim();
            string section = txtSection.Text.Trim();
            string subject = txtSubject.Text.Trim();
            string description = txtRoom.Text.Trim();

            if (string.IsNullOrEmpty(className))
            {
                ScriptManager.RegisterStartupScript(
                    this,
                    this.GetType(),
                    "warn",
                    "alert('Class name is required.');",
                    true
                );
                return;
            }

            string connStr = System.Configuration.ConfigurationManager.ConnectionStrings["DefaultConnection"].ConnectionString;

            try
            {
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    string query = @"INSERT INTO classes (name, section, subject, description, created_at, user_id) 
                 VALUES (@name, @section, @subject, @description, GETDATE(), @user_id)";

                    

                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        cmd.Parameters.AddWithValue("@name", className);
                        cmd.Parameters.AddWithValue("@section", string.IsNullOrEmpty(section) ? (object)DBNull.Value : section);
                        cmd.Parameters.AddWithValue("@subject", string.IsNullOrEmpty(subject) ? (object)DBNull.Value : subject);
                        cmd.Parameters.AddWithValue("@description", string.IsNullOrEmpty(description) ? (object)DBNull.Value : description);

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
                ScriptManager.RegisterStartupScript(
                    this,
                    this.GetType(),
                    "err",
                    $"alert('Error: {errorMessage}');",
                    true
                );

                // Debug log
                System.Diagnostics.Debug.WriteLine("❌ Error creating class: " + ex);
            }
        }
    }
}
