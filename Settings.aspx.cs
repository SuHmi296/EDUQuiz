using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace EDUQuiz
{
    public partial class Settings : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                try
                {
                    // Read cookie set by client-side JS or previous server code
                    HttpCookie cookie = Request.Cookies["theme"];
                    if (cookie != null && !string.IsNullOrWhiteSpace(cookie.Value))
                    {
                        string theme = cookie.Value.Trim().ToLowerInvariant();

                        // defensive check that ddlTheme exists
                        if (ddlTheme != null)
                        {
                            if (theme == "dark" || theme == "light")
                            {
                                // ensure value exists in list (safer)
                                try
                                {
                                    ddlTheme.SelectedValue = theme;
                                }
                                catch (ArgumentOutOfRangeException)
                                {
                                    // if cookie has unexpected value, set to light
                                    ddlTheme.SelectedValue = "light";
                                }
                            }
                        }
                        else
                        {
                            // helpful debug output if control is null
                            System.Diagnostics.Debug.WriteLine("ddlTheme is null in Page_Load. Check runat='server' and designer file.");
                        }
                    }
                }
                catch (Exception ex)
                {
                    // Log for debugging (don't show full exception to users)
                    System.Diagnostics.Debug.WriteLine("Error in Settings.Page_Load: " + ex.ToString());
                }
            }
        }
        protected void btnSaveSettings_Click(object sender, EventArgs e)
        {
            try
            {
                string selectedTheme = "light";
                if (ddlTheme != null && !string.IsNullOrEmpty(ddlTheme.SelectedValue))
                {
                    selectedTheme = ddlTheme.SelectedValue;
                }

                HttpCookie cookie = new HttpCookie("theme", selectedTheme)
                {
                    Path = "/",
                    Expires = DateTime.UtcNow.AddYears(1)
                };
                Response.Cookies.Add(cookie);

                // Optionally show a message (ValidationSummary or Literal) that changes saved
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine("Error in btnSaveSettings_Click: " + ex.ToString());
            }
        
        }

        protected void ddlTheme_SelectedIndexChanged(object sender, EventArgs e)
        {
            string selectedTheme = ddlTheme.SelectedValue;

            if (selectedTheme == "dark")
            {
                // Add dark mode class to body
                Page.ClientScript.RegisterStartupScript(
                    this.GetType(),
                    "SetDarkMode",
                    "document.body.classList.add('dark');",
                    true
                );
            }
            else
            {
                // Remove dark mode class from body
                Page.ClientScript.RegisterStartupScript(
                    this.GetType(),
                    "SetLightMode",
                    "document.body.classList.remove('dark');",
                    true
                );
            }
        }


        // Settings.aspx.cs
        
        

    }


}
