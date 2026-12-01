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
    <title>Annual Rental Agent Performance Report</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f6f9;
            margin: 0;
            padding: 0;
            color: #333;
        }
        .header {
            background-color: #1b4f72;
            color: white;
            padding: 20px;
            text-align: center;
        }
        .header h1 {
            margin: 0 0 6px 0;
        }
        .header p {
            margin: 0;
            font-size: 14px;
            opacity: 0.9;
        }
        .container {
            width: 90%;
            max-width: 1100px;
            margin: 25px auto;
            background: white;
            padding: 25px;
            border-radius: 8px;
            border: 1px solid #ddd;
        }
        .nav-links {
            margin-bottom: 20px;
        }
        .nav-links a {
            color: #2874a6;
            text-decoration: none;
            margin-right: 18px;
            font-size: 14px;
            font-weight: bold;
        }
        .nav-links a:hover {
            text-decoration: underline;
        }
        .filter-bar {
            background-color: #f8f9fa;
            padding: 15px;
            border-radius: 6px;
            border: 1px solid #e1e4e8;
            margin-bottom: 20px;
            text-align: center;
        }
        .filter-bar label {
            font-weight: bold;
            margin-right: 8px;
        }
        .filter-bar select, .filter-bar button {
            padding: 8px 12px;
            font-size: 14px;
            border-radius: 4px;
            border: 1px solid #ccc;
        }
        .filter-bar button {
            background-color: #117864;
            color: white;
            border: none;
            cursor: pointer;
            margin-left: 6px;
        }
        .filter-bar button:hover {
            background-color: #0e6251;
        }
        .kpi-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 15px;
            margin-bottom: 25px;
        }
        .kpi-card {
            background-color: #f8f9fa;
            border-left: 4px solid #1b4f72;
            padding: 14px 16px;
            border-radius: 4px;
        }
        .kpi-card span {
            display: block;
            font-size: 12px;
            color: #666;
            text-transform: uppercase;
            margin-bottom: 5px;
        }
        .kpi-card strong {
            font-size: 20px;
            color: #1b4f72;
        }
        table {
            border-collapse: collapse;
            width: 100%;
            margin-top: 10px;
        }
        th, td {
            border: 1px solid #ddd;
            padding: 11px 12px;
            text-align: center;
            font-size: 14px;
        }
        th {
            background-color: #1b4f72;
            color: white;
        }
        td.text-left {
            text-align: left;
        }
        td.text-right {
            text-align: right;
        }
        tr:nth-child(even) {
            background-color: #f9fbfd;
        }
        .total-row {
            font-weight: bold;
            background-color: #eaecee !important;
        }
        .badge {
            padding: 4px 8px;
            border-radius: 4px;
            font-size: 12px;
            font-weight: bold;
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
    <p>Yearly Rentals Handled, Contract Revenue Generated, and Monthly Quota Achievement</p>
</div>

<div class="container">

    <div class="nav-links">
        <a href="index.jsp">&larr; Main Menu</a>
        <a href="RentalAgentServlet">Manage Rental Agents</a>
    </div>

    <form class="filter-bar" action="RentalAgentReportServlet" method="GET">
        <label for="year">Report Year:</label>
        <select name="year" id="year">
            <% for (int y = 2025; y <= 2028; y++) { %>
                <option value="<%= y %>" <%= (y == selectedYear) ? "selected" : "" %>>
                    <%= y %>
                </option>
            <% } %>
        </select>
        <button type="submit">Generate Report</button>
    </form>

    <% if (reports != null && !reports.isEmpty()) { %>

        <div class="kpi-grid">
            <div class="kpi-card">
                <span>Total Annual Rentals (<%= selectedYear %>)</span>
                <strong><%= totalTransactions %></strong>
            </div>
            <div class="kpi-card">
                <span>Total Annual Revenue</span>
                <strong><%= currency.format(totalRevenue) %></strong>
            </div>
            <div class="kpi-card">
                <span>Avg. Lease Duration (Active Agents)</span>
                <strong><%= String.format("%.1f", overallAvgDuration) %> days</strong>
            </div>
            <div class="kpi-card">
                <span>Total Quota-Hit Agent-Months</span>
                <strong><%= totalMonthsAchieved %> / <%= reports.size() * 12 %></strong>
            </div>
        </div>

        <table>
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
        <p>No rental agent records found for <%= selectedYear %>. Make sure <code>master_schema.sql</code> has been executed in MySQL Workbench.</p>
    <% } %>

</div>

</body>
</html>