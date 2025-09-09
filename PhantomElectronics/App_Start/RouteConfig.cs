using System.Web.Routing;
using Microsoft.AspNet.FriendlyUrls;

namespace PhantomElectronics
{
    public static class RouteConfig
    {
        public static void RegisterRoutes(RouteCollection routes)
        {
            var settings = new FriendlyUrlSettings();
            settings.AutoRedirectMode = RedirectMode.Permanent;
            routes.EnableFriendlyUrls(settings);

            routes.MapPageRoute(
                "CheckoutRoute",
                "Checkout",
                "~/Checkout.aspx"
            );

            routes.MapPageRoute(
                "AdminRoute",
                "Admin",
                "~/Admin.aspx"
            );

            routes.MapPageRoute(
                "AdminLoginRoute",
                "Admin/Login",
                "~/AdminLogin.aspx"
            );
        }
    }
}