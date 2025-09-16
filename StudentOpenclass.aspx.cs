using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace EDUQuiz
{
    public partial class StudentOpenclass : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadClassDetails();
                LoadQuizzes();
            }
        }

        private void LoadClassDetails()
        {
            if (string.IsNullOrEmpty(Request.QueryString["class_id"]))
            {
                lblClassName.InnerText = "Class Not Found";
                lblClassDescription.InnerText = "";
                return;
            }

            if (!int.TryParse(Request.QueryString["class_id"], out int classId))
            {
                lblClassName.InnerText = "Invalid Class ID";
                lblClassDescription.InnerText = "";
                return;
            }

            string connStr = ConfigurationManager.ConnectionStrings["DefaultConnection"].ConnectionString;

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string query = "SELECT name, description FROM classes WHERE class_id = @ClassId";
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@ClassId", classId);
                    conn.Open();

                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        if (reader.Read())
                        {
                            lblClassName.InnerText = reader["name"].ToString();
                            lblClassDescription.InnerText = reader["description"].ToString();
                        }
                        else
                        {
                            lblClassName.InnerText = "Class Not Found";
                            lblClassDescription.InnerText = "";
                        }
                    }
                }
            }
        }

        private void LoadQuizzes()
        {
            if (string.IsNullOrEmpty(Request.QueryString["class_id"]))
                return;

            if (!int.TryParse(Request.QueryString["class_id"], out int classId))
                return;

            string connStr = ConfigurationManager.ConnectionStrings["DefaultConnection"].ConnectionString;

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string query = "SELECT quiz_id, title, description, deadline FROM quizzes WHERE class_id = @ClassId";
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@ClassId", classId);
                    conn.Open();

                    using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                    {
                        DataTable dt = new DataTable();
                        da.Fill(dt);

                        if (dt.Rows.Count > 0)
                        {
                            rptQuizzes.DataSource = dt;
                            rptQuizzes.DataBind();
                            lblNoQuizzes.Visible = false;
                        }
                        else
                        {
                            lblNoQuizzes.Visible = true;
                        }
                    }
                }
            }
        }

        //protected void rptQuizzes_ItemCommand(object source, RepeaterCommandEventArgs e)
        //{
        //    if (e.CommandName == "ViewQuiz")
        //    {
        //        string quizId = e.CommandArgument.ToString();
        //        Response.Redirect($"TakeQuiz.aspx?quiz_id={quizId}");
        //    }
        //}
        protected void rptQuizzes_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "TakeQuiz")
            {
                string quizId = e.CommandArgument.ToString();
                Response.Redirect($"TakeQuiz.aspx?id={quizId}");
            }
        }

        protected void btnTakeQuiz_Command(object sender, CommandEventArgs e)
        {
            int quizId = Convert.ToInt32(e.CommandArgument);
            Response.Redirect($"TakeQuiz.aspx?id={quizId}");
        }

    }
}
