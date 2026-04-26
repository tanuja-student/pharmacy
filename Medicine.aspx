<%@ Page Title="" Language="C#" MasterPageFile="~/UserMaster.master"
AutoEventWireup="true" CodeBehind="Medicine.aspx.cs"
Inherits="pharmacy2.Medicine" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

<style>

    /* PAGE CLEAN FIX */
    .page-wrap {
        display: flex;
        justify-content: center;
        padding: 30px 0;
        font-family: 'Segoe UI';
    }

    /* SINGLE CARD ONLY */
    .container {
        width: 950px;
        background: #fff;
        padding: 25px;
        border-radius: 14px;
        box-shadow: 0 8px 20px rgba(0,0,0,0.08);
    }

    /* SMALL PROFESSIONAL TITLE */
   .title {
    display: block;
    width: 420px;            
    margin: 0 auto 18px auto;  
    text-align: center;

    font-size: 22px;
    font-weight: 600;
    color: white;

    padding: 8px 0;           
    border-radius: 8px;        

    background: linear-gradient(90deg, #0f766e, #14b8a6);
}
    /* SEARCH */
    .search-wrapper {
        display: flex;
        justify-content: center;
        gap: 10px;
        margin-bottom: 18px;
    }

    .search-box {
        width: 260px;
        padding: 8px 12px;
        border-radius: 6px;
        border: 1px solid #ccc;
        outline: none;
    }

    .search-btn {
        padding: 8px 16px;
        border-radius: 6px;
        border: none;
        background: #0f766e;
        color: white;
        cursor: pointer;
        font-size: 13px;
    }

    .search-btn:hover {
        background: #0d5e58;
    }

    /* GRID */
    .grid {
        width: 100%;
        border-collapse: collapse;
        font-size: 14px;
    }

    .grid th {
        background: #0f766e;
        color: white;
        padding: 14px;
    }

    .grid td {
        text-align: center;
        padding: 12px;
    }

    /* STATUS */
    .available { color: green; font-weight: bold; }
    .out { color: orange; font-weight: bold; }

    .expired {
        color: white;
        background: #dc2626;
        font-weight: bold;
        padding: 4px 10px;
        border-radius: 6px;
    }

</style>

<div class="page-wrap">

    <div class="container">

        <!-- SMALL PROFESSIONAL TITLE -->
        <div class="title">Medicines Table</div>

        <!-- SEARCH -->
        <div class="search-wrapper">
            <asp:TextBox ID="txtSearch" runat="server" CssClass="search-box"
                placeholder="Search medicine..."></asp:TextBox>

            <asp:Button ID="btnSearch" runat="server" Text="Search"
                CssClass="search-btn" OnClick="btnSearch_Click" />
        </div>

        <!-- GRID -->
        <asp:GridView ID="gvMedicineUser" runat="server"
            CssClass="grid"
            AutoGenerateColumns="false"
            OnRowDataBound="gvMedicine_RowDataBound">

            <Columns>

                <asp:BoundField DataField="MedId" HeaderText="ID" />
                <asp:BoundField DataField="MedName" HeaderText="Medicine Name" />
                <asp:BoundField DataField="Company" HeaderText="Company" />
                <asp:BoundField DataField="Price" HeaderText="Price (₹)" />
                <asp:BoundField DataField="Quantity" HeaderText="Stock" />

                <asp:BoundField DataField="AddedDate" HeaderText="Added Date"
                    DataFormatString="{0:yyyy-MM-dd}" />

                <asp:BoundField DataField="ExpiryDate" HeaderText="Expiry Date"
                    DataFormatString="{0:yyyy-MM-dd}" />

                <asp:TemplateField HeaderText="Status">
                    <ItemTemplate>
                        <asp:Label ID="lblStatus" runat="server"></asp:Label>
                    </ItemTemplate>
                </asp:TemplateField>

            </Columns>

        </asp:GridView>

    </div>

</div>

</asp:Content>