<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="ViewMedicine.aspx.cs" Inherits="pharmacy2.ViewMedicine" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
.table-card {
    width: 95%;
    margin: 30px auto;
    background: white;
    padding: 20px;
    border-radius: 10px;
}

h2 {
    text-align:center;
    color:#1976d2;
}

.grid {
    width:100%;
    border-collapse:collapse;
    table-layout: fixed;
}

.grid th {
    background:#1976d2;
    color:white;
    padding:10px;
}

.grid td {
    padding:10px;
    text-align:center;
    border-bottom:1px solid #ddd;
    word-wrap: break-word;
}

.btn {
    padding:6px 10px;
    border-radius:5px;
    color:white;
    text-decoration:none;
    display:inline-block;
    width:80px;
    text-align:center;
}

.edit { background:#2196F3; }
.delete { background:#f44336; }
.update { background:#4CAF50; }
.cancel { background:#777; }

input {
    padding:5px;
    width:90%;
}
</style>

</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

<div class="table-card">

<h2>💊 Medicine Management</h2>

<asp:GridView ID="gvMedicine" runat="server"
    AutoGenerateColumns="False"
    CssClass="grid"
    DataKeyNames="MedID"
    OnRowEditing="gvMedicine_RowEditing"
    OnRowCancelingEdit="gvMedicine_RowCancelingEdit"
    OnRowUpdating="gvMedicine_RowUpdating"
    OnRowDeleting="gvMedicine_RowDeleting">

<Columns>

    <asp:BoundField DataField="MedID" HeaderText="ID" ReadOnly="true" />

    <asp:TemplateField HeaderText="Medicine">
        <ItemTemplate><%# Eval("MedName") %></ItemTemplate>
        <EditItemTemplate>
            <asp:TextBox ID="txtName" runat="server" Text='<%# Bind("MedName") %>' />
        </EditItemTemplate>
    </asp:TemplateField>

    <asp:TemplateField HeaderText="Company">
        <ItemTemplate><%# Eval("Company") %></ItemTemplate>
        <EditItemTemplate>
            <asp:TextBox ID="txtCompany" runat="server" Text='<%# Bind("Company") %>' />
        </EditItemTemplate>
    </asp:TemplateField>

    <asp:TemplateField HeaderText="Price">
        <ItemTemplate><%# Eval("Price") %></ItemTemplate>
        <EditItemTemplate>
            <asp:TextBox ID="txtPrice" runat="server" Text='<%# Bind("Price") %>' />
        </EditItemTemplate>
    </asp:TemplateField>

    <asp:TemplateField HeaderText="Quantity">
        <ItemTemplate><%# Eval("Quantity") %></ItemTemplate>
        <EditItemTemplate>
            <asp:TextBox ID="txtQty" runat="server" Text='<%# Bind("Quantity") %>' />
        </EditItemTemplate>
    </asp:TemplateField>

    <asp:TemplateField HeaderText="Added Date">
        <ItemTemplate>
            <%# Convert.ToDateTime(Eval("AddedDate")).ToString("yyyy-MM-dd") %>
        </ItemTemplate>
        <EditItemTemplate>
            <asp:TextBox ID="txtAdded" runat="server"
                Text='<%# Bind("AddedDate","{0:yyyy-MM-dd}") %>'
                TextMode="Date" />
        </EditItemTemplate>
    </asp:TemplateField>

    <asp:TemplateField HeaderText="Expiry Date">
        <ItemTemplate>
            <%# Convert.ToDateTime(Eval("AddedDate")).AddYears(1).ToString("yyyy-MM-dd") %>
        </ItemTemplate>
    </asp:TemplateField>

    <asp:TemplateField HeaderText="Actions">

        <ItemTemplate>

            <div style="text-align:center;">

                <asp:LinkButton runat="server"
                    Text="Edit"
                    CommandName="Edit"
                    CssClass="btn edit"
                    style="display:block; margin-bottom:8px;" />

                <asp:LinkButton runat="server"
                    Text="Delete"
                    CommandName="Delete"
                    CssClass="btn delete"
                    style="display:block;" />

            </div>

        </ItemTemplate>

        <EditItemTemplate>

            <div style="text-align:center;">

                <asp:LinkButton runat="server"
                    Text="Update"
                    CommandName="Update"
                    CssClass="btn update"
                    style="display:block; margin-bottom:8px;" />

                <asp:LinkButton runat="server"
                    Text="Cancel"
                    CommandName="Cancel"
                    CssClass="btn cancel"
                    style="display:block;" />

            </div>

        </EditItemTemplate>

    </asp:TemplateField>

</Columns>

</asp:GridView>

</div>


</asp:Content>

