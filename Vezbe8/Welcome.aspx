<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Welcome.aspx.cs" Inherits="Vezbe8.Welcome" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Dobrodošli</title>
    <meta charset="utf-8" />
    <style>
        body { font-family: Segoe UI, Arial; margin: 40px; }
        .badge { display: inline-block; background: #e9f2ff; color: #0b5ed7; padding: 4px 8px; border-radius: 12px; }
        .btn { padding: 8px 14px; border: 1px solid #6c757d; background: #f8f9fa; color: #333; border-radius: 6px; cursor: pointer; }
        .btn-danger { border-color: #dc3545; background: #dc3545; color: #fff; }
        .card { padding: 16px; border: 1px solid #ddd; border-radius: 8px; margin-top: 16px; }
        table { border-collapse: collapse; width: 100%; }
        th, td { border: 1px solid #ddd; padding: 6px 8px; text-align: left; }
        th { background: #f3f6ff; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <h2>
            <asp:Label ID="lblPozdrav" runat="server" />
            &nbsp; <span class="badge"><asp:Label ID="lblUloga" runat="server" /></span>
        </h2>

        <asp:Panel ID="pnlAdmin" runat="server" Visible="false" CssClass="card">
            <h3>Administracija korisnika</h3>
            <asp:Button ID="btnPrikaziKorisnike" runat="server" Text="Prikaži sve korisnike" CssClass="btn" OnClick="btnPrikaziKorisnike_Click" />
            <hr />
            <asp:Panel ID="pnlKorisnici" runat="server" Visible="false">
                <asp:GridView ID="gvKorisnici" runat="server" AutoGenerateColumns="False" AllowSorting="True" DataKeyNames="UserID" DataSourceID="SqlDataSource1">
                    <Columns>
                        <asp:BoundField DataField="UserID" HeaderText="UserID" InsertVisible="False" ReadOnly="True" SortExpression="UserID" />
                        <asp:BoundField DataField="Ime" HeaderText="Ime" SortExpression="Ime" />
                        <asp:BoundField DataField="Prezime" HeaderText="Prezime" SortExpression="Prezime" />
                        <asp:BoundField DataField="Email" HeaderText="Email" SortExpression="Email" />
                        <asp:BoundField DataField="Lozinka" HeaderText="Lozinka" SortExpression="Lozinka" />
                        <asp:BoundField DataField="Uloga" HeaderText="Uloga" SortExpression="Uloga" />
                    </Columns>
                </asp:GridView>
                <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:Vezbe8 %>" SelectCommand="SELECT * FROM [Users]"></asp:SqlDataSource>
            </asp:Panel>
        </asp:Panel>

        <asp:Panel ID="pnlUser" runat="server" Visible="false" CssClass="card">
            <h3>Korisnički deo</h3>
            <p>Ovo je sadržaj namenjen ulogovanom korisniku.</p>
        </asp:Panel>

        <div style="margin-top:16px;">
            <asp:Button ID="btnOdjava" runat="server" Text="Odjavi se" CssClass="btn btn-danger" OnClick="btnOdjava_Click" />
        </div>
    </form>
</body>
</html>
