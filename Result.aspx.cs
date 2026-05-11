using System;

namespace PersonalityTestApp
{
    public partial class Result : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            string image = Request.QueryString["image"];
            string result = "";

            if (image == "Mountain")
            {
                result = "Adventurous and independent thinker. You love challenges and freedom.";
            }
            else if (image == "Forest")
            {
                result = "Calm, introspective, and nature-loving. You value peace and deep connections.";
            }
            else if (image == "Ocean")
            {
                result = "Creative, emotional, and free-spirited. You seek depth and exploration.";
            }
            else
            {
                result = "No image selected. Please try again.";
            }

            lblResult.Text = result;
        }
    }
}