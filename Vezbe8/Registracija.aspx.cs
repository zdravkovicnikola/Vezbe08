using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.EnterpriseServices;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Vezbe8.Models;
using Vezbe8.Services;

namespace Vezbe8
{
    public partial class Registracija : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnRegistruj_Click(object sender, EventArgs e)
        { 
           UsersServices korisnickiServis = new UsersServices();
           Users korisnik = new Users
           {
               Ime = txtIme.Text,
               Prezime = txtPrezime.Text,
               Email = txtEmail.Text,
               Lozinka = txtLozinka.Text
           };

            //Users korisnik1 = new Users();
            //korisnik1.Email = txtEmail.Text;
            //korisnik1.Lozinka = txtLozinka.Text;

            string poruka = korisnickiServis.Registruj(korisnik);
           lblPoruka.Text = poruka;
        }
        
            
    }
}
