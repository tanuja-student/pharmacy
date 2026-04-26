<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master"
AutoEventWireup="true" CodeBehind="AdminDashboard.aspx.cs"
Inherits="pharmacy2.AdminDashboard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

<script type="text/javascript">
    function showExpiryPopup(expired, near) {
        Swal.fire({
            icon: 'warning',
            title: 'Expiry Alert',
            html:
                '<div style="text-align:left;font-size:14px;">' +
                '🔴 Expired Medicines: <b>' + expired + '</b><br>' +
                '🟠 Expiring Soon (30 days): <b>' + near + '</b>' +
                '</div>',
            width: 320,
            confirmButtonColor: '#1976d2'
        });
    }
</script>

<h2 style="margin-bottom:20px; color:#0d47a1;">Dashboard Overview</h2>

<div class="card-container">

    <div class="card blue-card">
        <div class="icon-box"><i class="fas fa-pills"></i></div>
        <h3><asp:Label ID="lblMed" runat="server" Text="0" /></h3>
        <p>Total Medicines</p>
    </div>

    <div class="card green-card">
        <div class="icon-box"><i class="fas fa-users"></i></div>
        <h3><asp:Label ID="lblUsers" runat="server" Text="0" /></h3>
        <p>Total Users</p>
    </div>

    <div class="card orange-card">
        <div class="icon-box"><i class="fas fa-exclamation-triangle"></i></div>
        <h3><asp:Label ID="lblStock" runat="server" Text="0" /></h3>
        <p>Low Stock</p>
    </div>

    <div class="card red-card">
        <div class="icon-box"><i class="fas fa-calendar-times"></i></div>
        <h3><asp:Label ID="lblExpiry" runat="server" Text="0" /></h3>
        <p>Expired Medicines</p>
    </div>

</div>

</asp:Content>