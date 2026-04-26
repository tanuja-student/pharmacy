<%@ Page MasterPageFile="~/UserMaster.master" AutoEventWireup="true"
CodeBehind="Billing.aspx.cs" Inherits="Pharmacy.Billing" %>

<asp:Content ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

<style>

    body {
        background: #f4f6f8;
        font-family: 'Segoe UI';
    }

    .bill-card {
        width: 820px;
        margin: 20px auto 40px auto;
        background: #fff;
        padding: 30px;
        border-radius: 14px;
    }

    .title {
        display: block;
        width: 440px;
        margin: 0 auto 20px auto;
        text-align: center;
        font-size: 18px;
        font-weight: 600;
        color: white;
        padding: 8px 0;
        border-radius: 8px;
        background: linear-gradient(90deg, #0f766e, #14b8a6);
    }

    .input {
        width: 100%;
        padding: 11px;
        margin-bottom: 12px;
        border-radius: 8px;
        border: 1px solid #d1d5db;
        font-size: 14px;
        outline: none;
    }

    .input:focus {
        border-color: #0f766e;
    }

    .button-row {
        display: flex;
        gap: 12px;
        margin-top: 10px;
    }

    .btn {
        width: 100%;
        padding: 12px;
        border: none !important;
        outline: none !important;
        box-shadow: none !important;
        border-radius: 8px;
        cursor: pointer;
        font-size: 15px;
        font-weight: 600;
        color: white;
        background: linear-gradient(90deg, #0f766e, #14b8a6);
    }

    .grid {
        margin-top: 18px;
        width: 100%;
        border-collapse: collapse;
        border: 1px solid #e5e7eb;
        border-radius: 8px;
        overflow: hidden;
    }

    .grid th {
        background: linear-gradient(90deg, #0f766e, #14b8a6);
        color: white;
        padding: 10px;
        text-align: center;
    }

    .grid td {
        padding: 10px;
        text-align: center;
        border-bottom: 1px solid #e5e7eb;
    }

    .grid tr:nth-child(even) {
        background: #f9fafb;
    }

    .grid tr:hover {
        background: #f1f5f9;
    }

    .total-box {
        margin-top: 15px;
        padding: 12px;
        text-align: right;
        font-size: 18px;
        font-weight: bold;
        color: #0f766e;
        border-top: 2px solid #e5e7eb;
    }

    .msg {
        display: none;
        margin-top: 10px;
        padding: 10px;
        border-radius: 6px;
        font-size: 14px;
        background: #fee2e2;
        color: #b91c1c;
    }

</style>

<div class="bill-card">

    <div class="title">🧾 Medicine Billing</div>

    <asp:TextBox ID="txtCustomer" runat="server" CssClass="input" Placeholder="Customer Name"></asp:TextBox>

    <asp:DropDownList ID="ddlMedicine" runat="server" CssClass="input"
        AutoPostBack="true"
        OnSelectedIndexChanged="ddlMedicine_SelectedIndexChanged">
    </asp:DropDownList>

    <asp:TextBox ID="txtPrice" runat="server" CssClass="input" ReadOnly="true" Placeholder="Price"></asp:TextBox>

    <asp:TextBox ID="txtQty" runat="server" CssClass="input" Placeholder="Quantity"></asp:TextBox>

    <div id="msgBox" class="msg"></div>

    <div class="button-row">
        <asp:Button ID="btnAdd" runat="server" Text="Add Item"
            CssClass="btn"
            OnClientClick="return validateAdd();"
            OnClick="btnAdd_Click" />

        <asp:Button ID="btnSave" runat="server" Text="Generate Bill"
            CssClass="btn"
            OnClientClick="return validateGenerate();"
            OnClick="btnSave_Click" />
    </div>

    <!-- ✅ UPDATED GRID WITH ACTIONS -->
    <asp:GridView ID="gvBill" runat="server" CssClass="grid"
        AutoGenerateColumns="false"
        DataKeyNames="MedId"
        OnRowEditing="gvBill_RowEditing"
        OnRowCancelingEdit="gvBill_RowCancelingEdit"
        OnRowUpdating="gvBill_RowUpdating"
        OnRowDeleting="gvBill_RowDeleting">

        <Columns>

            <asp:BoundField DataField="MedName" HeaderText="Medicine" ReadOnly="true" />

            <asp:BoundField DataField="Quantity" HeaderText="Quantity" />

            <asp:BoundField DataField="Price" HeaderText="Price" ReadOnly="true" />

            <asp:BoundField DataField="Total" HeaderText="Total" ReadOnly="true" />

            <asp:CommandField
                HeaderText="Action"
                ShowEditButton="true"
                ShowDeleteButton="true"
                EditText="Edit"
                UpdateText="Save"
                CancelText="Cancel"
                DeleteText="Delete" />

        </Columns>

    </asp:GridView>

    <asp:Label ID="lblTotal" runat="server" CssClass="total-box"></asp:Label>

</div>

<script>

    function showMsg(msg) {
        var box = document.getElementById("msgBox");
        box.style.display = "block";
        box.innerHTML = msg;
    }

    function validateAdd() {
        var c = document.getElementById("<%=txtCustomer.ClientID%>").value;
        var m = document.getElementById("<%=ddlMedicine.ClientID%>").value;
        var q = document.getElementById("<%=txtQty.ClientID%>").value;
        var p = document.getElementById("<%=txtPrice.ClientID%>").value;

        if (c == "" || m == "0" || q == "" || p == "") {
            showMsg("⚠ Please fill all fields!");
            return false;
        }
        return true;
    }

    function validateGenerate() {
        var grid = document.getElementById("<%=gvBill.ClientID%>");

        if (!grid || grid.rows.length <= 1) {
            showMsg("⚠ Add at least one item!");
            return false;
        }
        return true;
    }

</script>

</asp:Content>