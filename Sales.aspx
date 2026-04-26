<%@ Page MasterPageFile="~/UserMaster.master" AutoEventWireup="true"
    CodeBehind="Sales.aspx.cs" Inherits="Pharmacy.Sales" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

<style>

    .sales-card {
        width: 950px;
        margin: 30px auto;
        background: #ffffff;
        padding: 25px;
        border-radius: 14px;
    }

    .sales-title {
        display: block;
        width: 320px;
        margin: 0 auto 20px auto;
        font-size: 22px;
        text-align: center;
        color: white;
        padding: 10px;
        border-radius: 8px;
        font-weight: 600;
        background: linear-gradient(90deg, #0f766e, #14b8a6);
    }

    .total-box {
        text-align: center;
        font-size: 26px;
        font-weight: bold;
        color: #0f766e;
        margin: 20px 0 25px 0;
        display: block;
    }

    .grid {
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

</style>

<div class="sales-card">

    <div class="sales-title">💰 Sales Overview</div>

    <!-- TOTAL SALES -->
    <asp:Label ID="lblTotalSales" runat="server" CssClass="total-box"></asp:Label>

    <!-- SALES TABLE -->
    <asp:GridView ID="gvSales" runat="server"
        CssClass="grid"
        AutoGenerateColumns="false"
        EmptyDataText="No sales available">

        <Columns>

         
            <asp:TemplateField HeaderText="No.">
                <ItemTemplate>
                    <%# Container.DataItemIndex + 1 %>
                </ItemTemplate>
            </asp:TemplateField>

            <asp:BoundField DataField="CustomerName" HeaderText="Customer" />

            <asp:BoundField DataField="TotalAmount" HeaderText="Amount (₹)" />

            <asp:BoundField DataField="SaleDate"
                HeaderText="Date"
                DataFormatString="{0:dd-MM-yyyy}" />

        </Columns>

    </asp:GridView>

</div>

</asp:Content>