using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Vezbe8.Models;
using Vezbe8.Services;

namespace Vezbe8
{
    public partial class Login : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            Users korisnik = new Users
            {
                Email = txtEmail.Text,
                Lozinka = txtLozinka.Text
            };
            Users noviKorisnik = new Users();
            UsersServices korisnickiServis = new UsersServices();
            noviKorisnik = korisnickiServis.Prijava(korisnik);
            if (noviKorisnik.Ime != null)
            {
                Session["Ime"] = korisnik.Ime;
                Session["Uloga"] = korisnik.Uloga;
                Response.Redirect("Welcome.aspx");
            }
            else
            {
                lblStatus.Text = "Pogrešan email ili lozinka.";
                lblStatus.ForeColor = System.Drawing.Color.Red;
            }
                
            
        }
    }
}