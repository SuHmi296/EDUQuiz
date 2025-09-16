using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace EDUQuiz
{
    public partial class Enrollment : Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["DefaultConnection"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadEnrollments();
            }
        }

        protected void LoadEnrollments()
        {
            if (Session["UserId"] == null)
            {
                lblNoEnrollments.Visible = true;
                rptEnrollments.DataSource = null;
                rptEnrollments.DataBind();
                return;
            }

            int userId = Convert.ToInt32(Session["UserId"]);

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string query = @"
                    SELECT c.class_id AS ClassId, c.name AS ClassName, c.description AS Description, e.enrolled_at AS JoinedAt
                    FROM enrollments e
                    INNER JOIN classes c ON e.class_id = c.class_id
                    WHERE e.user_id = @UserId
                    ORDER BY e.enrolled_at DESC";

                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@UserId", userId);
                    SqlDataAdapter da = new SqlDataAdapter(cmd);
                    DataTable dt = new DataTable();
                    da.Fill(dt);

                    rptEnrollments.DataSource = dt;
                    rptEnrollments.DataBind();
                    lblNoEnrollments.Visible = dt.Rows.Count == 0;
                }
            }
        }

        protected void btnJoinClass_Click(object sender, EventArgs e)
        {
            if (Session["UserId"] == null)
            {
                lblJoinMessage.Text = "You must be logged in to join a class.";
                return;
            }

            string classCode = txtJoinClassCode.Text.Trim();
            if (string.IsNullOrEmpty(classCode))
            {
                lblJoinMessage.Text = "Class code cannot be empty.";
                return;
            }

            int userId = Convert.ToInt32(Session["UserId"]);

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                conn.Open();

                // Check if class exists
                string checkClassQuery = "SELECT class_id FROM classes WHERE class_code = @ClassCode";
                int? classId = null;
                using (SqlCommand cmd = new SqlCommand(checkClassQuery, conn))
                {
                    cmd.Parameters.AddWithValue("@ClassCode", classCode);
                    object result = cmd.ExecuteScalar();
                    if (result != null)
                        classId = Convert.ToInt32(result);
                    else
                    {
                        lblJoinMessage.Text = "Invalid class code.";
                        return;
                    }
                }

                // Check if user already enrolled
                string checkEnrollQuery = "SELECT COUNT(*) FROM enrollments WHERE user_id = @UserId AND class_id = @ClassId";
                using (SqlCommand cmdCheck = new SqlCommand(checkEnrollQuery, conn))
                {
                    cmdCheck.Parameters.AddWithValue("@UserId", userId);
                    cmdCheck.Parameters.AddWithValue("@ClassId", classId.Value);
                    int count = (int)cmdCheck.ExecuteScalar();
                    if (count > 0)
                    {
                        lblJoinMessage.Text = "You are already enrolled in this class.";
                        return;
                    }
                }

                // Insert enrollment
                string insertQuery = "INSERT INTO enrollments (user_id, class_id, enrolled_at) VALUES (@UserId, @ClassId, GETDATE())";
                using (SqlCommand cmdEnroll = new SqlCommand(insertQuery, conn))
                {
                    cmdEnroll.Parameters.AddWithValue("@UserId", userId);
                    cmdEnroll.Parameters.AddWithValue("@ClassId", classId.Value);
                    cmdEnroll.ExecuteNonQuery();
                }
            }

            lblJoinMessage.Text = "Successfully joined the class!";
            txtJoinClassCode.Text = "";

            // Refresh the enrollment list
            LoadEnrollments();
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
           // string description = txtRoom.Text.Trim();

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
                       // cmd.Parameters.AddWithValue("@description", string.IsNullOrEmpty(description) ? (object)DBNull.Value : description);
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

        protected void rptEnrollments_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "OpenEnrolledClass")
            {
                string classId = e.CommandArgument.ToString();
                if (!string.IsNullOrEmpty(classId))
                {
                    Response.Redirect($"StudentOpenclass.aspx?class_id={classId}");
                }
            }
        }
    }
}
