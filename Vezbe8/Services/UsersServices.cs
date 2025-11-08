using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using Vezbe8.Models;
using System.Data.SqlClient;
using System.Configuration;

namespace Vezbe8.Services
{
    public class UsersServices
    {
        private readonly string connStr;
        public UsersServices()
        {
            connStr = ConfigurationManager.ConnectionStrings["Vezbe8"].ConnectionString;  
        }
        public string Registruj(Users korisnik)
        {
            using (var con = new SqlConnection(connStr))
            {
                con.Open();

                string sql = "INSERT INTO Users (Ime, Prezime, Email, Lozinka) VALUES (@i, @p, @e, @l)";
                using (var cmd = new SqlCommand(sql, con))
                {
                    cmd.Parameters.AddWithValue("@i", korisnik.Ime);
                    cmd.Parameters.AddWithValue("@p", korisnik.Prezime);
                    cmd.Parameters.AddWithValue("@e", korisnik.Email);
                    cmd.Parameters.AddWithValue("@l", korisnik.Lozinka);

                    int rows = cmd.ExecuteNonQuery();
                    if (rows > 0)
                        return "Uspešna registracija! Možete se prijaviti.";
                  
                    return "Email već postoji u bazi!";
                }
            }
        }

        public Users Prijava (Users korisnik)
        {
            Users noviKorisnik = new Users();
            using (var con = new SqlConnection(connStr))
            {
                con.Open();
                string sql = "SELECT Ime, Uloga FROM Users WHERE Email=@e AND Lozinka=@l";
                using (var cmd = new SqlCommand(sql, con))
                {
                    cmd.Parameters.AddWithValue("@e", korisnik.Email);
                    cmd.Parameters.AddWithValue("@l", korisnik.Lozinka);

                    var reader = cmd.ExecuteReader();
                    if (reader.Read())
                    {
                        noviKorisnik.Ime = reader["Ime"].ToString();
                        noviKorisnik.Uloga = reader["Uloga"].ToString();
                    }
                   
                }
            }
            return noviKorisnik;
        }
    }
}