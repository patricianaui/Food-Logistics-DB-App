<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List, model.RentalRecord" %>
<%
    // Retrieve report data sent by LeaseReportServlet
    List<RentalRecord> leaseList = (List<RentalRecord>) request.getAttribute("leaseList");
    Integer totalLeasesObj = (Integer) request.getAttribute("totalLeases");
    Double grandTotalRevenueObj = (Double) request.getAttribute("grandTotalRevenue");
    Double averageDurationObj = (Double) request.getAttribute("averageDuration");

    List<String[]> vehicleManifest = (List<String[]>) request.getAttribute("vehicleManifest");
    Integer totalVehiclesObj = (Integer) request.getAttribute("totalVehicles");
    Integer availableVehiclesObj = (Integer) request.getAttribute("availableVehicles");

    String errorMessage = (String) request.getAttribute("errorMessage");

    // Default to 0 if opened directly without going through the Servlet
    int totalLeases = (totalLeasesObj != null) ? totalLeasesObj : 0;
    double grandTotalRevenue = (grandTotalRevenueObj != null) ? grandTotalRevenueObj : 0.0;
    double averageDuration = (averageDurationObj != null) ? averageDurationObj : 0.0;
    int totalVehicles = (totalVehiclesObj != null) ? totalVehiclesObj : 0;
    int availableVehicles = (availableVehiclesObj != null) ? availableVehiclesObj : 0;
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Rental Lease &amp; Vehicle Manifest Report - CCINFOM</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f6f9;
            margin: 0;
            padding: 0;
            color: #333;
        }
        .header {
            background-color: #117864;
            color: white;
            padding: 18px 25px;
        }
        .header h1 {
            margin: 0 0 5px 0;
            font-size: 22px;
        }
        .header a {
            color: #d1f2eb;
            text-decoration: none;
            font-size: 14px;
        }
        .container {
            width: 92%;
            max-width: 1150px;
            margin: 25px auto;
        }
        .box {
            background: white;
            border: 1px solid #ddd;
            border-radius: 6px;
            padding: 20px;
            margin-bottom: 20px;
        }
        .box h2 {
            margin-top: 0;
            color: #117864;
            font-size: 18px;
            border-bottom: 1px solid #eee;
            padding-bottom: 8px;
        }
        .alert-error {
            background-color: #f8d7da;
            color: #721c24;
            border: 1px solid #f5c6cb;
            padding: 12px;
            border-radius: 4px;
            margin-bottom: 15px;
        }
        .summary-table {
            width: 100%;
            border-collapse: collapse;
            margin-bottom: 18px;
        }
        .summary-table td {
            border: 1px solid #d5dbdb;
            background-color: #f8f9f9;
            padding: 12px 15px;
            width: 33.3%;
        }
        .summary-label {
            font-size: 12px;
            color: #666;
            text-transform: uppercase;
            display: block;
            margin-bottom: 4px;
        }
        .summary-value {
            font-size: 20px;
            font-weight: bold;
            color: #1b4f72;
        }
        table.data-table {
            width: 100%;
            border-collapse: collapse;
            font-size: 13px;
        }
        table.data-table th, table.data-table td {
            border: 1px solid #ddd;
            padding: 9px 8px;
            text-align: left;
        }
        table.data-table th {
            background-color: #117864;
            color: white;
        }
        table.data-table tr:nth-child(even) {
            background-color: #f9f9f9;
        }
        .status-available {
            color: #155724;
            font-weight: bold;
        }
        .status-other {
            color: #922b21;
            font-weight: bold;
        }
        .btn-print {
            padding: 8px 14px;
            background-color: #2874a6;
            color: white;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-size: 13px;
            margin-bottom: 15px;
        }
        .btn-print:hover {
            background-color: #1b4f72;
        }
    </style>
</head>
<body>

    <div class="header">
        <h1>Report 4: Rental Lease &amp; Vehicle Record Report (CJ Tan)</h1>
        <a href="index.jsp">&larr; Back to Main Menu</a>
    </div>

    <div class="container">

        <% if (errorMessage != null) { %>
            <div class="alert-error"><%= errorMessage %></div>
        <% } %>

        <button class="btn-print" onclick="window.print()">Print / Save as PDF</button>

        <!-- ============================================================== -->
        <!-- PART 1: RENTAL LEASE LOGS & REVENUE SUMMARY                    -->
        <!-- ============================================================== -->
        <div class="box">
            <h2>Part 1: Rental Lease Log Summary</h2>

            <table class="summary-table">
                <tr>
                    <td>
                        <span class="summary-label">Total Lease Transactions</span>
                        <span class="summary-value"><%= totalLeases %></span>
                    </td>
                    <td>
                        <span class="summary-label">Average Lease Duration</span>
                        <span class="summary-value"><%= String.format("%.1f", averageDuration) %> days</span>
                    </td>
                    <td>
                        <span class="summary-label">Total Contract Revenue (PHP)</span>
                        <span class="summary-value"><%= String.format("%,.2f", grandTotalRevenue) %></span>
                    </td>
                </tr>
            </table>

            <table class="data-table">
                <thead>
                    <tr>
                        <th>Rental ID</th>
                        <th>Customer</th>
                        <th>Assigned Vehicle</th>
                        <th>Rental Agent</th>
                        <th>Start Date</th>
                        <th>End Date</th>
                        <th>Duration</th>
                        <th>Rate Type</th>
                        <th>Agreed Rate (PHP)</th>
                        <th>Total Value (PHP)</th>
                    </tr>
                </thead>
                <tbody>
                    <% if (leaseList != null && !leaseList.isEmpty()) {
                        for (RentalRecord r : leaseList) { %>
                            <tr>
                                <td><%= r.getRentalId() %></td>
                                <td><%= r.getCustomerName() %></td>
                                <td><%= r.getVehicleName() %></td>
                                <td><%= r.getAgentName() %></td>
                                <td><%= r.getLeaseStartDate() %></td>
                                <td><%= r.getLeaseEndDate() %></td>
                                <td><%= r.getLeaseDuration() %> days</td>
                                <td><%= r.getRateType() %></td>
                                <td><%= String.format("%,.2f", r.getAgreedRate()) %></td>
                                <td><%= String.format("%,.2f", r.getTotalContractValue()) %></td>
                            </tr>
                    <%  }
                       } else { %>
                        <tr>
                            <td colspan="10" style="text-align: center; padding: 15px;">
                                No lease records available. (Make sure you open this page through <strong>LeaseReportServlet</strong>.)
                            </td>
                        </tr>
                    <% } %>
                </tbody>
            </table>
        </div>

        <!-- ============================================================== -->
        <!-- PART 2: COMPLETE VEHICLE FLEET MANIFEST                        -->
        <!-- ============================================================== -->
        <div class="box">
            <h2>Part 2: Complete Vehicle Fleet Manifest</h2>

            <table class="summary-table">
                <tr>
                    <td>
                        <span class="summary-label">Total Fleet Vehicles</span>
                        <span class="summary-value"><%= totalVehicles %></span>
                    </td>
                    <td>
                        <span class="summary-label">Currently Available</span>
                        <span class="summary-value"><%= availableVehicles %></span>
                    </td>
                    <td>
                        <span class="summary-label">Currently Leased / Unavailable</span>
                        <span class="summary-value"><%= totalVehicles - availableVehicles %></span>
                    </td>
                </tr>
            </table>

            <table class="data-table">
                <thead>
                    <tr>
                        <th>Vehicle ID</th>
                        <th>Make / Model</th>
                        <th>Category</th>
                        <th>Daily Rate (PHP)</th>
                        <th>Monthly Rate (PHP)</th>
                        <th>Current Status</th>
                    </tr>
                </thead>
                <tbody>
                    <% if (vehicleManifest != null && !vehicleManifest.isEmpty()) {
                        for (String[] v : vehicleManifest) {
                            boolean isAvailable = "AVAILABLE".equalsIgnoreCase(v[5]);
                    %>
                            <tr>
                                <td><%= v[0] %></td>
                                <td><%= v[1] %></td>
                                <td><%= v[2] %></td>
                                <td><%= v[3] %></td>
                                <td><%= v[4] %></td>
                                <td class="<%= isAvailable ? "status-available" : "status-other" %>">
                                    <%= v[5] %>
                                </td>
                            </tr>
                    <%  }
                       } else { %>
                        <tr>
                            <td colspan="6" style="text-align: center; padding: 15px;">
                                No vehicle records found in the fleet manifest.
                            </td>
                        </tr>
                    <% } %>
                </tbody>
            </table>
        </div>

    </div>

</body>
</html>