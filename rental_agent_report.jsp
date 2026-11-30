
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="model.RentalAgentReport"%>

<!DOCTYPE html>
<html>
<head>
    <title>Annual Rental Agent Report</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 30px;
        }

        table {
            border-collapse: collapse;
            width: 100%;
            margin-top: 20px;
        }

        th, td {
            border: 1px solid #ccc;
            padding: 10px;
            text-align: center;
        }

        th {
            background-color: #eeeeee;
        }

        form {
            margin-bottom: 20px;
        }
    </style>
</head>
<body>

<h2>Annual Rental Agent Performance Report</h2>

<form action="RentalAgentReportServlet" method="GET">
    <label>Select Year:</label>

    <select name="year">
        <%
            int selectedYear = (Integer) request.getAttribute("selectedYear");

            for (int y = 2020; y <= 2030; y++) {
        %>
            <option value="<%= y %>"
                <%= (y == selectedYear) ? "selected" : "" %>>
                <%= y %>
            </option>
        <%
            }
        %>
    </select>

    <button type="submit">Generate Report</button>
</form>

<%
    List<RentalAgentReport> reports =
        (List<RentalAgentReport>) request.getAttribute("reports");

    if (reports != null && !reports.isEmpty()) {
%>

<table>
    <tr>
        <th>Agent ID</th>
        <th>Agent Name</th>
        <th>Annual Transactions</th>
        <th>Annual Revenue</th>
        <th>Average Rental Duration (Days)</th>
        <th>Months Achieved</th>
        <th>Quota Achievement (%)</th>
    </tr>

    <%
        for (RentalAgentReport report : reports) {
    %>
    <tr>
        <td><%= report.getAgent_id() %></td>
        <td><%= report.getFull_name() %></td>
        <td><%= report.getAnnual_transactions() %></td>
        <td><%= String.format("%.2f", report.getAnnual_revenue()) %></td>
        <td><%= String.format("%.2f", report.getAverage_rental_duration()) %></td>
        <td><%= report.getMonths_achieved() %> / 12</td>
        <td><%= String.format("%.2f", report.getQuota_achievement_percentage()) %>%</td>
    </tr>
    <%
        }
    %>
</table>

<%
    } else {
%>
    <p>No annual report data found.</p>
<%
    }
%>

<br>
<a href="RentalAgentServlet">Back to Rental Agents</a>

</body>
</html>
