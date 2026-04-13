using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace HealthCare
{
    public partial class CalorieCounterPage : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnCalculate_Click(object sender, EventArgs e)
        {
            int age;
            double weight, height;
            if (int.TryParse(txtAge.Text, out age) &&
                double.TryParse(txtWeight.Text, out weight) &&
                double.TryParse(txtHeight.Text, out height))
            {
                string gender = ddlGender.SelectedValue;
                string activityLevel = ddlActivityLevel.SelectedValue;

                double bmr = CalculateBMR(age, weight, height, gender);
                double tdee = CalculateTDEE(bmr, activityLevel);

                lblResult.Text = $"Your BMR is {bmr:F2} calories/day.<br/>" +
                                 $"Your TDEE is {tdee:F2} calories/day.";
            }
            else
            {
                lblResult.Text = "Please enter valid numbers.";
            }
        }

        private double CalculateBMR(int age, double weight, double height, string gender)
        {
            // Harris-Benedict Equation
            if (gender == "Male")
            {
                return 88.362 + (13.397 * weight) + (4.799 * height) - (5.677 * age);
            }
            else
            {
                return 447.593 + (9.247 * weight) + (3.098 * height) - (4.330 * age);
            }
        }

        private double CalculateTDEE(double bmr, string activityLevel)
        {
            // Activity level multipliers
            double activityMultiplier;
            switch (activityLevel)
            {
                case "Sedentary":
                    activityMultiplier = 1.2;
                    break;
                case "Light":
                    activityMultiplier = 1.375;
                    break;
                case "Moderate":
                    activityMultiplier = 1.55;
                    break;
                case "Active":
                    activityMultiplier = 1.725;
                    break;
                case "ExtraActive":
                    activityMultiplier = 1.9;
                    break;
                default:
                    activityMultiplier = 1.2;
                    break;
            }
            return bmr * activityMultiplier;
        }
    }
}