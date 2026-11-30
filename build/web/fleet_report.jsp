<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%
    // Retrieve report data sent by FleetReportServlet
    List<String[]> category_summary_list = (List<String[]>) request.getAttribute("category_summary_list");
    List<String[]> active_lease_list = (List<String[]>) request.getAttribute("active_lease_list");

    Integer total_active_leases_obj = (Integer) request.getAttribute("total_active_leases");
    Double overall_avg_duration_obj = (Double) request.getAttribute("overall_avg_duration");
    Double overall_avg_monthly_rate_obj = (Double) request.getAttribute("overall_avg_monthly_rate");
    Double total_mrr_obj = (Double) request.getAttribute("total_mrr");

    String start_date = (String) request.getAttribute("start_date");
    String end_date = (String) request.getAttribute("end_date");
    String period_label = (String) request.getAttribute("period_label");
    String error_message = (String) request.getAttribute("error_message");

    // Safe defaults if opened directly without passing through FleetReportServlet
    int total_active_leases = (total_active_leases_obj != null) ? total_active_leases_obj : 0;
    double overall_avg_duration = (overall_avg_duration_obj != null) ? overall_avg_duration_obj : 0.0;
    double overall_avg_monthly_rate = (overall_avg_monthly_rate_obj != null) ? overall_avg_monthly_rate_obj : 0.0;
    double total_mrr = (total_mrr_obj != null) ? total_mrr_obj : 0.0;

    if (start_date == null) start_date = "";
    if (end_date == null) end_date = "";
    if (period_label == null) period_label = "All Recorded Lease Periods";
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Long-Term Fleet Lease &amp; MRR Report - CCINFOM</title>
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
        .filter-bar {
            display: flex;
            flex-wrap: wrap;
            align-items: center;
            gap: 12px;
        }
        input[type="date"] {
            padding: 6px 8px;
            border: 1px solid #ccc;
            border-radius: 4px;
            font-size: 14px;
        }
        .btn {
            padding: 8px 14px;
            background-color: #117864;
            color: white;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            text-decoration: none;
            font-size: 13px;
            display: inline-block;
        }
        .btn:hover {
            background-color: #0e6251;
        }
        .btn-gray {
            background-color: #7f8c8d;
        }
        .btn-gray:hover {
            background-color: #626567;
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
        .period-badge {
            display: inline-block;
            margin-top: 10px;
            font-size: 13px;
            color: #1b4f72;
            font-weight: bold;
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
        .num-col {
            text-align: right !important;
        }
        @media print {
            .no-print {
                display: none !important;
            }
            body {
                background-color: white;
            }
            .box {
                border: none;
                padding: 0;
            }
        }
    </style>
</head>
<body>

    <div class="header">
        <h1>Long-Term Fleet Lease &amp; MRR Report (Patricia Naui)</h1>
        <a href="index.jsp" class="no-print">&larr; Back to Main Menu</a>
    </div>

    <div class="container">

        <% if (error_message != null) { %>
            <div class="alert-error"><%= error_message %></div>
        <% } %>

        <button class="btn-print no-print" onclick="window.print()">Print / Save as PDF</button>

        <!-- ============================================================== -->
        <!-- SECTION 1: REPORTING PERIOD FILTER                             -->
        <!-- ============================================================== -->
        <div class="box no-print">
            <h2>Filter by Lease Period</h2>

            <form action="FleetReportServlet" method="get" class="filter-bar">
                <label for="start_date"><strong>Period Start:</strong></label>
                <input type="date" id="start_date" name="start_date" value="<%= start_date %>" required>

                <label for="end_date"><strong>Period End:</strong></label>
                <input type="date" id="end_date" name="end_date" value="<%= end_date %>" required>

                <button type="submit" class="btn">Generate Report</button>
                <a href="FleetReportServlet" class="btn btn-gray">Reset / Show All</a>
            </form>
        </div>

        <!-- ============================================================== -->
        <!-- SECTION 2: FLEET MRR & CATEGORY AGGREGATE SUMMARY              -->
        <!-- ============================================================== -->
        <div class="box">
            <h2>Part 1: Fleet Lease &amp; MRR Summary by Vehicle Category</h2>
            <div class="period-badge">Reporting Period: <%= period_label %></div>
            <br><br>

            <table class="summary-table">
                <tr>
                    <td>
                        <span class="summary-label">Total Active Leases</span>
                        <span class="summary-value"><%= total_active_leases %></span>
                    </td>
                    <td>
                        <span class="summary-label">Average Lease Duration</span>
                        <span class="summary-value"><%= String.format("%.1f", overall_avg_duration) %> days</span>
                    </td>
                    <td>
                        <span class="summary-label">Average Monthly Rate (PHP)</span>
                        <span class="summary-value"><%= String.format("%,.2f", overall_avg_monthly_rate) %></span>
                    </td>
                    <td>
                        <span class="summary-label">Total Fleet MRR (PHP)</span>
                        <span class="summary-value"><%= String.format("%,.2f", total_mrr) %></span>
                    </td>
                </tr>
            </table>

            <table class="data-table">
                <thead>
                    <tr>
                        <th>Vehicle Category</th>
                        <th class="num-col">Active Leases</th>
                        <th class="num-col">Average Lease Duration</th>
                        <th class="num-col">Average Monthly Rate (PHP)</th>
                        <th class="num-col">Total Category MRR (PHP)</th>
                    </tr>
                </thead>
                <tbody>
                    <% if (category_summary_list != null && !category_summary_list.isEmpty()) {
                        for (String[] row : category_summary_list) { %>
                            <tr>
                                <td><strong><%= row[0] %></strong></td>
                                <td class="num-col"><%= row[1] %></td>
                                <td class="num-col"><%= row[2] %> days</td>
                                <td class="num-col"><%= row[3] %></td>
                                <td class="num-col"><strong><%= row[4] %></strong></td>
                            </tr>
                    <%  }
                       } else { %>
                        <tr>
                            <td colspan="5" style="text-align: center; padding: 15px;">
                                No active lease records found for the selected period. (Make sure you open this page through <strong>FleetReportServlet</strong>.)
                            </td>
                        </tr>
                    <% } %>
                </tbody>
            </table>
        </div>

        <!-- ============================================================== -->
        <!-- SECTION 3: DETAILED ACTIVE LEASES INCLUDED IN REPORT           -->
        <!-- ============================================================== -->
        <div class="box">
            <h2>Part 2: Active Lease Breakdown by Vehicle</h2>

            <table class="data-table">
                <thead>
                    <tr>
                        <th>Rental ID</th>
                        <th>Vehicle ID</th>
                        <th>Vehicle (Make &amp; Model)</th>
                        <th>Category</th>
                        <th>Start Date</th>
                        <th>End Date</th>
                        <th class="num-col">Duration</th>
                        <th>Rate Type</th>
                        <th class="num-col">Agreed Rate (PHP)</th>
                        <th class="num-col">Monthly MRR (PHP)</th>
                    </tr>
                </thead>
                <tbody>
                    <% if (active_lease_list != null && !active_lease_list.isEmpty()) {
                        for (String[] lease : active_lease_list) { %>
                            <tr>
                                <td><%= lease[0] %></td>
                                <td><%= lease[1] %></td>
                                <td><%= lease[2] %></td>
                                <td><%= lease[3] %></td>
                                <td><%= lease[4] %></td>
                                <td><%= lease[5] %></td>
                                <td class="num-col"><%= lease[6] %> days</td>
                                <td><%= lease[7] %></td>
                                <td class="num-col"><%= lease[8] %></td>
                                <td class="num-col"><%= lease[9] %></td>
                            </tr>
                    <%  }
                       } else { %>
                        <tr>
                            <td colspan="10" style="text-align: center; padding: 15px;">
                                No individual lease records to display for this period.
                            </td>
                        </tr>
                    <% } %>
                </tbody>
            </table>
        </div>

    </div>

</body>
</html>