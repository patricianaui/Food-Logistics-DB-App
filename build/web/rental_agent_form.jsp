<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="model.RentalAgent" %>

<%
    RentalAgent agent = (RentalAgent) request.getAttribute("agent");

    if (agent == null) {
        response.sendRedirect("RentalAgentServlet");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Edit Rental Agent</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 30px;
            background: #f4f6f8;
        }

        .container {
            background: white;
            padding: 25px;
            max-width: 500px;
            border-radius: 8px;
        }

        input, select, button {
            width: 100%;
            padding: 10px;
            margin: 8px 0;
            box-sizing: border-box;
        }

        button {
            background: #0d6efd;
            color: white;
            border: none;
            cursor: pointer;
        }

        .back {
            display: inline-block;
            margin-top: 10px;
            text-decoration: none;
        }
    </style>
</head>
<body>

<div class="container">
    <h1>Edit Rental Agent</h1>

    <form action="RentalAgentServlet" method="post">
        <input type="hidden" name="action" value="update">

        <input type="hidden" name="agent_id"
               value="<%= agent.getAgent_id() %>">

        <label>Full Name</label>
        <input type="text" name="full_name"
               value="<%= agent.getFull_name() %>" required>

        <label>Phone</label>
        <input type="text" name="phone"
               value="<%= agent.getPhone() == null ? "" : agent.getPhone() %>">

        <label>Monthly Quota</label>
        <input type="number" name="monthly_quota"
               value="<%= agent.getMonthly_quota() %>"
               step="0.01" min="0" required>

        <label>Status</label>
        <select name="status" required>
            <option value="Active"
                <%= "Active".equals(agent.getStatus()) ? "selected" : "" %>>
                Active
            </option>

            <option value="Inactive"
                <%= "Inactive".equals(agent.getStatus()) ? "selected" : "" %>>
                Inactive
            </option>
        </select>

        <button type="submit">Save Changes</button>
    </form>

    <a class="back" href="RentalAgentServlet">Back to Agent List</a>
</div>

</body>
</html>
