using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace EDUQuiz
{
    public partial class TakeQuiz : Page
    {
        protected int QuizID
        {
            get { return ViewState["QuizID"] != null ? (int)ViewState["QuizID"] : 0; }
            set { ViewState["QuizID"] = value; }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (!string.IsNullOrEmpty(Request.QueryString["id"]) &&
                    int.TryParse(Request.QueryString["id"], out int id))
                {
                    QuizID = id;
                    LoadQuiz();
                }
                else
                {
                    Response.Redirect("ViewQuiz.aspx");
                }
            }
        }

        private void LoadQuiz()
        {
            string connStr = ConfigurationManager.ConnectionStrings["DefaultConnection"].ConnectionString;

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                conn.Open();

                // Get quiz title & description
                SqlCommand cmdQuiz = new SqlCommand("SELECT title, description FROM quizzes WHERE quiz_id=@QuizID", conn);
                cmdQuiz.Parameters.AddWithValue("@QuizID", QuizID);
                SqlDataReader reader = cmdQuiz.ExecuteReader();
                if (reader.Read())
                {
                    lblQuizTitle.Text = reader["title"].ToString();
                    litQuizDescription.Text = reader["description"].ToString();
                }
                reader.Close();

                // Get questions with options
                SqlCommand cmd = new SqlCommand(@"
                    SELECT q.question_id, q.question_text, o.option_id, o.option_text
                    FROM questions q
                    LEFT JOIN options o ON o.question_id = q.question_id
                    WHERE q.quiz_id = @QuizID
                    ORDER BY q.question_id, o.option_id", conn);
                cmd.Parameters.AddWithValue("@QuizID", QuizID);

                DataTable dt = new DataTable();
                dt.Load(cmd.ExecuteReader());

                // Group options per question
                var questions = dt.AsEnumerable()
                    .GroupBy(r => new { QuestionID = r["question_id"], QuestionText = r["question_text"] })
                    .Select(g => new
                    {
                        QuestionID = g.Key.QuestionID,
                        QuestionText = g.Key.QuestionText,
                        Options = g.Select(o => new { OptionID = o["option_id"], OptionText = o["option_text"] }).ToList()
                    }).ToList();

                rptQuestions.DataSource = questions;
                rptQuestions.DataBind();
            }
        }

        protected void rptQuestions_ItemDataBound(object sender, RepeaterItemEventArgs e)
        {
            if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
            {
                dynamic question = e.Item.DataItem;
                RadioButtonList rbl = (RadioButtonList)e.Item.FindControl("rblOptions");
                HiddenField hfQuestion = (HiddenField)e.Item.FindControl("hfQuestionID");

                hfQuestion.Value = question.QuestionID.ToString();
                rbl.Items.Clear();

                foreach (var opt in question.Options)
                {
                    rbl.Items.Add(new ListItem(opt.OptionText.ToString(), opt.OptionID.ToString()));
                }
            }
        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            string connStr = ConfigurationManager.ConnectionStrings["DefaultConnection"].ConnectionString;
            int score = 0;
            int totalQuestions = rptQuestions.Items.Count;

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                conn.Open();

                // Insert submission
                SqlCommand cmdSubmission = new SqlCommand("INSERT INTO submissions (user_id, quiz_id) OUTPUT INSERTED.submission_id VALUES (@UserID, @QuizID)", conn);
                cmdSubmission.Parameters.AddWithValue("@UserID", Session["UserID"]);
                cmdSubmission.Parameters.AddWithValue("@QuizID", QuizID);
                int submissionId = (int)cmdSubmission.ExecuteScalar();

                // Loop through questions and save answers
                foreach (RepeaterItem item in rptQuestions.Items)
                {
                    HiddenField hfQuestion = (HiddenField)item.FindControl("hfQuestionID");
                    RadioButtonList rbl = (RadioButtonList)item.FindControl("rblOptions");

                    if (!string.IsNullOrEmpty(rbl.SelectedValue))
                    {
                        int questionId = int.Parse(hfQuestion.Value);
                        int selectedOptionId = int.Parse(rbl.SelectedValue);

                        // Check if correct
                        SqlCommand cmdCheck = new SqlCommand("SELECT is_correct FROM options WHERE option_id=@OptionID", conn);
                        cmdCheck.Parameters.AddWithValue("@OptionID", selectedOptionId);
                        bool isCorrect = Convert.ToBoolean(cmdCheck.ExecuteScalar());
                        if (isCorrect) score++;

                        // Insert answer
                        SqlCommand cmdAnswer = new SqlCommand("INSERT INTO answers (submission_id, question_id, selected_option_id, is_correct) VALUES (@SubmissionID, @QuestionID, @OptionID, @IsCorrect)", conn);
                        cmdAnswer.Parameters.AddWithValue("@SubmissionID", submissionId);
                        cmdAnswer.Parameters.AddWithValue("@QuestionID", questionId);
                        cmdAnswer.Parameters.AddWithValue("@OptionID", selectedOptionId);
                        cmdAnswer.Parameters.AddWithValue("@IsCorrect", isCorrect ? 1 : 0);
                        cmdAnswer.ExecuteNonQuery();
                    }
                }

                // Update submission score
                SqlCommand cmdUpdateScore = new SqlCommand("UPDATE submissions SET score=@Score WHERE submission_id=@SubmissionID", conn);
                cmdUpdateScore.Parameters.AddWithValue("@Score", score);
                cmdUpdateScore.Parameters.AddWithValue("@SubmissionID", submissionId);
                cmdUpdateScore.ExecuteNonQuery();
            }

            // Show score on same page
            pnlResult.Visible = true;
            lblScore.Text = $"You scored {score} out of {totalQuestions}!";
            btnSubmit.Visible = false; // hide submit button after submission
        }

    }
}
