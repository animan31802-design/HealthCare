using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.Script.Serialization;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace HealthCare
{
    public partial class DietChatPage2 : System.Web.UI.Page
    {
        string fileRoutePath;
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Retrieve the query string parameter
                string param = Request.QueryString["param"];

                // Display a message based on the parameter
                if (param != null)
                {
                    fileRoutePath = param;
                }
            }
        }
        public string GetImageUrlsJson()
        {
            // Define the folder path
            string folderPath = Server.MapPath("~/Images/"+fileRoutePath);

            // Define image file extensions
            string[] imageExtensions = new[] { "*.png", "*.jpg", "*.jpeg", "*.gif", "*.bmp", "*.tiff" };

            // Get all image files from the folder
            var files = imageExtensions.SelectMany(ext => Directory.GetFiles(folderPath, ext)).ToArray();

            // Convert file paths to relative URLs
            string[] imageUrls = files.Select(file => ResolveUrl("~/Images/" + fileRoutePath + "/" + Path.GetFileName(file))).ToArray();

            // Serialize the array to a JSON string
            JavaScriptSerializer js = new JavaScriptSerializer();
            return js.Serialize(imageUrls);
        }
    }
}