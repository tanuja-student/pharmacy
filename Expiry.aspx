<%@ Page Title="Expiry Medicines" Language="C#" MasterPageFile="~/Site.Master"
AutoEventWireup="true" CodeBehind="Expiry.aspx.cs"
Inherits="pharmacy2.Expiry" %>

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
    padding: 10px;
}

.grid td {
    padding: 10px;
    border-bottom: 1px solid #ddd;
    text-align: center;
}

/* STATUS COLORS */
.expired {
    background-color: #ffebee !important;
    color: #c62828;
    font-weight: bold;
}

.near {
    background-color: #fff3e0 !important;
    color: #ef6c00;
    font-weight: bold;
}

.safe {
    background-color: #e8f5e9 !important;
    color: #2e7d32;
}
</style>

</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

<div class="table-card">

    <h2>⚠ Expiry Medicines</h2>

    <asp:GridView ID="gvExpiry" runat="server"
        AutoGenerateColumns="false"
        CssClass="grid"
        OnRowDataBound="gvExpiry_RowDataBound">

        <Columns>

            <asp:BoundField DataField="MedID" HeaderText="ID" />

            <asp:BoundField DataField="MedName" HeaderText="Medicine Name" />
            <asp:BoundField DataField="Company" HeaderText="Company" />

            <asp:BoundField DataField="ExpiryDate"
                HeaderText="Expiry Date"
                DataFormatString="{0:dd-MMM-yyyy}" />

            <asp:BoundField DataField="Status" HeaderText="Status" />

        </Columns>

    </asp:GridView>

</div>

</asp:Content>