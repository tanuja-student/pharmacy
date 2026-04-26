<%@ Page Title="View Users" Language="C#" MasterPageFile="~/Site.Master"
AutoEventWireup="true" CodeBehind="ViewUsers.aspx.cs"
Inherits="pharmacy2.ViewUsers" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

<style>
    .table-card {
        width: 95%;
        margin: 30px auto;
        background: white;
        padding: 20px;
        border-radius: 10px;
        box-shadow: 0 3px 15px rgba(0,0,0,0.1);
    }

    h2 {
        text-align: center;
        color: #1976d2;
    }

    .grid {
        width: 100%;
        border-collapse: collapse;
        margin-top: 20px;
    }

    .grid th {
        background: #1976d2;
        color: white;
        padding: 12px;
    }

    .grid td {
        padding: 10px;
        border-bottom: 1px solid #ddd;
        text-align: center;
    }

    .grid tr:hover {
        background: #f5f5f5;
    }

    .btn {
        padding: 6px 10px;
        border: none;
        border-radius: 5px;
        cursor: pointer;
        color: white;
        font-size: 13px;
        margin: 2px;
        text-decoration:none;
        display:inline-block;
    }

    .edit { background: #2196F3; }
    .delete { background: #e53935; }
    .save { background: #43a047; }
    .cancel { background: #757575; }

    .btn:hover {
        opacity: 0.85;
    }

    .grid input, .grid select {
        padding: 5px;
        border-radius: 4px;
        border: 1px solid #ccc;
    }
</style>

</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

<div class="table-card">

    <h2>👥 View Users</h2>

    <asp:GridView ID="gvUsers" runat="server" AutoGenerateColumns="false"
        CssClass="grid"
        DataKeyNames="UserID"
        OnRowEditing="gvUsers_RowEditing"
        OnRowCancelingEdit="gvUsers_RowCancelingEdit"
        OnRowUpdating="gvUsers_RowUpdating"
        OnRowDeleting="gvUsers_RowDeleting"
        OnRowDataBound="gvUsers_RowDataBound">

        <Columns>

            <asp:BoundField DataField="UserID" HeaderText="ID" ReadOnly="true" />

            <asp:BoundField DataField="Username" HeaderText="Username" />

            <asp:TemplateField HeaderText="Role">
                <ItemTemplate>
                    <%# Eval("Role") %>
                </ItemTemplate>
                <EditItemTemplate>
                    <asp:DropDownList ID="ddlEditRole" runat="server">
                        <asp:ListItem Text="Admin" Value="Admin" />
                        <asp:ListItem Text="User" Value="User" />
                    </asp:DropDownList>
                </EditItemTemplate>
            </asp:TemplateField>

            <asp:TemplateField HeaderText="Action">
                <ItemTemplate>

                    <asp:LinkButton ID="btnEdit" runat="server" CommandName="Edit" CssClass="btn edit">
                        <i class="fas fa-edit"></i> Edit
                    </asp:LinkButton>

                    <asp:LinkButton ID="btnDelete" runat="server" CommandName="Delete" CssClass="btn delete">
                        <i class="fas fa-trash"></i> Delete
                    </asp:LinkButton>

                </ItemTemplate>

                <EditItemTemplate>

                    <asp:LinkButton ID="btnUpdate" runat="server" CommandName="Update" CssClass="btn save">
                        <i class="fas fa-check"></i> Save
                    </asp:LinkButton>

                    <asp:LinkButton ID="btnCancel" runat="server" CommandName="Cancel" CssClass="btn cancel">
                        <i class="fas fa-times"></i> Cancel
                    </asp:LinkButton>

                </EditItemTemplate>

            </asp:TemplateField>

        </Columns>

    </asp:GridView>

</div>

</asp:Content>