using System;

namespace DemoWebAndValidationControl
{
    public partial class Success : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["Name"] != null)
            {
                litMessage.Text =
                    "Welcome <b>" +
                    Session["Name"] +
                    "</b><br/><br/>" +

                    "Department : <b>" +
                    Session["Department"] +
                    "</b><br/><br/>" +

                    "Your registration has been completed successfully.";
            }
            else
            {
                litMessage.Text =
                    "Your registration has been completed successfully.";
            }
        }
    }
}
