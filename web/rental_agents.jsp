<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List, model.RentalAgent" %>
<%
    List<RentalAgent> agents = (List<RentalAgent>) request.getAttribute("agents");
    String filterType = (String) request.getAttribute("filterType");
    Object filterValue = request.getAttribute("filterValue");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Rental Agents Management - CCINFOM</title>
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
        .header a:hover {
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
            color: #1b4f72;
            font-size: 18px;
            border-bottom: 1px solid #eee;
            padding-bottom: 8px;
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
        .btn-gray:hover {
            background-color: #626567;
        }
        .btn-edit {
            background-color: #d68910;
            padding: 5px 10px;
        }
        .btn-edit:hover {
            background-color: #b9770e;
        }
        .btn-delete {
            background-color: #c0392b;
            padding: 5px 10px;
        }
        .btn-delete:hover {
            background-color: #922b21;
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
        .filter-row strong {
            display: inline-block;
            min-width: 240px;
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
        .status-active {
            color: #155724;
            font-weight: bold;
        }
        .status-inactive {
            color: #922b21;
            font-weight: bold;
        }
    </style>
</head>
<body>

    <div class="header">
        <h1>Rental Agents Management</h1>
        <a href="index.jsp">&larr; Back to Main Menu</a>
    </div>

    <div class="container">

        <!-- ============================================================== -->
        <!-- SECTION 1: ADD NEW RENTAL AGENT FORM                           -->
        <!-- ============================================================== -->
        <div class="box">
            <h2>Add New Rental Agent</h2>

            <form action="RentalAgentServlet" method="post">
                <input type="hidden" name="action" value="add">

                <table class="form-table">
                    <tr>
                        <td><strong>Full Name:</strong></td>
                        <td>
                            <input type="text" name="full_name" placeholder="e.g. Juan Dela Cruz" required>
                        </td>

                        <td><strong>Phone Number:</strong></td>
                        <td>
                            <input type="text" name="phone" placeholder="e.g. 09171234567">
                        </td>
                    </tr>

                    <tr>
                        <td><strong>Monthly Quota (PHP):</strong></td>
                        <td>
                            <input type="number" name="monthly_quota" placeholder="e.g. 500000.00"
                                   step="0.01" min="0" required>
                        </td>

                        <td><strong>Status:</strong></td>
                        <td>
                            <select name="status" required>
                                <option value="Active">Active</option>
                                <option value="Inactive">Inactive</option>
                            </select>
                        </td>
                    </tr>

                    <tr>
                        <td colspan="4">
                            <button type="submit" class="btn">Save Rental Agent</button>
                        </td>
                    </tr>
                </table>
            </form>
        </div>

        <!-- ============================================================== -->
        <!-- SECTION 2: FILTER RENTAL AGENTS                                -->
        <!-- ============================================================== -->
        <div class="box">
            <h2>Filter Rental Agents</h2>

            <!-- Filter 1: By Status -->
            <div class="filter-row">
                <form action="RentalAgentServlet" method="get">
                    <input type="hidden" name="action" value="filterStatus">
                    <strong>1. By Agent Status:</strong>
                    <select name="status">
                        <option value="Active">Active</option>
                        <option value="Inactive">Inactive</option>
                    </select>
                    <button type="submit" class="btn">Filter Status</button>
                </form>
            </div>

            <!-- Filter 2: By Minimum Monthly Quota -->
            <div class="filter-row">
                <form action="RentalAgentServlet" method="get">
                    <input type="hidden" name="action" value="filterQuota">
                    <strong>2. By Minimum Monthly Quota (PHP):</strong>
                    <input type="number" name="quota" placeholder="e.g. 450000" step="0.01" min="0" required>
                    <button type="submit" class="btn">Filter Quota</button>
                </form>
            </div>

            <!-- Filter 3: Agents Meeting or Exceeding Monthly Quota -->
            <div class="filter-row">
                <form action="RentalAgentServlet" method="get">
                    <input type="hidden" name="action" value="filterMeetingQuota">
                    <strong>3. Meeting / Exceeding Quota:</strong>
                    <select name="month" required>
                        <option value="1">January</option>
                        <option value="2">February</option>
                        <option value="3">March</option>
                        <option value="4">April</option>
                        <option value="5">May</option>
                        <option value="6">June</option>
                        <option value="7">July</option>
                        <option value="8">August</option>
                        <option value="9">September</option>
                        <option value="10">October</option>
                        <option value="11">November</option>
                        <option value="12">December</option>
                    </select>
                    <input type="number" name="year" value="2026" min="2000" max="2100"
                           style="width: 100px;" required>
                    <button type="submit" class="btn">Check Quota Achievement</button>
                    <a href="RentalAgentServlet" class="btn btn-gray">Reset / Show All</a>
                </form>
            </div>
        </div>

        <!-- ============================================================== -->
        <!-- SECTION 3: AGENT RECORDS TABLE                                 -->
        <!-- ============================================================== -->
        <div class="box">
            <h2>
                Agent Records List
                <% if (filterType != null && filterValue != null) { %>
                    <span style="font-size: 14px; color: #117864;">
                        (Filtered by <%= filterType %>: <%= filterValue %>)
                    </span>
                <% } %>
            </h2>

            <table class="data-table">
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Full Name</th>
                        <th>Phone</th>
                        <th>Monthly Quota</th>
                        <th>Status</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <% if (agents != null && !agents.isEmpty()) {
                        for (RentalAgent agent : agents) {
                            boolean isActive = "Active".equalsIgnoreCase(agent.getStatus());
                    %>
                        <tr>
                            <td><%= agent.getAgent_id() %></td>
                            <td><%= agent.getFull_name() %></td>
                            <td><%= agent.getPhone() == null ? "" : agent.getPhone() %></td>
                            <td>₱<%= String.format("%,.2f", agent.getMonthly_quota()) %></td>
                            <td class="<%= isActive ? "status-active" : "status-inactive" %>">
                                <%= agent.getStatus() %>
                            </td>
                            <td>
                                <a class="btn btn-edit"
                                   href="RentalAgentServlet?action=edit&id=<%= agent.getAgent_id() %>">
                                    Edit
                                </a>

                                <form action="RentalAgentServlet" method="post" style="display:inline;">
                                    <input type="hidden" name="action" value="delete">
                                    <input type="hidden" name="agent_id" value="<%= agent.getAgent_id() %>">
                                    <button class="btn btn-delete" type="submit"
                                            onclick="return confirm('Delete this agent?');">
                                        Delete
                                    </button>
                                </form>
                            </td>
                        </tr>
                    <%  }
                       } else { %>
                        <tr>
                            <td colspan="6" style="text-align: center; padding: 15px;">
                                No rental agents found.
                            </td>
                        </tr>
                    <% } %>
                </tbody>
            </table>
        </div>

    </div>

</body>
</html>