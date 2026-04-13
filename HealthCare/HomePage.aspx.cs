using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace HealthCare
{
    public partial class HomePage : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void BookTktImgBtn_Click(object sender, ImageClickEventArgs e)
        {
            Response.Redirect("DietChatPage1.aspx");
        }

        protected void CancelTktImgBtn_Click(object sender, ImageClickEventArgs e)
        {
            Response.Redirect("CalorieCounterPage.aspx");
        }

        protected void ViewTktImgBtn_Click(object sender, ImageClickEventArgs e)
        {
            Response.Redirect("consultancyMode.aspx");
        }

        protected void ViewTktStsImgBtn_Click(object sender, ImageClickEventArgs e)
        {
            Response.Redirect("article.aspx");
        }

        protected void ViewProfileImgBtn_Click(object sender, ImageClickEventArgs e)
        {
            Response.Redirect("ViewProfilePage.aspx");
        }
    }
}