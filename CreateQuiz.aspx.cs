using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace EDUQuiz
{
    public partial class CreateQuiz : Page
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
                // Initialize DataTable for storing quiz questions in memory
                DataTable dt = new DataTable();
                dt.Columns.Add("Question");
                dt.Columns.Add("OptionA");
                dt.Columns.Add("OptionB");
                dt.Columns.Add("OptionC");
                dt.Columns.Add("OptionD");
                dt.Columns.Add("CorrectAnswer");

                ViewState["Questions"] = dt;
            }
        }

        protected void btnAddQuestion_Click(object sender, EventArgs e)
        {
            DataTable dt = ViewState["Questions"] as DataTable;
            if (dt != null)
            {
                DataRow dr = dt.NewRow();
                dr["Question"] = txtQuestion.Text.Trim();
                dr["OptionA"] = txtOptionA.Text.Trim();
                dr["OptionB"] = txtOptionB.Text.Trim();
                dr["OptionC"] = txtOptionC.Text.Trim();
                dr["OptionD"] = txtOptionD.Text.Trim();
                dr["CorrectAnswer"] = ddlAnswer.SelectedValue;

                dt.Rows.Add(dr);

                gvQuestions.DataSource = dt;
                gvQuestions.DataBind();

                ViewState["Questions"] = dt;

                lblMessage.Text = "✅ Question added successfully.";

                // Clear input fields
                txtQuestion.Text = "";
                txtOptionA.Text = "";
                txtOptionB.Text = "";
                txtOptionC.Text = "";
                txtOptionD.Text = "";
                ddlAnswer.SelectedIndex = 0;
            }
        }

        protected void btnFinishQuiz_Click(object sender, EventArgs e)
        {
            DataTable dt = ViewState["Questions"] as DataTable;
            if (dt != null && dt.Rows.Count > 0)
            {
                string quizTitle = txtTitle.Text.Trim();
                string quizDescription = txtDescription.Text.Trim();
                DateTime? quizDeadline = null;
                if (!string.IsNullOrEmpty(txtDeadline.Text))
                    quizDeadline = DateTime.Parse(txtDeadline.Text);

                if (string.IsNullOrEmpty(quizTitle))
                {
                    lblMessage.Text = "⚠️ Please enter a quiz title.";
                    return;
                }

                // Get the class ID dynamically
                int classId = 0;
                if (!string.IsNullOrEmpty(Request.QueryString["class_id"]))
                    int.TryParse(Request.QueryString["class_id"], out classId);

                if (classId == 0)
                {
                    lblMessage.Text = "⚠️ Class not found.";
                    return;
                }

                string connStr = ConfigurationManager.ConnectionStrings["DefaultConnection"].ConnectionString;

                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    conn.Open();

                    // Insert quiz
                    string insertQuiz = @"
                INSERT INTO quizzes (class_id, title, description, created_by, deadline)
                VALUES (@ClassId, @Title, @Description, @CreatedBy, @Deadline);
                SELECT SCOPE_IDENTITY();";

                    SqlCommand cmdQuiz = new SqlCommand(insertQuiz, conn);
                    cmdQuiz.Parameters.AddWithValue("@ClassId", classId);
                    cmdQuiz.Parameters.AddWithValue("@Title", quizTitle);
                    cmdQuiz.Parameters.AddWithValue("@Description", quizDescription);
                    cmdQuiz.Parameters.AddWithValue("@CreatedBy", Session["UserID"]);
                    cmdQuiz.Parameters.AddWithValue("@Deadline", (object)quizDeadline ?? DBNull.Value);

                    int quizId = Convert.ToInt32(cmdQuiz.ExecuteScalar());

                    // Insert each question into 'questions' table and options into 'options' table
                    foreach (DataRow row in dt.Rows)
                    {
                        string insertQuestion = @"
                    INSERT INTO questions (quiz_id, question_text, question_type)
                    VALUES (@QuizId, @QuestionText, @QuestionType);
                    SELECT SCOPE_IDENTITY();";

                        SqlCommand cmdQuestion = new SqlCommand(insertQuestion, conn);
                        cmdQuestion.Parameters.AddWithValue("@QuizId", quizId);
                        cmdQuestion.Parameters.AddWithValue("@QuestionText", row["Question"].ToString());
                        cmdQuestion.Parameters.AddWithValue("@QuestionType", "MCQ");

                        int questionId = Convert.ToInt32(cmdQuestion.ExecuteScalar());

                        // Insert options into 'options' table
                        string[] optionTexts = new string[]
                        {
                    row["OptionA"].ToString(),
                    row["OptionB"].ToString(),
                    row["OptionC"].ToString(),
                    row["OptionD"].ToString()
                        };
                        char correctAnswer = row["CorrectAnswer"].ToString()[0]; // "A", "B", "C", "D"

                        for (int i = 0; i < optionTexts.Length; i++)
                        {
                            SqlCommand cmdOption = new SqlCommand(@"
                        INSERT INTO options (question_id, option_text, is_correct)
                        VALUES (@QuestionId, @OptionText, @IsCorrect)", conn);

                            cmdOption.Parameters.AddWithValue("@QuestionId", questionId);
                            cmdOption.Parameters.AddWithValue("@OptionText", optionTexts[i]);
                            cmdOption.Parameters.AddWithValue("@IsCorrect", (correctAnswer == "ABCD"[i]) ? 1 : 0);

                            cmdOption.ExecuteNonQuery();
                        }
                    }

                    // Clear form and show success
                    lblMessage.Text = $"🎉 Quiz saved successfully with {dt.Rows.Count} questions!";
                    ViewState["Questions"] = null;
                    gvQuestions.DataSource = null;
                    gvQuestions.DataBind();
                    txtTitle.Text = "";
                    txtDescription.Text = "";
                    txtDeadline.Text = "";

                    string script = $@"
                alert('🎉 Quiz saved successfully with {dt.Rows.Count} questions!');
                window.location='Openclass.aspx?class_id={classId}';
            ";
                    ScriptManager.RegisterStartupScript(this, GetType(), "QuizSaved", script, true);
                }
            }
            else
            {
                lblMessage.Text = "⚠️ Please add at least one question before finishing.";
            }
        }

      /*  protected void ButtonToBack_Click(object sender, EventArgs e)
        {
            if (Session["class_id"] != null)
            {
                int classId = Convert.ToInt32(Session["class_id"]);
                Response.Redirect($"Openclass.aspx?id={classId}");
            }
            else
            {
                // fallback if no class is selected
                Response.Redirect("Openclass.aspx");
            }
        }*/
    }
}