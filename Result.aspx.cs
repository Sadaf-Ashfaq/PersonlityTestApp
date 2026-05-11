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
                result = "🏔️ Adventurous and independent thinker. You love challenges and freedom. Mountains represent your ambitious spirit and desire to conquer new heights!";
            }
            else if (image == "Forest")
            {
                result = "🌲 Calm, introspective, and nature-loving. You value peace and deep connections. The forest reflects your nurturing and grounded personality!";
            }
            else if (image == "Ocean")
            {
                result = "🌊 Creative, emotional, and free-spirited. You seek depth and exploration. Like the ocean, you have mysterious depths and endless possibilities!";
            }
            else if (image == "Desert")
            {
                result = "🏜️ Resilient, patient, and self-reliant. You find beauty in simplicity and know how to survive challenges. The desert reveals your strong and enduring nature!";
            }
            else if (image == "City")
            {
                result = "🏙️ Ambitious, sociable, and goal-oriented. You thrive in dynamic environments and love connecting with others. The city shows your modern and driven personality!";
            }
            else if (image == "Waterfall")
            {
                result = "💦 Energetic, passionate, and unstoppable. You go with the flow but make a powerful impact wherever you go. Like a waterfall, you're both peaceful and powerful!";
            }
            else
            {
                result = "No image selected. Please try again.";
            }

            lblResult.Text = result;
        }
    }
}