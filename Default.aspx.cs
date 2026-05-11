using System;

namespace PersonalityTestApp
{
    public partial class Default : System.Web.UI.Page
    {
        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            string selected = "";
            if (optMountain.Checked) selected = "Mountain";
            else if (optForest.Checked) selected = "Forest";
            else if (optOcean.Checked) selected = "Ocean";
            else if (optDesert.Checked) selected = "Desert";
            else if (optCity.Checked) selected = "City";
            else if (optWaterfall.Checked) selected = "Waterfall";

            if (!string.IsNullOrEmpty(selected))
            {
                Response.Redirect($"Result.aspx?image={selected}");
            }
        }
    }
}