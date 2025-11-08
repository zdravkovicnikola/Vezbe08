<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="Vezbe8.Login" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Prijava</title>
    <meta charset="utf-8" />
    <style>
        body { font-family: Segoe UI, Arial; margin: 40px; }
        .card { max-width: 420px; padding: 24px; border: 1px solid #ddd; border-radius: 8px; }
        .row { margin-bottom: 12px; }
        .btn { padding: 8px 14px; border: 1px solid #0d6efd; background: #0d6efd; color: #fff; border-radius: 6px; cursor: pointer; }
        .input { width: 100%; padding: 8px; border: 1px solid #ccc; border-radius: 6px; }
        .muted { color: #666; font-size: 12px; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <h2>Prijava</h2>
        <div class="card">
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
                <asp:Button ID="btnLogin" runat="server" Text="Prijavi se" CssClass="btn" OnClick="btnLogin_Click" />
            </div>

            <asp:Label ID="lblStatus" runat="server" ForeColor="Red" />
            <div class="row muted">Nemaš nalog? <a href="Registracija.aspx">Registruj se</a></div>
        </div>
    </form>
</body>
</html>
