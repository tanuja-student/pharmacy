<%@ Page Language="C#" MasterPageFile="~/UserMaster.master"
AutoEventWireup="true"
CodeBehind="Invoice.aspx.cs"
Inherits="Pharmacy.Invoice" %>

<asp:Content ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

<style>
    .invoice-box {
        width: 800px;
        margin: 40px auto;
        background: white;
        padding: 25px;
        border-radius: 12px;
    }

    .title {
        text-align: center;
        font-size: 24px;
        font-weight: bold;
        color: #0f766e;
    }

    .grid {
        width: 100%;
        border-collapse: collapse;
        margin-top: 20px;
    }

    .grid th {
        background: linear-gradient(90deg, #0f766e, #14b8a6);
        color: white;
        padding: 10px;
    }

    .grid td {
        padding: 10px;
        text-align: center;
        border-bottom: 1px solid #eee;
    }

    .total {
        text-align: right;
        font-size: 18px;
        font-weight: bold;
        color: #0f766e;
        margin-top: 15px;
    }

    /* PRINT BUTTON */
    .print-btn {
        margin-top: 15px;
        width: 180px;
        padding: 8px 12px;
        border-radius: 6px;
        background: linear-gradient(90deg, #0f766e, #14b8a6);
        color: white;

        font-size: 13px;
        font-weight: 600;

        cursor: pointer;
        border: none !important;
        outline: none !important;

        display: block;
        margin-left: auto;
        margin-right: auto;
    }

    /* ❌ IMPORTANT PRINT FIX */
    @media print {

        /* Hide everything except invoice */
        body * {
            visibility: hidden;
        }

        #printArea, #printArea * {
            visibility: visible;
        }

        #printArea {
            position: absolute;
            left: 0;
            top: 0;
            width: 100%;
        }

        .print-btn {
            display: none !important;
        }
    }
</style>

<div id="printArea" class="invoice-box">

    <div class="title">🧾 Pharmacy Invoice</div>

    <asp:Label ID="lblCustomer" runat="server" Font-Bold="true"></asp:Label>

    <asp:GridView ID="gvInvoice" runat="server" CssClass="grid"></asp:GridView>

    <div class="total">
        <asp:Label ID="lblTotal" runat="server"></asp:Label>
    </div>

    <button type="button" class="print-btn" onclick="window.print()">🖨️ Print Invoice</button>

</div>

</asp:Content>