using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace HealthCare
{
    public partial class FindDoctor : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Populate specialties and ratings on initial load
                InitializeSpecialties();
                InitializeRatings();
            }
        }

        private void InitializeSpecialties()
        {
            ddlSpecialty.Items.Clear();
            ddlSpecialty.Items.Add(new ListItem("--Select--", ""));
            ddlSpecialty.Items.Add(new ListItem("Cardiologist", "Cardiologist"));
            ddlSpecialty.Items.Add(new ListItem("Dentist", "Dentist"));
            ddlSpecialty.Items.Add(new ListItem("Neurologist", "Neurologist"));
        }

        private void InitializeRatings()
        {
            ddlRating.Items.Clear();
            ddlRating.Items.Add(new ListItem("--Select--", ""));
            ddlRating.Items.Add(new ListItem("4 stars & above", "4"));
            ddlRating.Items.Add(new ListItem("3 stars & above", "3"));
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            string specialty = ddlSpecialty.SelectedValue;
            string rating = ddlRating.SelectedValue;

            // Simulate data retrieval based on the selected filters
            List<Doctor> doctors = GetFilteredDoctors(specialty, rating);

            // Update the map with doctor locations
            UpdateMapWithDoctors(doctors);
        }

        private List<Doctor> GetFilteredDoctors(string specialty, string rating)
        {
            // Placeholder method to simulate data retrieval
            // Replace this with actual data retrieval logic

            var allDoctors = new List<Doctor>
            {
                new Doctor { Name = "Dr. A", Specialty = "Cardiologist", Rating = 4.5, Lat = -34.397, Lng = 150.644 },
                new Doctor { Name = "Dr. B", Specialty = "Dentist", Rating = 3.5, Lat = -34.407, Lng = 150.654 },
                new Doctor { Name = "Dr. C", Specialty = "Neurologist", Rating = 4.0, Lat = -34.417, Lng = 150.664 },
                new Doctor { Name = "Dr. D", Specialty = "Cardiologist", Rating = 5.0, Lat = -34.427, Lng = 150.674 }
            };

            // Filter doctors based on the selected specialty and rating
            var filteredDoctors = allDoctors.FindAll(d =>
                (string.IsNullOrEmpty(specialty) || d.Specialty == specialty) &&
                (string.IsNullOrEmpty(rating) || d.Rating >= double.Parse(rating))
            );

            return filteredDoctors;
        }

        private void UpdateMapWithDoctors(List<Doctor> doctors)
        {
            // Generate JavaScript code to update the map with doctor locations
            string script = "function initMap() { " +
                            "var map = new google.maps.Map(document.getElementById('map'), { zoom: 12, center: { lat: -34.397, lng: 150.644 } });";

            foreach (var doctor in doctors)
            {
                script += $"var marker = new google.maps.Marker({{ position: {{ lat: {doctor.Lat}, lng: {doctor.Lng} }}, map: map, title: '{doctor.Name}' }}); " +
                          $"var infowindow = new google.maps.InfoWindow({{ content: '<div><strong>{doctor.Name}</strong><br>Rating: {doctor.Rating} stars</div>' }}); " +
                          $"marker.addListener('click', function() {{ infowindow.open(map, marker); }});";
            }

            script += " } initMap();";

            // Register the script on the page
            ClientScript.RegisterStartupScript(this.GetType(), "UpdateMap", script, true);
        }

        public class Doctor
        {
            public string Name { get; set; }
            public string Specialty { get; set; }
            public double Rating { get; set; }
            public double Lat { get; set; }
            public double Lng { get; set; }
        }
    }
}