using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace EDUQuiz
{
    public partial class Openclass : Page
    {
        protected int classId
        {
            get { return ViewState["ClassId"] != null ? (int)ViewState["ClassId"] : 0; }
            set { ViewState["ClassId"] = value; }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Session["UserID"] == null)
                    Response.Redirect("Login.aspx");

                if (!string.IsNullOrEmpty(Request.QueryString["class_id"]) &&
                    int.TryParse(Request.QueryString["class_id"], out int id))
                {
                    classId = id; // store in ViewState
                    LoadClassDetails();
                }
                else
                {
                    lblClassCode.Text = "⚠ No class selected!";
                }
            }

        }

        private void LoadClassDetails()
        {
            string connStr = ConfigurationManager.ConnectionStrings["DefaultConnection"].ConnectionString;
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string query = @"SELECT name, section, subject, class_code 
                                 FROM classes 
                                 WHERE class_id = @ClassId AND user_id = @UserId";

                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@ClassId", classId);
                cmd.Parameters.AddWithValue("@UserId", Session["UserID"]);

                conn.Open();
                SqlDataReader reader = cmd.ExecuteReader();
                if (reader.Read())
                {
                    lblClassName.InnerText = reader["name"].ToString();
                    lblClassSection.InnerText = reader["section"].ToString() + " / " + reader["subject"].ToString();

                    string code = reader["class_code"].ToString();
                    pnlInput.Visible = string.IsNullOrEmpty(code);
                    pnlDisplay.Visible = !string.IsNullOrEmpty(code);
                    lblClassCode.Text = string.IsNullOrEmpty(code) ? "" : "Your Class Code: " + code;
                }
                reader.Close();
            }
        }

        protected void btnSubmitCode_Click(object sender, EventArgs e)
        {
            if (Session["UserID"] == null) Response.Redirect("Login.aspx");

            string enteredCode = txtClassCode.Text.Trim();
            if (string.IsNullOrEmpty(enteredCode) || classId == 0) return;

            string connStr = ConfigurationManager.ConnectionStrings["DefaultConnection"].ConnectionString;
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string query = @"UPDATE classes 
                                 SET class_code = @ClassCode 
                                 WHERE class_id = @ClassId AND user_id = @UserId";

                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@ClassCode", enteredCode);
                cmd.Parameters.AddWithValue("@ClassId", classId);
                cmd.Parameters.AddWithValue("@UserId", Session["UserID"]);

                conn.Open();
                int rows = cmd.ExecuteNonQuery();

                if (rows > 0)
                {
                    lblClassCode.Text = "Your Class Code: " + enteredCode;
                    pnlInput.Visible = false;
                    pnlDisplay.Visible = true;
                }
                else
                {
                    lblClassCode.Text = "❌ Could not save class code.";
                }
            }
        }

        protected void btnChangeCode_Click(object sender, EventArgs e)
        {
            txtClassCode.Text = "";
            pnlInput.Visible = true;
            pnlDisplay.Visible = false;
        }

        protected void btnPostAnnouncement_Click(object sender, EventArgs e)
        {
            if (!string.IsNullOrWhiteSpace(txtAnnouncement.Text))
            {
                Label announcementLabel = new Label();
                announcementLabel.Text = $"<div class='bg-gray-100 p-4 rounded-lg mb-4'>{Server.HtmlEncode(txtAnnouncement.Text)}</div>";
                pnlStream.Controls.Add(announcementLabel);
                txtAnnouncement.Text = string.Empty;
            }
        }

        // Redirect to CreateQuiz.aspx
        protected void btnCreateQuiz_Click(object sender, EventArgs e)
        {
            if (classId > 0)
                Response.Redirect($"CreateQuiz.aspx?class_id={classId}");
        }


        protected void btnViewQuiz_Click(object sender, EventArgs e)
        {
            // Use the property directly — do NOT redeclare a local variable
            if (classId != 0)
            {
                Response.Redirect($"ViewQuiz.aspx?class_id={classId}");
            }
            else
            {
                // Optional: show alert if classId not found
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('Class not found.');", true);
            }
        }




    }
}
