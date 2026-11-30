<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List, model.RentalRecord" %>
<%
    // Retrieve data sent by RentalRecordServlet
    RentalRecord editRecord = (RentalRecord) request.getAttribute("editRecord");
    List<RentalRecord> rentalList = (List<RentalRecord>) request.getAttribute("rentalList");
    List<String[]> customerOptions = (List<String[]>) request.getAttribute("customerOptions");
    List<String[]> vehicleOptions = (List<String[]>) request.getAttribute("vehicleOptions");
    List<String[]> agentOptions = (List<String[]>) request.getAttribute("agentOptions");

    String successMessage = (String) request.getAttribute("successMessage");
    String errorMessage = (String) request.getAttribute("errorMessage");
    String activeFilter = (String) request.getAttribute("activeFilter");

    boolean isEdit = (editRecord != null);
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Rental Records Management - CCINFOM</title>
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
            padding: 18px 25px;
        }
        .header h1 {
            margin: 0 0 5px 0;
            font-size: 22px;
        }
        .header a {
            color: #aed6f1;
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
            color: #1b4f72;
            font-size: 18px;
            border-bottom: 1px solid #eee;
            padding-bottom: 8px;
        }
        .alert-success {
            background-color: #d4edda;
            color: #155724;
            border: 1px solid #c3e6cb;
            padding: 12px;
            border-radius: 4px;
            margin-bottom: 15px;
        }
        .alert-error {
            background-color: #f8d7da;
            color: #721c24;
            border: 1px solid #f5c6cb;
            padding: 12px;
            border-radius: 4px;
            margin-bottom: 15px;
        }
        .form-table td {
            padding: 8px 10px;
        }
        input[type="text"], input[type="number"], input[type="date"], select {
            padding: 6px 8px;
            border: 1px solid #ccc;
            border-radius: 4px;
            font-size: 14px;
            width: 220px;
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
        .btn-gray {
            background-color: #7f8c8d;
        }
        .btn-edit {
            background-color: #d68910;
            padding: 5px 10px;
        }
        .btn-delete {
            background-color: #c0392b;
            padding: 5px 10px;
        }
        .filter-row {
            margin-bottom: 12px;
            padding-bottom: 10px;
            border-bottom: 1px dashed #e0e0e0;
        }
        .filter-row:last-child {
            border-bottom: none;
            margin-bottom: 0;
            padding-bottom: 0;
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
            background-color: #1b4f72;
            color: white;
        }
        table.data-table tr:nth-child(even) {
            background-color: #f9f9f9;
        }
    </style>
</head>
<body>

    <div class="header">
        <h1>Rental Records Management (CJ Tan)</h1>
        <a href="index.jsp">&larr; Back to Main Menu</a>
    </div>

    <div class="container">

        <!-- Status Messages -->
        <% if (successMessage != null) { %>
            <div class="alert-success"><%= successMessage %></div>
        <% } %>
        <% if (errorMessage != null) { %>
            <div class="alert-error"><%= errorMessage %></div>
        <% } %>

        <!-- ============================================================== -->
        <!-- SECTION 1: ADD / EDIT RENTAL RECORD FORM                       -->
        <!-- ============================================================== -->
        <div class="box">
            <h2><%= isEdit ? "Edit Rental Record #" + editRecord.getRentalId() : "Add New Rental Record" %></h2>

            <form action="RentalRecordServlet" method="post">
                <!-- Hidden ID field (empty when adding, filled when editing) -->
                <input type="hidden" name="rentalId" value="<%= isEdit ? editRecord.getRentalId() : "" %>">

                <table class="form-table">
                    <tr>
                        <td><strong>Customer:</strong></td>
                        <td>
                            <select name="customerId" required>
                                <option value="">-- Select Customer --</option>
                                <% if (customerOptions != null) {
                                    for (String[] c : customerOptions) {
                                        boolean selected = isEdit && String.valueOf(editRecord.getCustomerId()).equals(c[0]);
                                %>
                                    <option value="<%= c[0] %>" <%= selected ? "selected" : "" %>><%= c[1] %></option>
                                <%  }
                                   } %>
                            </select>
                        </td>

                        <td><strong>Vehicle:</strong></td>
                        <td>
                            <select name="vehicleId" id="vehicleId" onchange="calculateRates()" required>
                                <option value="" data-daily="0" data-monthly="0">-- Select Vehicle --</option>
                                <% if (vehicleOptions != null) {
                                    for (String[] v : vehicleOptions) {
                                        boolean selected = isEdit && String.valueOf(editRecord.getVehicleId()).equals(v[0]);
                                %>
                                    <option value="<%= v[0] %>" data-daily="<%= v[2] %>" data-monthly="<%= v[3] %>" <%= selected ? "selected" : "" %>>
                                        <%= v[1] %>
                                    </option>
                                <%  }
                                   } %>
                            </select>
                        </td>
                    </tr>

                    <tr>
                        <td><strong>Rental Agent:</strong></td>
                        <td>
                            <select name="agentId" required>
                                <option value="">-- Select Agent --</option>
                                <% if (agentOptions != null) {
                                    for (String[] a : agentOptions) {
                                        boolean selected = isEdit && String.valueOf(editRecord.getAgentId()).equals(a[0]);
                                %>
                                    <option value="<%= a[0] %>" <%= selected ? "selected" : "" %>><%= a[1] %></option>
                                <%  }
                                   } %>
                            </select>
                        </td>

                        <td><strong>Rate Type:</strong></td>
                        <td>
                            <select name="rateType" id="rateType" onchange="calculateRates()" required>
                                <option value="DAILY" <%= (isEdit && "DAILY".equals(editRecord.getRateType())) ? "selected" : "" %>>DAILY</option>
                                <option value="MONTHLY" <%= (isEdit && "MONTHLY".equals(editRecord.getRateType())) ? "selected" : "" %>>MONTHLY</option>
                            </select>
                        </td>
                    </tr>

                    <tr>
                        <td><strong>Lease Start Date:</strong></td>
                        <td>
                            <input type="date" name="leaseStartDate" id="leaseStartDate" onchange="calculateRates()"
                                   value="<%= isEdit ? editRecord.getLeaseStartDate() : "" %>" required>
                        </td>

                        <td><strong>Lease End Date:</strong></td>
                        <td>
                            <input type="date" name="leaseEndDate" id="leaseEndDate" onchange="calculateRates()"
                                   value="<%= isEdit ? editRecord.getLeaseEndDate() : "" %>" required>
                        </td>
                    </tr>

                    <tr>
                        <td><strong>Agreed Rate (PHP):</strong></td>
                        <td>
                            <input type="number" step="0.01" name="agreedRate" id="agreedRate" oninput="recalcTotalOnly()"
                                   value="<%= isEdit ? editRecord.getAgreedRate() : "" %>" required>
                        </td>

                        <td><strong>Total Contract Value (PHP):</strong></td>
                        <td>
                            <input type="number" step="0.01" name="totalContractValue" id="totalContractValue"
                                   value="<%= isEdit ? editRecord.getTotalContractValue() : "" %>" required>
                        </td>
                    </tr>

                    <tr>
                        <td colspan="4">
                            <button type="submit" class="btn"><%= isEdit ? "Update Rental Record" : "Save Rental Record" %></button>
                            <% if (isEdit) { %>
                                <a href="RentalRecordServlet" class="btn btn-gray">Cancel Edit</a>
                            <% } %>
                        </td>
                    </tr>
                </table>
            </form>
        </div>

        <!-- ============================================================== -->
        <!-- SECTION 2: THREE REQUIRED FILTER VIEWS                         -->
        <!-- ============================================================== -->
        <div class="box">
            <h2>Filter Rental Records</h2>

            <!-- Filter 1: By Lease Duration -->
            <div class="filter-row">
                <form action="RentalRecordServlet" method="get">
                    <input type="hidden" name="action" value="filterDuration">
                    <strong>1. By Lease Duration (Days):</strong>
                    <input type="number" name="durationDays" placeholder="e.g. 7 or 30" min="1" required>
                    <button type="submit" class="btn">Filter Duration</button>
                </form>
            </div>

            <!-- Filter 2: By Customer -->
            <div class="filter-row">
                <form action="RentalRecordServlet" method="get">
                    <input type="hidden" name="action" value="filterCustomer">
                    <strong>2. By Customer:</strong>
                    <select name="customerId" required>
                        <option value="">-- Choose Customer --</option>
                        <% if (customerOptions != null) {
                            for (String[] c : customerOptions) { %>
                                <option value="<%= c[0] %>"><%= c[1] %></option>
                        <%  }
                           } %>
                    </select>
                    <button type="submit" class="btn">Filter Customer</button>
                </form>
            </div>

            <!-- Filter 3: By Daily/Monthly Rate -->
            <div class="filter-row">
                <form action="RentalRecordServlet" method="get">
                    <input type="hidden" name="action" value="filterRate">
                    <strong>3. By Rate Type &amp; Max Rate:</strong>
                    <select name="rateType">
                        <option value="ALL">All Rate Types</option>
                        <option value="DAILY">DAILY</option>
                        <option value="MONTHLY">MONTHLY</option>
                    </select>
                    <input type="number" step="0.01" name="maxRate" placeholder="Max Agreed Rate (optional)">
                    <button type="submit" class="btn">Filter Rate</button>
                    <a href="RentalRecordServlet" class="btn btn-gray">Reset / Show All</a>
                </form>
            </div>
        </div>

        <!-- ============================================================== -->
        <!-- SECTION 3: RENTAL RECORDS TABLE                                -->
        <!-- ============================================================== -->
        <div class="box">
            <h2>
                Rental Records List
                <% if (activeFilter != null) { %>
                    <span style="font-size: 14px; color: #117864;">(Filtered by <%= activeFilter %>)</span>
                <% } %>
            </h2>

            <table class="data-table">
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Customer</th>
                        <th>Vehicle</th>
                        <th>Agent</th>
                        <th>Start Date</th>
                        <th>End Date</th>
                        <th>Duration</th>
                        <th>Rate Type</th>
                        <th>Agreed Rate</th>
                        <th>Total Value</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <% if (rentalList != null && !rentalList.isEmpty()) {
                        for (RentalRecord r : rentalList) { %>
                            <tr>
                                <td><%= r.getRentalId() %></td>
                                <td><%= r.getCustomerName() %></td>
                                <td><%= r.getVehicleName() %></td>
                                <td><%= r.getAgentName() %></td>
                                <td><%= r.getLeaseStartDate() %></td>
                                <td><%= r.getLeaseEndDate() %></td>
                                <td><%= r.getLeaseDuration() %> days</td>
                                <td><%= r.getRateType() %></td>
                                <td><%= String.format("%.2f", r.getAgreedRate()) %></td>
                                <td><%= String.format("%.2f", r.getTotalContractValue()) %></td>
                                <td>
                                    <a href="RentalRecordServlet?action=edit&rentalId=<%= r.getRentalId() %>" class="btn btn-edit">Edit</a>
                                    <a href="RentalRecordServlet?action=delete&rentalId=<%= r.getRentalId() %>"
                                       class="btn btn-delete"
                                       onclick="return confirm('Are you sure you want to delete Rental #<%= r.getRentalId() %>?');">Delete</a>
                                </td>
                            </tr>
                    <%  }
                       } else { %>
                        <tr>
                            <td colspan="11" style="text-align: center; padding: 15px;">
                                No rental records found. (Make sure you open this page through <strong>RentalRecordServlet</strong>.)
                            </td>
                        </tr>
                    <% } %>
                </tbody>
            </table>
        </div>

    </div>

    <!-- Simple helper script to auto-fill Agreed Rate & Total Contract Value -->
    <script>
        function calculateRates() {
            var vehicleSelect = document.getElementById("vehicleId");
            var selectedOption = vehicleSelect.options[vehicleSelect.selectedIndex];
            var rateType = document.getElementById("rateType").value;

            var dailyRate = parseFloat(selectedOption.getAttribute("data-daily")) || 0;
            var monthlyRate = parseFloat(selectedOption.getAttribute("data-monthly")) || 0;

            var rate = (rateType === "MONTHLY") ? monthlyRate : dailyRate;
            if (rate > 0) {
                document.getElementById("agreedRate").value = rate.toFixed(2);
            }
            recalcTotalOnly();
        }

        function recalcTotalOnly() {
            var startVal = document.getElementById("leaseStartDate").value;
            var endVal = document.getElementById("leaseEndDate").value;
            var rateType = document.getElementById("rateType").value;
            var agreedRate = parseFloat(document.getElementById("agreedRate").value) || 0;

            if (startVal && endVal && agreedRate > 0) {
                var startDate = new Date(startVal);
                var endDate = new Date(endVal);
                var diffDays = Math.round((endDate - startDate) / (1000 * 60 * 60 * 24));

                if (diffDays > 0) {
                    var total = 0;
                    if (rateType === "MONTHLY") {
                        var months = Math.max(1, Math.round(diffDays / 30));
                        total = agreedRate * months;
                    } else {
                        total = agreedRate * diffDays;
                    }
                    document.getElementById("totalContractValue").value = total.toFixed(2);
                }
            }
        }
    </script>

</body>
</html>