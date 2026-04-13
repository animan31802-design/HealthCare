using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.Script.Serialization;
using System.Web.UI;
using System.Web.UI.WebControls;
using static HealthCare.OfflineApp;
using HealthCare.Models;
using System.Configuration;

namespace HealthCare
{
    public partial class OfflineApp : System.Web.UI.Page
    {
        // Sample data for specializations and specialists
        private List<Specialization> specializations;

        private List<Specialist> specialists;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                specializations = GetSpecializationsFromDatabase();
                specialists = GetSpecialistsFromDatabase();
                //(specialists,locations) = GetSpecialistsFromDatabase();
                LoadSpecializations();
            }

            // Expose specialist data as JSON to JavaScript
            var jsonSerializer = new JavaScriptSerializer();
            var specialistDataJson = jsonSerializer.Serialize(specialists);
            Page.ClientScript.RegisterStartupScript(this.GetType(), "SpecialistsData", $"var specialistsData = {specialistDataJson};", true);
        }

        private void LoadSpecializations()
        {
            specialization.DataSource = specializations;
            specialization.DataTextField = "Name";
            specialization.DataValueField = "Id";
            specialization.DataBind();
            //location.DataSource = locations;
        }

        protected void FindSpecialists(object sender, EventArgs e)
        {
            string specializationId = specialization.SelectedValue;
            //string Mylocation = location.SelectedValue;
            //if (!string.IsNullOrEmpty(specializationId) && !string.IsNullOrEmpty(Mylocation))
            if (!string.IsNullOrEmpty(specializationId))
            {
                LoadSpecialists(specializationId);
            }
        }

        private void LoadSpecialists(string specializationId)
        {
            var filteredSpecialists = specialists.FindAll(spec => spec.SpecializationId == specializationId);

            specialist.DataSource = filteredSpecialists;
            specialist.DataTextField = "Name";
            specialist.DataValueField = "Id";
            specialist.DataBind();
        }

        protected void ScheduleAppointment(object sender, EventArgs e)
        {
            string selectedSpecialistId = specialist.SelectedValue;
            string appointmentDate = appointmentDateTB.Text;
            string appointmentTime = appointmentTimeTB.Text;

            if (!string.IsNullOrEmpty(selectedSpecialistId) && !string.IsNullOrEmpty(appointmentDate) && !string.IsNullOrEmpty(appointmentTime))
            {
                SaveAppointment(selectedSpecialistId, appointmentDate, appointmentTime);
            }
        }

        private void SaveAppointment(string specialistId, string appointmentDate, string appointmentTime)
        {
            // Simulate saving appointment (e.g., in-memory or to a file)
            // In a real application, you would save this data to a database or another storage system
            // For now, just display a message
            // You can add further logic here if needed
        }

        // Helper classes for local data
        public class Specialization
        {
            public string Id { get; set; }
            public string Name { get; set; }
        }
        public string GetSpecialistsJson()
        {
            // Serialize the array to a JSON string
            JavaScriptSerializer js = new JavaScriptSerializer();
            return js.Serialize(specialists);
        }
        private List<Specialization> GetSpecializationsFromDatabase()
        {
            var specializationList = new List<Specialization>();
            string connectionString = ConfigurationManager.ConnectionStrings["ConnectionString"].ConnectionString + ";Integrated Security=True;MultipleActiveResultSets=True;";
            string query = "SELECT Id, Name FROM [dbo].[Specialization]";

            using (var connection = new SqlConnection(connectionString))
            {
                var command = new SqlCommand(query, connection);
                connection.Open();
                using (var reader = command.ExecuteReader())
                {
                    while (reader.Read())
                    {
                        var specialization = new Specialization
                        {
                            Id = reader["Id"].ToString(),
                            Name = reader["Name"].ToString()
                        };
                        specializationList.Add(specialization);
                    }
                }
            }

            return specializationList;
        }

        //private (List<Specialist>,List<string>) GetSpecialistsFromDatabase()
        private List<Specialist> GetSpecialistsFromDatabase()
        {
            //var locations = new HashSet<string>();
            var specialistList = new List<Specialist>();
            string connectionString = ConfigurationManager.ConnectionStrings["ConnectionString"].ConnectionString + ";Integrated Security=True;MultipleActiveResultSets=True;";
            string query = "SELECT Id, Name, SpecializationId, Latitude, Longitude, Location FROM [dbo].[Specialist]";

            using (var connection = new SqlConnection(connectionString))
            {
                var command = new SqlCommand(query, connection);
                connection.Open();
                using (var reader = command.ExecuteReader())
                {
                    while (reader.Read())
                    {
                        var specialist = new Specialist
                        {
                            Id = reader["Id"].ToString(),
                            Name = reader["Name"].ToString(),
                            SpecializationId = reader["SpecializationId"].ToString(),
                            Latitude = (double)reader["Latitude"],
                            Longitude = (double)reader["Longitude"],
                            Location = reader["Location"].ToString()
                        };
                        specialistList.Add(specialist);
                        //locations.Add(reader["Location"].ToString());
                    }
                }
            }

            //return (specialistList,locations.ToList());
            return specialistList;
        }
    }
}