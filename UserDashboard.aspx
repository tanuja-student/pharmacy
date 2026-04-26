<%@ Page MasterPageFile="~/UserMaster.master" Language="C#" AutoEventWireup="true" CodeBehind="UserDashboard.aspx.cs" Inherits="Pharmacy.Dashboard" %>

<asp:Content ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>

<style>
    .dashboard-title {
        font-size: 28px;
        font-weight: bold;
        margin-bottom: 20px;
    }

    /* ✅ TWO CHARTS IN ONE LINE */
    .chart-row {
        display: flex;
        gap: 25px;
        flex-wrap: wrap;
    }

    .chart-box {
        flex: 1;
        min-width: 400px;
        background: #fff;
        padding: 20px;
        border-radius: 12px;
        box-shadow: 0 4px 12px rgba(0,0,0,0.1);
    }

    .chart-box h4 {
        margin-bottom: 10px;
    }
</style>

<h2 class="dashboard-title">📊 Pharmacy Dashboard</h2><br /><br>

<div class="chart-row">

    <!-- 📈 SALES CHART -->
    <div class="chart-box">
        <h4>Sales Overview</h4>
        <canvas id="salesChart"></canvas>
    </div>

    <!-- 📦 STOCK CHART -->
    <div class="chart-box">
        <h4>Stock Status</h4>
        <canvas id="stockChart"></canvas>
    </div>

</div>

<script>
    // Sales Data from DB
    var salesLabels = [<%= salesLabels %>];
    var salesData = [<%= salesData %>];

    new Chart(document.getElementById("salesChart"), {
        type: 'line',
        data: {
            labels: salesLabels,
            datasets: [{
                label: "Sales (₹)",
                data: salesData,
                borderWidth: 2,
                tension: 0.3
            }]
        }
    });

    // Stock Data from DB
    var stockLabels = [<%= stockLabels %>];
    var stockData = [<%= stockData %>];

    new Chart(document.getElementById("stockChart"), {
        type: 'doughnut',
        data: {
            labels: stockLabels,
            datasets: [{
                data: stockData
            }]
        }
    });
</script>

</asp:Content>