<%@ Page MasterPageFile="~/UserMaster.master" AutoEventWireup="true"
    CodeBehind="Stock.aspx.cs" Inherits="Pharmacy.Stock" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

<style>

.stock-card {
    width: 95%; /* ✅ responsive instead of fixed */
    max-width: 1100px;
    margin: 30px auto;
    background: #fff;
    padding: 25px;
    border-radius: 14px;
    box-shadow: 0 5px 15px rgba(0,0,0,0.08);
}

.stock-title {
    width: 320px;
    margin: 0 auto 20px auto;
    text-align: center;
    color: white;
    padding: 12px;
    border-radius: 10px;
    font-weight: 600;
    font-size: 22px;
    background: linear-gradient(90deg, #0f766e, #14b8a6);
}

/* ✅ SCROLL FIX */
.table-wrapper {
    overflow-x: auto;
}

.grid {
    width: 100%;
    border-collapse: collapse;
    border-radius: 10px;
    overflow: hidden;
}

.grid th {
    background: linear-gradient(90deg, #0f766e, #14b8a6);
    color: white;
    padding: 12px;
    text-align: center;
    font-size: 15px;
}

.grid td {
    padding: 12px;
    text-align: center;
    border-bottom: 1px solid #e5e7eb;
    font-size: 14px;
}

.grid tr:nth-child(even) {
    background: #f9fafb;
}

.grid tr:hover {
    background: #eef6f6;
}

/* STATUS BADGES */
.instock {
    background: #dcfce7;
    color: #166534;
    padding: 5px 12px;
    border-radius: 20px;
    font-weight: 700;
    display: inline-block;
}

.lowstock {
    background: #fef3c7;
    color: #92400e;
    padding: 5px 12px;
    border-radius: 20px;
    font-weight: 700;
    display: inline-block;
}

.outstock {
    background: #fee2e2;
    color: #991b1b;
    padding: 5px 12px;
    border-radius: 20px;
    font-weight: 700;
    display: inline-block;
}

</style>

<div class="stock-card">

    <div class="stock-title">📦 Stock Management</div>

    <!-- ✅ WRAPPER ADDED -->
    <div class="table-wrapper">

        <asp:GridView ID="gvStock" runat="server"
            CssClass="grid"
            AutoGenerateColumns="false">

            <Columns>

                <asp:TemplateField HeaderText="No.">
                    <ItemTemplate>
                        <%# Container.DataItemIndex + 1 %>
                    </ItemTemplate>
                </asp:TemplateField>

                <asp:BoundField DataField="MedName" HeaderText="Medicine" />

                <asp:BoundField DataField="Price" HeaderText="Price (₹)" />

                <asp:BoundField DataField="QuantityDisplay" HeaderText="Quantity" />

                <asp:BoundField DataField="ExpiryDate" HeaderText="Expiry"
                    DataFormatString="{0:dd-MM-yyyy}" />

                <asp:TemplateField HeaderText="Status">
                    <ItemTemplate>
                        <span class='<%# Eval("StatusClass") %>'>
                            <%# Eval("StatusText") %>
                        </span>
                    </ItemTemplate>
                </asp:TemplateField>

            </Columns>

        </asp:GridView>

    </div>

</div>

</asp:Content>