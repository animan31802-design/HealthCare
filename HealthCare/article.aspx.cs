using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace HealthCare
{
    public partial class article : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Example data source
                var messages = new List<string>
        {
            "Nothing else is dynamic on the frontpage except if there is an animated gif as motd and it would get WMC more users, raise awareness of its high-quality contents, and get its contents more exposure. I don't know if it's possible to check for slow Internet connection and only load further images for not super slow bandwidth. Lots of websites have slideshows and I think it loads only a scaled down version, not the full resolution. The carbon footprint note is beside the point, it would cause a bit more traffic but not extra emissions and in that regard is if anything a distraction, just like discussions about smartphone recharging are when a year worth of recharging is compensated by avoiding one <50 km car drive, that people still widely frequently engage in, and a miniscule percentage of people's spent monthly carbon budget.\r\nIs there a way to make the slideshow only show for nonslow Internet connections? Also it would need to be lazy loading so the next image is only loaded a few seconds before the next image is shown. Prototyperspective (talk) 11:38, 16 July 2024 (UTC)",
            "Message for card 2",
            "Message for card 3"
        };

                // Bind data to Repeater
                MessagesRepeater.DataSource = messages.Select(m => new { Message = m });
                MessagesRepeater.DataBind();
            }
        }
    }
}