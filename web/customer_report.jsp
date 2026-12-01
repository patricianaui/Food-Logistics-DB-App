<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List, java.util.ArrayList, java.util.Map, java.util.LinkedHashMap" %>
<%@ page import="java.text.NumberFormat, java.util.Locale, java.time.LocalDate" %>
<%@ page import="model.CustomerRentalReport" %>
<%
    Integer selectedMonth = (Integer) request.getAttribute("selectedMonth");
    Integer selectedYear = (Integer) request.getAttribute("selectedYear");
    List<CustomerRentalReport> report = (List<CustomerRentalReport>) request.getAttribute("report");

    int displayMonth = (selectedMonth != null) ? selectedMonth : LocalDate.now().getMonthValue();
    int displayYear = (selectedYear != null) ? selectedYear : LocalDate.now().getYear();

    String[] monthNames = {
        "January", "February", "March", "April",
        "May", "June", "July", "August",
        "September", "October", "November", "December"
    };

    NumberFormat currency = NumberFormat.getCurrencyInstance(new Locale("en", "PH"));

    Map<String, List<CustomerRentalReport>> groupedReport = new LinkedHashMap<>();
    int grandTotalRentals = 0;
    double grandTotalRevenue = 0.0;
    int activeCustomerCount = 0;

    if (report != null) {
        activeCustomerCount = report.size();
        for (CustomerRentalReport row : report) {
            String type = row.getCompanyType();
            if (type == null || type.trim().isEmpty()) {
                type = "Unspecified";
            }

            if (!groupedReport.containsKey(type)) {
                groupedReport.put(type, new ArrayList<>());
            }
            groupedReport.get(type).add(row);

            grandTotalRentals += row.getTotalRentals();
            grandTotalRevenue += row.getTotalRevenue();
        }
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Monthly Customer Rental &amp; Revenue Report - CCINFOM</title>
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
            gap: 12px;
        }
        .filter-form label {
            font-weight: bold;
            font-size: 14px;
        }
        select, input[type="number"] {
            padding: 6px 8px;
            border: 1px solid #ccc;
            border-radius: 4px;
            font-size: 14px;
        }
        input[type="number"] {
            width: 110px;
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
        .toolbar {
            margin-bottom: 15px;
        }
        .summary-table {
            width: 100%;
            border-collapse: collapse;
            margin-bottom: 5px;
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
        table.data-table tr.total-row {
            font-weight: bold;
            background-color: #e8f6f3;
            color: #0e6251;
        }
    </style>
</head>
<body>

    <div class="header">
        <h1>Monthly Customer Rental &amp; Revenue Report</h1>
        <div class="header-links">
            <a href="index.jsp">&larr; Back to Main Menu</a>
        </div>
    </div>

    <div class="container">

        <div class="toolbar">
            <button type="button" class="btn" onclick="window.print()">Print / Save as PDF</button>
        </div>

        <!-- ============================================================== -->
        <!-- REPORT PERIOD FILTER & EXECUTIVE KPI SUMMARY                   -->
        <!-- ============================================================== -->
        <div class="box">
            <h2>Report Period: <%= monthNames[displayMonth - 1] %> <%= displayYear %></h2>

            <form class="filter-form" action="CustomerReportServlet" method="get" style="margin-bottom: 18px;">
                <label for="month">Month:</label>
                <select name="month" id="month" required>
                    <% for (int i = 0; i < 12; i++) { %>
                        <option value="<%= i + 1 %>" <%= (displayMonth == (i + 1)) ? "selected" : "" %>>
                            <%= monthNames[i] %>
                        </option>
                    <% } %>
                </select>

                <label for="year">Year:</label>
                <input type="number" name="year" id="year" min="2000" max="2100"
                       value="<%= displayYear %>" required>

                <button type="submit" class="btn">Generate Report</button>
            </form>

            <table class="summary-table">
                <tr>
                    <td>
                        <span class="summary-label">Active B2B Customers</span>
                        <span class="summary-value"><%= activeCustomerCount %></span>
                    </td>
                    <td>
                        <span class="summary-label">Total Rental Transactions</span>
                        <span class="summary-value"><%= grandTotalRentals %></span>
                    </td>
                    <td>
                        <span class="summary-label">Overall Grand Total Revenue</span>
                        <span class="summary-value"><%= currency.format(grandTotalRevenue) %></span>
                    </td>
                </tr>
            </table>
        </div>

        <!-- ============================================================== -->
        <!-- GROUPED BREAKDOWN BY COMPANY TYPE                              -->
        <!-- ============================================================== -->
        <% if (report != null && !groupedReport.isEmpty()) {
            for (Map.Entry<String, List<CustomerRentalReport>> entry : groupedReport.entrySet()) {
                String companyType = entry.getKey();
                List<CustomerRentalReport> rows = entry.getValue();

                int typeTotalRentals = 0;
                double typeTotalRevenue = 0.0;
        %>
            <div class="box">
                <h2>Company Type: <%= companyType %></h2>

                <table class="data-table">
                    <thead>
                        <tr>
                            <th>Customer ID</th>
                            <th>Business Name</th>
                            <th>Total Rentals</th>
                            <th>Total Revenue</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% for (CustomerRentalReport row : rows) {
                            typeTotalRentals += row.getTotalRentals();
                            typeTotalRevenue += row.getTotalRevenue();
                        %>
                            <tr>
                                <td><%= row.getCustomerId() %></td>
                                <td><%= row.getBusinessName() %></td>
                                <td><%= row.getTotalRentals() %></td>
                                <td><%= currency.format(row.getTotalRevenue()) %></td>
                            </tr>
                        <% } %>
                        <tr class="total-row">
                            <td colspan="2"><%= companyType %> Total</td>
                            <td><%= typeTotalRentals %></td>
                            <td><%= currency.format(typeTotalRevenue) %></td>
                        </tr>
                    </tbody>
                </table>
            </div>
        <%  } %>

            <!-- ========================================================== -->
            <!-- OVERALL GRAND TOTAL TABLE                                  -->
            <!-- ========================================================== -->
            <div class="box">
                <h2>Overall Grand Total (<%= monthNames[displayMonth - 1] %> <%= displayYear %>)</h2>

                <table class="data-table">
                    <thead>
                        <tr>
                            <th>Report Period</th>
                            <th>Total Active Customers</th>
                            <th>Total Rentals</th>
                            <th>Total Revenue</th>
                        </tr>
                    </thead>
                    <tbody>
                        <tr class="total-row">
                            <td><%= monthNames[displayMonth - 1] %> <%= displayYear %></td>
                            <td><%= activeCustomerCount %></td>
                            <td><%= grandTotalRentals %></td>
                            <td><%= currency.format(grandTotalRevenue) %></td>
                        </tr>
                    </tbody>
                </table>
            </div>

        <% } else { %>
            <div class="box">
                <h2>Customer Rental Breakdown</h2>
                <p style="text-align: center; color: #666; padding: 15px 0;">
                    No customer rental records found for <strong><%= monthNames[displayMonth - 1] %> <%= displayYear %></strong>.
                    (Make sure you open this page through <strong>CustomerReportServlet</strong>.)
                </p>
            </div>
        <% } %>

    </div>

</body>
</html>