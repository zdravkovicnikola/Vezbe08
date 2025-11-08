using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace Vezbe8.Models
{
    public class Users
    {
        public int UserID { get; set; }
        public string Ime { get; set; }
        public string Prezime { get; set; }
        public string Email { get; set; }
        public string Lozinka { get; set; }
        public string Uloga { get; set; }
    }
}