using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Vezbe8
{
    public partial class Welcome : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["Ime"] == null)
                Response.Redirect("Login.aspx");

            lblPozdrav.Text = $"Dobrodošao, {Session["Ime"]}!";

            if (Session["Uloga"].ToString() == "Admin")
            {
                btnPrikaziKorisnike.Visible = true;
                lblUloga.Text = "Uloga: Administrator – možeš upravljati korisnicima.";
            }
            else
                lblUloga.Text = "Uloga: Korisnik – možeš pregledati svoj profil.";
        }

        protected void btnOdjava_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Response.Redirect("Login.aspx");
        }

        protected void btnPrikaziKorisnike_Click(object sender, EventArgs e)
        {
            gvKorisnici.Visible = true;
        }
    }
}