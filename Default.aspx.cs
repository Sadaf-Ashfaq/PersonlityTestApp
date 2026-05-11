using System;

namespace PersonalityTestApp  // Match your project name exactly
{
    public partial class Default : System.Web.UI.Page
    {
        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            string selected = "";
            if (optMountain.Checked) selected = "Mountain";
            else if (optForest.Checked) selected = "Forest";
            else if (optOcean.Checked) selected = "Ocean";

            if (!string.IsNullOrEmpty(selected))
            {
                Response.Redirect($"Result.aspx?image={selected}");
            }
        }
    }
}