<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List, model.RentalAgent" %>

<!DOCTYPE html>
<html>
<head>
    <title>Rental Agents Management</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 30px;
            background: #f4f6f8;
        }

        h1, h2 {
            color: #333;
        }

        form {
            margin-bottom: 20px;
        }

        .container {
            background: white;
            padding: 20px;
            border-radius: 8px;
        }

        input, select, button {
            padding: 8px;
            margin: 5px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 15px;
        }

        th, td {
            padding: 10px;
            border: 1px solid #ddd;
            text-align: left;
        }

        th {
            background: #343a40;
            color: white;
        }

        .delete-btn {
            background: #dc3545;
            color: white;
            border: none;
            cursor: pointer;
        }

        .edit-btn {
            background: #0d6efd;
            color: white;
            text-decoration: none;
            padding: 7px;
            border-radius: 4px;
        }
    </style>
</head>
<body>

<div class="container">
    <h1>Rental Agents Management</h1>

    <h2>Add Rental Agent</h2>

    <form action="RentalAgentServlet" method="post">
        <input type="hidden" name="action" value="add">

        <input type="text" name="full_name"
               placeholder="Full Name" required>

        <input type="text" name="phone"
               placeholder="Phone Number">

        <input type="number" name="monthly_quota"
               placeholder="Monthly Quota"
               step="0.01" min="0" required>

        <select name="status" required>
            <option value="Active">Active</option>
            <option value="Inactive">Inactive</option>
        </select>

        <button type="submit">Add Agent</button>
    </form>

    <hr>

<h2>Filter Rental Agents</h2>

<!-- Filter by Status -->
<form action="RentalAgentServlet" method="get">
    <input type="hidden" name="action" value="filterStatus">

    <label>Status:</label>
    <select name="status">
        <option value="Active">Active</option>
        <option value="Inactive">Inactive</option>
    </select>

    <button type="submit">Filter Status</button>
</form>

<!-- Filter by Monthly Quota -->
<form action="RentalAgentServlet" method="get">
    <input type="hidden" name="action" value="filterQuota">

    <label>Minimum Monthly Quota:</label>
    <input type="number" name="quota"
           step="0.01" min="0" required>

    <button type="submit">Filter Quota</button>
</form>

<a href="RentalAgentServlet">Show All Agents</a>

<hr>

<h2>Agents Meeting or Exceeding Monthly Quota</h2>

<form action="RentalAgentServlet" method="get">
    <input type="hidden" name="action" value="filterMeetingQuota">

    <label>Month:</label>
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

    <label>Year:</label>
    <input type="number" name="year"
           value="2026" min="2000" max="2100" required>

    <button type="submit">Check Quota Achievement</button>
</form>

<h2>Agent Records</h2>

    <table>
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
            <%
                List<RentalAgent> agents =
                    (List<RentalAgent>) request.getAttribute("agents");

                if (agents != null && !agents.isEmpty()) {
                    for (RentalAgent agent : agents) {
            %>
            <tr>
                <td><%= agent.getAgent_id() %></td>
                <td><%= agent.getFull_name() %></td>
                <td><%= agent.getPhone() == null ? "" : agent.getPhone() %></td>
                <td>₱<%= String.format("%,.2f", agent.getMonthly_quota()) %></td>
                <td><%= agent.getStatus() %></td>
                <td>
                    <a class="edit-btn"
                       href="RentalAgentServlet?action=edit&id=<%= agent.getAgent_id() %>">
                        Edit
                    </a>

                    <form action="RentalAgentServlet" method="post"
                          style="display:inline;">
                        <input type="hidden" name="action" value="delete">
                        <input type="hidden" name="agent_id"
                               value="<%= agent.getAgent_id() %>">

                        <button class="delete-btn" type="submit"
                                onclick="return confirm('Delete this agent?');">
                            Delete
                        </button>
                    </form>
                </td>
            </tr>
            <%
                    }
                } else {
            %>
            <tr>
                <td colspan="6">No rental agents found.</td>
            </tr>
            <%
                }
            %>
        </tbody>
    </table>
</div>

</body>
</html>
