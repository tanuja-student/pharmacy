<%@ Page Title="Add User" Language="C#" MasterPageFile="~/Site.Master"
AutoEventWireup="true" CodeBehind="Users.aspx.cs"
Inherits="pharmacy2.Users" %>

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
        cursor: pointer;
        font-size: 15px;
        transition: 0.3s ease;
    }

    .btn:hover {
        transform: scale(1.02);
        background: linear-gradient(to right, #1e88e5, #1565c0);
    }

    .msg {
        text-align:center;
        margin-top:10px;
        font-weight:200;
    }

    .success { color: green; }
    .error { color: red; }
</style>

</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

<div class="form-card">

    <h2>👤 Add User</h2>

    <asp:TextBox ID="txtUsername" runat="server" CssClass="input" placeholder="Username" />
    
    <asp:TextBox ID="txtPassword" runat="server" CssClass="input" 
        TextMode="Password" placeholder="Password" />

    <asp:DropDownList ID="ddlRole" runat="server" CssClass="input">
        <asp:ListItem Text="Select Role" Value="" />
        <asp:ListItem Text="Admin" Value="Admin" />
        <asp:ListItem Text="User" Value="User" />
    </asp:DropDownList>

    <asp:Button ID="btnAddUser" runat="server"
        Text="Add User"
        CssClass="btn"
        OnClick="btnAddUser_Click" />

    <asp:Label ID="lblMsg" runat="server" CssClass="msg" />

</div>

</asp:Content>