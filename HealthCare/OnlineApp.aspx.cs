using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace HealthCare
{
    public partial class OnlineApp : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Populate initial state or load default data if necessary
            }
        }

        protected void ddlSpecialization_SelectedIndexChanged(object sender, EventArgs e)
        {
            // Populate specialists based on the selected specialization
            ddlSpecialist.Items.Clear();
            ddlSpecialist.Items.Add(new ListItem("--Select Specialist--", ""));

            string specialization = ddlSpecialization.SelectedValue;
            if (specialization == "Cardiologist")
            {
                ddlSpecialist.Items.Add(new ListItem("Dr. Smith", "Smith"));
                ddlSpecialist.Items.Add(new ListItem("Dr. Johnson", "Johnson"));
            }
            else if (specialization == "Dermatologist")
            {
                ddlSpecialist.Items.Add(new ListItem("Dr. Brown", "Brown"));
                ddlSpecialist.Items.Add(new ListItem("Dr. Lee", "Lee"));
            }
            else if (specialization == "Pediatrician")
            {
                ddlSpecialist.Items.Add(new ListItem("Dr. Taylor", "Taylor"));
                ddlSpecialist.Items.Add(new ListItem("Dr. Davis", "Davis"));
            }

            ddlSpecialist.Enabled = ddlSpecialization.SelectedIndex > 0;
            txtDate.Enabled = ddlSpecialist.Enabled;
            txtTime.Enabled = ddlSpecialist.Enabled;
            btnSubmit.Enabled = ddlSpecialist.Enabled;
        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            // Process appointment booking
            string specialization = ddlSpecialization.SelectedValue;
            string specialist = ddlSpecialist.SelectedValue;
            string date = txtDate.Text;
            string time = txtTime.Text;

            // Here you would typically save this information to a database or send a confirmation
            // For demonstration purposes, we'll just show a success message
            Response.Write($"Appointment booked successfully with {specialist} ({specialization}) on {date} at {time}");
        }
    }
}