using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace EDUQuiz
{
    public partial class StudentQuiz : Page
    {
        protected int quizId = 1; // Replace with QueryString["quiz_id"]

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadQuiz();
            }
        }

        private void LoadQuiz()
        {
            string connStr = System.Configuration.ConfigurationManager.ConnectionStrings["DefaultConnection"].ConnectionString;
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                conn.Open();

                // Load quiz info
                SqlCommand cmdQuiz = new SqlCommand("SELECT title, description FROM quizzes WHERE quiz_id=@QuizId", conn);
                cmdQuiz.Parameters.AddWithValue("@QuizId", quizId);
                SqlDataReader readerQuiz = cmdQuiz.ExecuteReader();
                if (readerQuiz.Read())
                {
                    lblQuizTitle.Text = readerQuiz["title"].ToString();
                    lblQuizDescription.Text = readerQuiz["description"].ToString();
                }
                readerQuiz.Close();

                // Load questions
                SqlCommand cmdQuestions = new SqlCommand(
                    "SELECT question_id, question_text, OptionA, OptionB, OptionC, OptionD, CorrectAnswer FROM questions WHERE quiz_id=@QuizId ORDER BY question_id",
                    conn);
                cmdQuestions.Parameters.AddWithValue("@QuizId", quizId);
                SqlDataReader reader = cmdQuestions.ExecuteReader();

                while (reader.Read())
                {
                    int questionId = (int)reader["question_id"];
                    string questionText = reader["question_text"].ToString();

                    // Question label
                    Label lblQuestion = new Label
                    {
                        Text = $"<div class='mb-2 font-semibold text-teal-700'>{questionText}</div>",
                        ID = "lblQ" + questionId
                    };
                    pnlQuestions.Controls.Add(lblQuestion);

                    // RadioButtonList for options
                    RadioButtonList rbl = new RadioButtonList
                    {
                        ID = "rblQ" + questionId,
                        RepeatLayout = RepeatLayout.Flow,
                        CssClass = "mb-4 space-y-2"
                    };
                    rbl.Items.Add(new ListItem(reader["OptionA"].ToString(), "A"));
                    rbl.Items.Add(new ListItem(reader["OptionB"].ToString(), "B"));
                    rbl.Items.Add(new ListItem(reader["OptionC"].ToString(), "C"));
                    rbl.Items.Add(new ListItem(reader["OptionD"].ToString(), "D"));

                    pnlQuestions.Controls.Add(rbl);
                }
                reader.Close();
            }
        }

        protected void btnSubmitQuiz_Click(object sender, EventArgs e)
        {
            int userId = 1; // Replace with Session user ID

            string connStr = System.Configuration.ConfigurationManager.ConnectionStrings["DefaultConnection"].ConnectionString;
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                conn.Open();

                // 1. Create submission
                SqlCommand cmdSubmission = new SqlCommand(
                    "INSERT INTO submissions (user_id, quiz_id) OUTPUT INSERTED.submission_id VALUES (@UserId, @QuizId)", conn);
                cmdSubmission.Parameters.AddWithValue("@UserId", userId);
                cmdSubmission.Parameters.AddWithValue("@QuizId", quizId);
                int submissionId = (int)cmdSubmission.ExecuteScalar();

                int score = 0;

                // 2. Loop through each question
                foreach (Control ctrl in pnlQuestions.Controls)
                {
                    if (ctrl is RadioButtonList rbl && rbl.SelectedItem != null)
                    {
                        int questionId = int.Parse(rbl.ID.Replace("rblQ", ""));
                        string selectedOption = rbl.SelectedValue;

                        // Check correct answer
                        SqlCommand cmdCheck = new SqlCommand(
                            "SELECT CorrectAnswer FROM questions WHERE question_id=@QuestionId", conn);
                        cmdCheck.Parameters.AddWithValue("@QuestionId", questionId);
                        string correctAnswer = cmdCheck.ExecuteScalar().ToString();

                        bool isCorrect = selectedOption == correctAnswer;
                        if (isCorrect) score++;

                        // Insert into answers
                        SqlCommand cmdAnswer = new SqlCommand(
                            "INSERT INTO answers (submission_id, question_id, selected_option_id, is_correct) " +
                            "VALUES (@SubmissionId, @QuestionId, @SelectedOption, @IsCorrect)", conn);
                        cmdAnswer.Parameters.AddWithValue("@SubmissionId", submissionId);
                        cmdAnswer.Parameters.AddWithValue("@QuestionId", questionId);
                        cmdAnswer.Parameters.AddWithValue("@SelectedOption", selectedOption);
                        cmdAnswer.Parameters.AddWithValue("@IsCorrect", isCorrect ? 1 : 0);
                        cmdAnswer.ExecuteNonQuery();
                    }
                }

                // 3. Update score in submissions
                SqlCommand cmdUpdateScore = new SqlCommand("UPDATE submissions SET score=@Score WHERE submission_id=@SubmissionId", conn);
                cmdUpdateScore.Parameters.AddWithValue("@Score", score);
                cmdUpdateScore.Parameters.AddWithValue("@SubmissionId", submissionId);
                cmdUpdateScore.ExecuteNonQuery();

                lblMessage.Text = $"🎉 Quiz submitted! Your score: {score}";
            }
        }
    }
}
