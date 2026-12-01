<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="java.text.NumberFormat" %>
<%@ page import="java.util.Locale" %>
<%@ page import="model.RentalAgentReport" %>
<%
    Integer selectedYearObj = (Integer) request.getAttribute("selectedYear");
    int selectedYear = (selectedYearObj != null) ? selectedYearObj : 2026;

    List<RentalAgentReport> reports =
        (List<RentalAgentReport>) request.getAttribute("reports");

    NumberFormat currency = NumberFormat.getCurrencyInstance(new Locale("en", "PH"));

    int totalTransactions = 0;
    double totalRevenue = 0.0;
    double totalDurationSum = 0.0;
    int activeAgentsCount = 0;
    int totalMonthsAchieved = 0;

    if (reports != null) {
        for (RentalAgentReport r : reports) {
            totalTransactions += r.getAnnual_transactions();
            totalRevenue += r.getAnnual_revenue();
            totalMonthsAchieved += r.getMonths_achieved();
            if (r.getAnnual_transactions() > 0) {
                totalDurationSum += r.getAverage_rental_duration();
                activeAgentsCount++;
            }
        }
    }

    double overallAvgDuration = (activeAgentsCount > 0)
        ? (totalDurationSum / activeAgentsCount) : 0.0;
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Annual Rental Agent Performance Report - CCINFOM</title>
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
            text-align: left;
        }
        .header h1 {
            margin: 0 0 6px 0;
            font-size: 22px;
        }
        .header-links a {
            color: #d1f2eb;
            text-decoration: none;
            font-size: 14px;
            margin-right: 18px;
        }
        .header-links a:hover {
            text-decoration: underline;
        }
        .container {
            width: 92%;
            max-width: 1150px;
            margin: 25px auto;
        }
        .toolbar {
            margin-bottom: 15px;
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
        .filter-form {
            display: flex;
            flex-wrap: wrap;
            align-items: center;
            gap: 10px;
        }
        .filter-form label {
            font-weight: bold;
            font-size: 14px;
        }
        .filter-form select {
            padding: 6px 10px;
            font-size: 14px;
            border-radius: 4px;
            border: 1px solid #ccc;
        }
        .btn {
            padding: 7px 14px;
            background-color: #2874a6;
            color: white;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            text-decoration: none;
            font-size: 13px;
            display: inline-block;
        }
        .btn:hover {
            background-color: #1b4f72;
        }
        .btn-green {
            background-color: #117864;
        }
        .btn-green:hover {
            background-color: #0e6251;
        }
        .btn-gray {
            background-color: #7f8c8d;
        }
        .btn-gray:hover {
            background-color: #626567;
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
            width: 25%;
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
            padding: 9px 10px;
            text-align: center;
        }
        table.data-table th {
            background-color: #117864;
            color: white;
        }
        table.data-table th.text-left, table.data-table td.text-left {
            text-align: left;
        }
        table.data-table th.text-right, table.data-table td.text-right {
            text-align: right;
        }
        table.data-table tr:nth-child(even) {
            background-color: #f9f9f9;
        }
        table.data-table tr.total-row {
            font-weight: bold;
            background-color: #e8f6f3;
            color: #0e6251;
        }
        .badge {
            padding: 4px 8px;
            border-radius: 4px;
            font-size: 12px;
            font-weight: bold;
            display: inline-block;
        }
        .badge-high {
            background-color: #d4efdf;
            color: #145a32;
        }
        .badge-mid {
            background-color: #fcf3cf;
            color: #7d6608;
        }
        .badge-low {
            background-color: #fadbd8;
            color: #78281f;
        }
    </style>
</head>
<body>

    <div class="header">
        <h1>Annual Rental Agent Performance Report</h1>
        <div class="header-links">
            <a href="index.jsp">&larr; Back to Main Menu</a>
        </div>
    </div>

    <div class="container">

        <div class="toolbar">
            <button type="button" class="btn" onclick="window.print()">Print / Save as PDF</button>
        </div>

        <!-- ============================================================== -->
        <!-- SECTION 1: REPORT YEAR FILTER                                  -->
        <!-- ============================================================== -->
        <div class="box">
            <h2>Filter by Report Year</h2>

            <form class="filter-form" action="RentalAgentReportServlet" method="GET">
                <label for="year">Report Year:</label>
                <select name="year" id="year">
                    <% for (int y = 2025; y <= 2028; y++) { %>
                        <option value="<%= y %>" <%= (y == selectedYear) ? "selected" : "" %>>
                            <%= y %>
                        </option>
                    <% } %>
                </select>
                <button type="submit" class="btn btn-green">Generate Report</button>
                <a href="RentalAgentReportServlet" class="btn btn-gray">Reset / Current Year</a>
            </form>
        </div>

        <!-- ============================================================== -->
        <!-- SECTION 2: KPI SUMMARY & AGENT PERFORMANCE TABLE               -->
        <!-- ============================================================== -->
        <div class="box">
            <h2>Annual Agent Performance Summary (<%= selectedYear %>)</h2>

            <% if (reports != null && !reports.isEmpty()) { %>

                <table class="summary-table">
                    <tr>
                        <td>
                            <span class="summary-label">Total Annual Rentals (<%= selectedYear %>)</span>
                            <span class="summary-value"><%= totalTransactions %></span>
                        </td>
                        <td>
                            <span class="summary-label">Total Annual Revenue</span>
                            <span class="summary-value"><%= currency.format(totalRevenue) %></span>
                        </td>
                        <td>
                            <span class="summary-label">Avg. Lease Duration (Active)</span>
                            <span class="summary-value"><%= String.format("%.1f", overallAvgDuration) %> days</span>
                        </td>
                        <td>
                            <span class="summary-label">Total Quota-Hit Agent-Months</span>
                            <span class="summary-value"><%= totalMonthsAchieved %> / <%= reports.size() * 12 %></span>
                        </td>
                    </tr>
                </table>

                <table class="data-table">
                    <thead>
                        <tr>
                            <th>Agent ID</th>
                            <th class="text-left">Agent Name</th>
                            <th>Annual Transactions</th>
                            <th class="text-right">Annual Revenue</th>
                            <th>Avg. Rental Duration (Days)</th>
                            <th>Months Achieved</th>
                            <th>Quota Achievement (%)</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            for (RentalAgentReport report : reports) {
                                double pct = report.getQuota_achievement_percentage();
                                String badgeClass = (pct >= 50.0) ? "badge-high"
                                                  : (pct > 0.0)   ? "badge-mid"
                                                                  : "badge-low";
                        %>
                        <tr>
                            <td><%= report.getAgent_id() %></td>
                            <td class="text-left"><%= report.getFull_name() %></td>
                            <td><%= report.getAnnual_transactions() %></td>
                            <td class="text-right"><%= currency.format(report.getAnnual_revenue()) %></td>
                            <td><%= String.format("%.1f", report.getAverage_rental_duration()) %></td>
                            <td><%= report.getMonths_achieved() %> / 12</td>
                            <td>
                                <span class="badge <%= badgeClass %>">
                                    <%= String.format("%.2f", pct) %>%
                                </span>
                            </td>
                        </tr>
                        <% } %>
                        <tr class="total-row">
                            <td colspan="2" class="text-left">Fleet Sales Team Total (<%= selectedYear %>)</td>
                            <td><%= totalTransactions %></td>
                            <td class="text-right"><%= currency.format(totalRevenue) %></td>
                            <td><%= String.format("%.1f", overallAvgDuration) %></td>
                            <td><%= totalMonthsAchieved %> / <%= reports.size() * 12 %></td>
                            <td>
                                <%= String.format("%.2f", (totalMonthsAchieved / (reports.size() * 12.0)) * 100.0) %>%
                            </td>
                        </tr>
                    </tbody>
                </table>

            <% } else { %>
                <p style="text-align: center; color: #666; padding: 15px 0;">
                    No rental agent records found for <strong><%= selectedYear %></strong>.
                    Make sure <code>master_schema.sql</code> has been executed in MySQL Workbench.
                </p>
            <% } %>
        </div>

    </div>

</body>
</html>