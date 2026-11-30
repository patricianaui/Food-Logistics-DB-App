<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List, model.Vehicle" %>
<%
    // Retrieve data sent by VehicleServlet
    Vehicle edit_vehicle = (Vehicle) request.getAttribute("edit_vehicle");
    List<Vehicle> vehicle_list = (List<Vehicle>) request.getAttribute("vehicle_list");

    String success_message = (String) request.getAttribute("success_message");
    String error_message = (String) request.getAttribute("error_message");
    String active_filter = (String) request.getAttribute("active_filter");

    boolean is_edit = (edit_vehicle != null);

    String[] categories = {
        "CHILLER VAN",
        "FREEZER VAN",
        "MULTI-TEMPERATURE VAN",
        "AMBIENT DRY VAN",
        "REFRIGERATED BOX TRUCK",
        "HEAVY REEFER TRUCK"
    };

    String[] statuses = {
        "AVAILABLE",
        "RESERVED",
        "RENTED",
        "UNDER MAINTENANCE",
        "RETIRED"
    };
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Vehicle Records Management - CCINFOM</title>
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
        input[type="text"], input[type="number"], select {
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
        <h1>Vehicle Records Management (Patricia Naui)</h1>
        <a href="index.jsp">&larr; Back to Main Menu</a>
    </div>

    <div class="container">

        <!-- Status Messages -->
        <% if (success_message != null) { %>
            <div class="alert-success"><%= success_message %></div>
        <% } %>
        <% if (error_message != null) { %>
            <div class="alert-error"><%= error_message %></div>
        <% } %>

        <!-- ============================================================== -->
        <!-- SECTION 1: ADD / EDIT VEHICLE RECORD FORM                      -->
        <!-- ============================================================== -->
        <div class="box">
            <h2><%= is_edit ? "Edit Vehicle #" + edit_vehicle.get_vehicle_id() : "Add New Vehicle Record" %></h2>

            <form action="VehicleServlet" method="post">
                <input type="hidden" name="vehicle_id" value="<%= is_edit ? edit_vehicle.get_vehicle_id() : "" %>">

                <table class="form-table">
                    <tr>
                        <td><strong>Make:</strong></td>
                        <td>
                            <input type="text" name="make" placeholder="e.g. Isuzu, Toyota, Hino"
                                   value="<%= is_edit ? edit_vehicle.get_make() : "" %>" required>
                        </td>

                        <td><strong>Model:</strong></td>
                        <td>
                            <input type="text" name="model" placeholder="e.g. Traviz Dual-Zone"
                                   value="<%= is_edit ? edit_vehicle.get_model() : "" %>" required>
                        </td>
                    </tr>

                    <tr>
                        <td><strong>Category:</strong></td>
                        <td>
                            <select name="category" required>
                                <option value="">-- Select Category --</option>
                                <% for (String cat : categories) {
                                    boolean selected = is_edit && cat.equals(edit_vehicle.get_category());
                                %>
                                    <option value="<%= cat %>" <%= selected ? "selected" : "" %>><%= cat %></option>
                                <% } %>
                            </select>
                        </td>

                        <td><strong>Status:</strong></td>
                        <td>
                            <select name="status" required>
                                <% for (String st : statuses) {
                                    boolean selected = is_edit
                                            ? st.equals(edit_vehicle.get_status())
                                            : "AVAILABLE".equals(st);
                                %>
                                    <option value="<%= st %>" <%= selected ? "selected" : "" %>><%= st %></option>
                                <% } %>
                            </select>
                        </td>
                    </tr>

                    <tr>
                        <td><strong>Weight Limit (kg):</strong></td>
                        <td>
                            <input type="number" step="0.01" min="0" name="weight_limit" placeholder="e.g. 1350.00"
                                   value="<%= is_edit ? edit_vehicle.get_weight_limit() : "" %>" required>
                        </td>

                        <td><strong>Volume Limit (m&sup3;):</strong></td>
                        <td>
                            <input type="number" step="0.01" min="0" name="volume_limit" placeholder="e.g. 7.80"
                                   value="<%= is_edit ? edit_vehicle.get_volume_limit() : "" %>" required>
                        </td>
                    </tr>

                    <tr>
                        <td><strong>Daily Rate (PHP):</strong></td>
                        <td>
                            <input type="number" step="0.01" min="0" name="daily_rate" id="daily_rate"
                                   oninput="suggestMonthlyRate()" placeholder="e.g. 4500.00"
                                   value="<%= is_edit ? edit_vehicle.get_daily_rate() : "" %>" required>
                        </td>

                        <td><strong>Monthly Rate (PHP):</strong></td>
                        <td>
                            <input type="number" step="0.01" min="0" name="monthly_rate" id="monthly_rate"
                                   placeholder="e.g. 110000.00"
                                   value="<%= is_edit ? edit_vehicle.get_monthly_rate() : "" %>" required>
                        </td>
                    </tr>

                    <tr>
                        <td colspan="4">
                            <button type="submit" class="btn"><%= is_edit ? "Update Vehicle Record" : "Save Vehicle Record" %></button>
                            <% if (is_edit) { %>
                                <a href="VehicleServlet" class="btn btn-gray">Cancel Edit</a>
                            <% } %>
                        </td>
                    </tr>
                </table>
            </form>
        </div>

        <!-- ============================================================== -->
        <!-- SECTION 2: FOUR REQUIRED FILTER VIEWS                          -->
        <!-- ============================================================== -->
        <div class="box">
            <h2>Filter Vehicle Records</h2>

            <!-- Filter 1: By Category -->
            <div class="filter-row">
                <form action="VehicleServlet" method="get">
                    <input type="hidden" name="action" value="filter_category">
                    <strong>1. By Vehicle Category:</strong>
                    <select name="category" required>
                        <option value="">-- Choose Category --</option>
                        <% for (String cat : categories) { %>
                            <option value="<%= cat %>"><%= cat %></option>
                        <% } %>
                    </select>
                    <button type="submit" class="btn">Filter Category</button>
                </form>
            </div>

            <!-- Filter 2: By Weight / Volume Limit -->
            <div class="filter-row">
                <form action="VehicleServlet" method="get">
                    <input type="hidden" name="action" value="filter_capacity">
                    <strong>2. By Minimum Capacity:</strong>
                    <input type="number" step="0.01" min="0" name="min_weight" placeholder="Min Weight in kg (optional)">
                    <input type="number" step="0.01" min="0" name="min_volume" placeholder="Min Volume in m&sup3; (optional)">
                    <button type="submit" class="btn">Filter Capacity</button>
                </form>
            </div>

            <!-- Filter 3: Available Vehicles for Rent -->
            <div class="filter-row">
                <form action="VehicleServlet" method="get">
                    <input type="hidden" name="action" value="filter_available">
                    <strong>3. Available Vehicles Only:</strong>
                    <button type="submit" class="btn">Show Available Vehicles</button>
                </form>
            </div>

            <!-- Filter 4: Available Vehicles Based on Daily Rate -->
            <div class="filter-row">
                <form action="VehicleServlet" method="get">
                    <input type="hidden" name="action" value="filter_available_rate">
                    <strong>4. Available Vehicles by Max Daily Rate (PHP):</strong>
                    <input type="number" step="0.01" min="0" name="max_daily_rate" placeholder="e.g. 5000.00" required>
                    <button type="submit" class="btn">Filter Available by Rate</button>
                    <a href="VehicleServlet" class="btn btn-gray">Reset / Show All</a>
                </form>
            </div>
        </div>

        <!-- ============================================================== -->
        <!-- SECTION 3: VEHICLE RECORDS TABLE                               -->
        <!-- ============================================================== -->
        <div class="box">
            <h2>
                Vehicle Fleet List
                <% if (active_filter != null) { %>
                    <span style="font-size: 14px; color: #117864;">(Filtered by <%= active_filter %>)</span>
                <% } %>
            </h2>

            <table class="data-table">
                <thead>
                    <tr>
                        <th>Vehicle ID</th>
                        <th>Make</th>
                        <th>Model</th>
                        <th>Category</th>
                        <th>Weight Limit</th>
                        <th>Volume Limit</th>
                        <th>Daily Rate</th>
                        <th>Monthly Rate</th>
                        <th>Status</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <% if (vehicle_list != null && !vehicle_list.isEmpty()) {
                        for (Vehicle v : vehicle_list) { %>
                            <tr>
                                <td><%= v.get_vehicle_id() %></td>
                                <td><%= v.get_make() %></td>
                                <td><%= v.get_model() %></td>
                                <td><%= v.get_category() %></td>
                                <td><%= String.format("%.2f", v.get_weight_limit()) %> kg</td>
                                <td><%= String.format("%.2f", v.get_volume_limit()) %> m&sup3;</td>
                                <td><%= String.format("%.2f", v.get_daily_rate()) %></td>
                                <td><%= String.format("%.2f", v.get_monthly_rate()) %></td>
                                <td><%= v.get_status() %></td>
                                <td>
                                    <a href="VehicleServlet?action=edit&vehicle_id=<%= v.get_vehicle_id() %>" class="btn btn-edit">Edit</a>
                                    <a href="VehicleServlet?action=delete&vehicle_id=<%= v.get_vehicle_id() %>"
                                       class="btn btn-delete"
                                       onclick="return confirm('Are you sure you want to delete Vehicle #<%= v.get_vehicle_id() %>?');">Delete</a>
                                </td>
                            </tr>
                    <%  }
                       } else { %>
                        <tr>
                            <td colspan="10" style="text-align: center; padding: 15px;">
                                No vehicle records found in ccinfom_rental_db.
                            </td>
                        </tr>
                    <% } %>
                </tbody>
            </table>
        </div>

    </div>

    <script>
        function suggestMonthlyRate() {
            var isEdit = <%= is_edit %>;
            if (!isEdit) {
                var daily = parseFloat(document.getElementById("daily_rate").value) || 0;
                if (daily > 0) {
                    document.getElementById("monthly_rate").value = (daily * 24).toFixed(2);
                }
            }
        }
    </script>

</body>
</html>