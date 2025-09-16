using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace EDUQuiz
{
    public partial class ViewQuiz : Page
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
                // Get class_id from query string
                if (!string.IsNullOrEmpty(Request.QueryString["class_id"]) &&
                    int.TryParse(Request.QueryString["class_id"], out int id))
                {
                    classId = id;
                    LoadQuizzes();
                }
                else
                {
                    Response.Redirect("Classes.aspx");
                }
            }
        }

        private void LoadQuizzes()
        {
            string connStr = ConfigurationManager.ConnectionStrings["DefaultConnection"].ConnectionString;

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string query = @"
                    SELECT quiz_id, title, description, created_at, deadline
                    FROM quizzes
                    WHERE class_id = @ClassId
                    ORDER BY created_at DESC";

                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@ClassId", classId);

                conn.Open();
                DataTable dt = new DataTable();
                dt.Load(cmd.ExecuteReader());

                rptQuizzes.DataSource = dt;
                rptQuizzes.DataBind();
            }
        }

        protected void btnTakeQuiz_Command(object sender, CommandEventArgs e)
        {
            int quizId = Convert.ToInt32(e.CommandArgument);
            Response.Redirect($"TakeQuiz.aspx?id={quizId}");
        }
    }
}
