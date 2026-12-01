<%@ page import="java.util.List" %>
<%@ page import="java.util.Map" %>
<%@ page import="java.util.LinkedHashMap" %>
<%@ page import="java.text.NumberFormat" %>
<%@ page import="java.util.Locale" %>
<%@ page import="model.CustomerRentalReport" %>

<%
    Integer selectedMonth = (Integer) request.getAttribute("selectedMonth");
    Integer selectedYear = (Integer) request.getAttribute("selectedYear");

    List<CustomerRentalReport> report =
        (List<CustomerRentalReport>) request.getAttribute("report");

    String[] monthNames = {
        "January", "February", "March", "April",
        "May", "June", "July", "August",
        "September", "October", "November", "December"
    };

    NumberFormat currency = NumberFormat.getCurrencyInstance(
        new Locale("en", "PH")
    );

    Map<String, List<CustomerRentalReport>> groupedReport =
        new LinkedHashMap<>();

    if (report != null) {
        for (CustomerRentalReport row : report) {
            String type = row.getCompanyType();

            if (type == null || type.trim().isEmpty()) {
                type = "Unspecified";
            }

            if (!groupedReport.containsKey(type)) {
                groupedReport.put(type, new java.util.ArrayList<>());
            }

            groupedReport.get(type).add(row);
        }
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Monthly Customer Rental Report</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 30px;
            background-color: #f4f4f4;
        }

        h1 {
            text-align: center;
        }

        .container {
            background: white;
            padding: 25px;
            border-radius: 8px;
        }

        form {
            margin-bottom: 25px;
            text-align: center;
        }

        select, input, button {
            padding: 8px;
            margin: 5px;
        }

        button {
            cursor: pointer;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 15px;
            margin-bottom: 30px;
        }

        th, td {
            padding: 12px;
            border: 1px solid #ccc;
            text-align: left;
        }

        th {
            background-color: #333;
            color: white;
        }

        .total-row {
            font-weight: bold;
            background-color: #eee;
        }

        .type-heading {
            margin-top: 30px;
        }

        .back-link {
            display: inline-block;
            margin-bottom: 20px;
        }
    </style>
</head>

<body>

<div class="container">

    <a class="back-link" href="CustomerServlet">
        Back to Customers
    </a>
    <a href="index.jsp" class="btn">
        Return to Main Menu
    </a>

    <h1>Monthly Customer Rental & Revenue Report</h1>

    <form action="CustomerReportServlet" method="get">

        <label for="month">Month:</label>

        <select name="month" id="month" required>
            <% for (int i = 0; i < 12; i++) { %>
                <option value="<%= i + 1 %>"
                    <%= selectedMonth != null && selectedMonth == (i + 1)
                        ? "selected" : "" %>>
                    <%= monthNames[i] %>
                </option>
            <% } %>
        </select>

        <label for="year">Year:</label>

        <input type="number"
               name="year"
               id="year"
               min="2000"
               max="2100"
               value="<%= selectedYear != null ? selectedYear : 2026 %>"
               required>

        <button type="submit">Generate Report</button>

    </form>

    <% if (report != null) { %>

        <h3>
            Report for
            <%= monthNames[selectedMonth - 1] %>
            <%= selectedYear %>
        </h3>

        <%
            int grandTotalRentals = 0;
            double grandTotalRevenue = 0;

            for (Map.Entry<String, List<CustomerRentalReport>> entry
                    : groupedReport.entrySet()) {

                String companyType = entry.getKey();
                List<CustomerRentalReport> rows = entry.getValue();

                int typeTotalRentals = 0;
                double typeTotalRevenue = 0;
        %>

            <h2 class="type-heading">
                Company Type: <%= companyType %>
            </h2>

            <table>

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

                        grandTotalRentals += row.getTotalRentals();
                        grandTotalRevenue += row.getTotalRevenue();
                    %>

                        <tr>
                            <td><%= row.getCustomerId() %></td>
                            <td><%= row.getBusinessName() %></td>
                            <td><%= row.getTotalRentals() %></td>
                            <td><%= currency.format(row.getTotalRevenue()) %></td>
                        </tr>

                    <% } %>

                    <tr class="total-row">
                        <td colspan="2">
                            <%= companyType %> Total
                        </td>
                        <td><%= typeTotalRentals %></td>
                        <td><%= currency.format(typeTotalRevenue) %></td>
                    </tr>

                </tbody>

            </table>

        <% } %>

        <h2>Overall Grand Total</h2>

        <table>
            <thead>
                <tr>
                    <th>Total Rentals</th>
                    <th>Total Revenue</th>
                </tr>
            </thead>

            <tbody>
                <tr class="total-row">
                    <td><%= grandTotalRentals %></td>
                    <td><%= currency.format(grandTotalRevenue) %></td>
                </tr>
            </tbody>
        </table>

    <% } %>

</div>

</body>
</html>
