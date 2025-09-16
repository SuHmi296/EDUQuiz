using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;


namespace EDUQuiz   // ✅ must match Inherits in .aspx
{
    public partial class Calendar : System.Web.UI.Page   // ✅ class name = Calendar
    {
        private string connStr = ConfigurationManager.ConnectionStrings["DefaultConnection"].ConnectionString;
        private int currentUserId = 1; // Example: replace with logged-in user ID from Session

        // Event model
        public class Event
        {
            public int Id { get; set; }
            public string Title { get; set; }
            public DateTime Date { get; set; }
            public string Color { get; set; }
            public int UserId { get; set; }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindUpcomingEvents();
            }
        }

        private List<Event> GetEvents()
        {
            var list = new List<Event>();
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string query = "SELECT Id, Title, EventDate, Color, UserId FROM Events WHERE UserId = @UserId";
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@UserId", currentUserId);
                conn.Open();

                SqlDataReader reader = cmd.ExecuteReader();
                while (reader.Read())
                {
                    list.Add(new Event
                    {
                        Id = reader.GetInt32(0),
                        Title = reader.GetString(1),
                        Date = reader.GetDateTime(2),
                        Color = reader.GetString(3),
                        UserId = reader.GetInt32(4)
                    });
                }
            }
            return list;
        }

        private void AddEvent(string title, DateTime date, string color)
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string query = "INSERT INTO Events (Title, EventDate, Color, UserId) VALUES (@Title, @Date, @Color, @UserId)";
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@Title", title);
                cmd.Parameters.AddWithValue("@Date", date);
                cmd.Parameters.AddWithValue("@Color", color);
                cmd.Parameters.AddWithValue("@UserId", currentUserId);

                conn.Open();
                cmd.ExecuteNonQuery();
            }
        }

        protected void CalendarControl_DayRender(object sender, System.Web.UI.WebControls.DayRenderEventArgs e)
        {
            var events = GetEvents();
            var dayEvents = events.Where(ev => ev.Date.Date == e.Day.Date).ToList();

            foreach (var ev in dayEvents)
            {
                e.Cell.Controls.Add(new System.Web.UI.LiteralControl(
                    $"<div class='w-2 h-2 rounded-full {ev.Color}' title='{ev.Title}'></div>"
                ));
            }
        }

        protected void CalendarControl_SelectionChanged(object sender, EventArgs e)
        {
            var events = GetEvents();
            DateTime selectedDate = CalendarControl.SelectedDate;
            var selectedEvents = events.Where(ev => ev.Date.Date == selectedDate).ToList();

            if (selectedEvents.Any())
            {
                lblNoEvents.Text = $"Events on {selectedDate:MM/dd/yyyy}: " +
                                   string.Join(", ", selectedEvents.Select(ev => ev.Title));
                lblNoEvents.Visible = true;
            }
        }

        private void BindUpcomingEvents()
        {
            var events = GetEvents();
            var upcoming = events.Where(ev => ev.Date >= DateTime.Today)
                                 .OrderBy(ev => ev.Date).ToList();
            if (upcoming.Any())
            {
                rptUpcomingEvents.DataSource = upcoming;
                rptUpcomingEvents.DataBind();
                lblNoEvents.Visible = false;
            }
            else
            {
                rptUpcomingEvents.DataSource = null;
                rptUpcomingEvents.DataBind();
                lblNoEvents.Visible = true;
            }
        }

        protected void btnAddEvent_Click(object sender, EventArgs e)
        {
            AddEvent("Dynamic Event", DateTime.Today.AddDays(3), "bg-blue-500");
            BindUpcomingEvents();
        }
    }
}
