using System;
using System.Web;
using System.Web.UI;
using System.Web.Routing;
using Microsoft.AspNet.FriendlyUrls.Resolvers;

namespace PhantomElectronics
{
    public partial class ViewSwitcher : System.Web.UI.UserControl
    {
        // Make properties public
        public string CurrentView { get; private set; }
        public string AlternateView { get; private set; }
        public string SwitchUrl { get; private set; }

        protected void Page_Load(object sender, EventArgs e)
        {
            var isMobile = WebFormsFriendlyUrlResolver.IsMobileView(new HttpContextWrapper(Context));
            CurrentView = isMobile ? "Mobile" : "Desktop";
            AlternateView = isMobile ? "Desktop" : "Mobile";

            var switchViewRoute = RouteTable.Routes["AspNet.FriendlyUrls.SwitchView"];
            if (switchViewRoute == null)
            {
                Visible = false;
                return;
            }

            SwitchUrl = GetRouteUrl("AspNet.FriendlyUrls.SwitchView", new { view = AlternateView })
                        + "?ReturnUrl=" + HttpUtility.UrlEncode(Request.RawUrl);
        }
    }
}