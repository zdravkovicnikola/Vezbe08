<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Registracija.aspx.cs" Inherits="Vezbe8.Registracija" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Registracija</title>
    <meta charset="utf-8" />
    <style>
        body { font-family: Segoe UI, Arial; margin: 40px; }
        .card { max-width: 480px; padding: 24px; border: 1px solid #ddd; border-radius: 8px; }
        .row { margin-bottom: 12px; }
        .btn { padding: 8px 14px; border: 1px solid #0d6efd; background: #0d6efd; color: #fff; border-radius: 6px; cursor: pointer; }
        .btn:disabled { opacity: .6; cursor: not-allowed; }
        .input { width: 100%; padding: 8px; border: 1px solid #ccc; border-radius: 6px; }
        .muted { color: #666; font-size: 12px; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <h2>Registracija</h2>
        <div class="card">
            <div class="row">
                <label>Ime</label>
                <asp:TextBox ID="txtIme" runat="server" CssClass="input" />
                <asp:RequiredFieldValidator runat="server" ControlToValidate="txtIme" ErrorMessage="Obavezno" ForeColor="Red" Display="Dynamic" />
            </div>

            <div class="row">
                <label>Prezime</label>
                <asp:TextBox ID="txtPrezime" runat="server" CssClass="input" />
                <asp:RequiredFieldValidator runat="server" ControlToValidate="txtPrezime" ErrorMessage="Obavezno" ForeColor="Red" Display="Dynamic" />
            </div>

            <div class="row">
                <label>Email</label>
                <asp:TextBox ID="txtEmail" runat="server" CssClass="input" TextMode="Email" />
                <asp:RequiredFieldValidator runat="server" ControlToValidate="txtEmail" ErrorMessage="Obavezno" ForeColor="Red" Display="Dynamic" />
            </div>

            <div class="row">
                <label>Lozinka</label>
                <asp:TextBox ID="txtLozinka" runat="server" CssClass="input" TextMode="Password" />
                <asp:RequiredFieldValidator runat="server" ControlToValidate="txtLozinka" ErrorMessage="Obavezno" ForeColor="Red" Display="Dynamic" />
            </div>

            <div class="row">
                <asp:Button ID="btnRegistruj" runat="server" Text="Registruj se" CssClass="btn" OnClick="btnRegistruj_Click" />
            </div>

            <asp:Label ID="lblPoruka" runat="server" />
            <div class="row muted">Već imaš nalog? <a href="Login.aspx">Prijavi se</a></div>
        </div>
    </form>
</body>
</html>