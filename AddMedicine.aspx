<%@ Page Title="Add Medicine" Language="C#" MasterPageFile="~/Site.Master"
AutoEventWireup="true" CodeBehind="AddMedicine.aspx.cs"
Inherits="pharmacy2.AddMedicine" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

<style>
.form-card {
    width: 380px;
    margin: 40px auto;
    background: white;
    padding: 20px;
    border-radius: 10px;
    box-shadow: 0 3px 15px rgba(0,0,0,0.1);
}

h2 {
    text-align: center;
    color: #1976d2;
}

.input {
    width: 100%;
    padding: 10px;
    margin: 6px 0;
    border: 1px solid #ccc;
    border-radius: 6px;
}

.btn {
    width: 100%;
    padding: 12px;
    margin-top: 10px;
    background: linear-gradient(to right, #2196F3, #0d47a1);
    color: white;
    border: none;
    border-radius: 6px;
}

.msg {
    text-align:center;
    margin-top:10px;
}

.success { color: green; }
.error { color: red; }
</style>

</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

<div class="form-card">

    <h2>➕ Add Medicine</h2>

    <asp:TextBox ID="txtMedName" runat="server" CssClass="input" placeholder="Medicine Name" />
    <asp:TextBox ID="txtCompany" runat="server" CssClass="input" placeholder="Company" />
    <asp:TextBox ID="txtPrice" runat="server" CssClass="input" placeholder="Price" />
    <asp:TextBox ID="txtQuantity" runat="server" CssClass="input" placeholder="Quantity" />

    <!-- USER CAN SELECT DATE -->
    <asp:TextBox ID="txtAddedDate" runat="server" CssClass="input" TextMode="Date" />

    <asp:Button ID="btnAdd" runat="server"
        Text="Add Medicine"
        CssClass="btn"
        OnClick="btnAdd_Click" />

    <asp:Label ID="lblMsg" runat="server" CssClass="msg" />

</div>

</asp:Content>