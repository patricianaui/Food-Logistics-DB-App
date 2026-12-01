
<%@page import="java.util.List"%>
<%@page import="model.Customer"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%!
    // Helper to safely display text in HTML
    public String escapeHTML(String value) {
        if (value == null) return "";
        return value.replace("&", "&amp;")
                    .replace("<", "&lt;")
                    .replace(">", "&gt;")
                    .replace("\"", "&quot;")
                    .replace("'", "&#39;");
    }
%>

<%
    List<Customer> customer_list =
        (List<Customer>) request.getAttribute("customer_list");

    Customer edit_customer =
        (Customer) request.getAttribute("edit_customer");

    String success_message =
        (String) request.getAttribute("success_message");

    String error_message =
        (String) request.getAttribute("error_message");

    String active_filter =
        (String) request.getAttribute("active_filter");

    if (customer_list == null) {
        customer_list = new java.util.ArrayList<Customer>();
    }

    boolean is_edit = (edit_customer != null);
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <a href="index.jsp">
        Return to Main Menu
    </a>

    <title>Customer Management</title>

    <style>
        * {
            box-sizing: border-box;
        }

        body {
            font-family: Arial, Helvetica, sans-serif;
            margin: 0;
            padding: 30px;
            background: #f4f6f9;
            color: #333;
        }

        .container {
            max-width: 1400px;
            margin: auto;
        }

        h1 {
            margin-bottom: 8px;
            color: #243447;
        }

        .subtitle {
            color: #666;
            margin-bottom: 25px;
        }

        .section {
            background: white;
            padding: 24px;
            margin-bottom: 25px;
            border-radius: 10px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.07);
        }

        h2 {
            margin-top: 0;
            color: #243447;
        }

        .form-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 18px;
        }

        .field {
            display: flex;
            flex-direction: column;
        }

        label {
            font-weight: bold;
            margin-bottom: 6px;
        }

        input, select {
            padding: 10px;
            border: 1px solid #ccc;
            border-radius: 5px;
            font-size: 14px;
        }

        button, .btn {
            display: inline-block;
            padding: 10px 16px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            text-decoration: none;
            font-size: 14px;
            margin-top: 8px;
        }

        .primary {
            background: #2563eb;
            color: white;
        }

        .secondary {
            background: #6b7280;
            color: white;
        }

        .danger {
            background: #dc2626;
            color: white;
        }

        .edit {
            background: #f59e0b;
            color: white;
        }

        .success-message {
            padding: 14px;
            margin-bottom: 20px;
            background: #dcfce7;
            color: #166534;
            border-radius: 6px;
        }

        .error-message {
            padding: 14px;
            margin-bottom: 20px;
            background: #fee2e2;
            color: #991b1b;
            border-radius: 6px;
        }

        .filter-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 20px;
        }

        .filter-box {
            border: 1px solid #ddd;
            padding: 16px;
            border-radius: 8px;
        }

        .filter-box h3 {
            margin-top: 0;
            font-size: 16px;
        }

        .filter-box form {
            display: flex;
            flex-direction: column;
            gap: 10px;
        }

        .filter-box input,
        .filter-box select {
            width: 100%;
        }

        .table-wrapper {
            overflow-x: auto;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 15px;
        }

        th, td {
            padding: 12px;
            border-bottom: 1px solid #ddd;
            text-align: left;
        }

        th {
            background: #243447;
            color: white;
            white-space: nowrap;
        }

        tr:hover {
            background: #f9fafb;
        }

        .actions {
            white-space: nowrap;
        }

        .actions a {
            margin-right: 5px;
        }

        .empty {
            text-align: center;
            color: #777;
            padding: 30px;
        }

        .top-actions {
            margin-bottom: 15px;
        }

        @media(max-width: 900px) {
            .form-grid, .filter-grid {
                grid-template-columns: repeat(2, 1fr);
            }
        }

        @media(max-width: 600px) {
            body {
                padding: 15px;
            }

            .form-grid, .filter-grid {
                grid-template-columns: 1fr;
            }
        }
    </style>
</head>

<body>

<div class="container">

    <h1>Customer Management</h1>
    <p class="subtitle">
        Manage B2B customers including restaurants, groceries, and catering businesses.
    </p>

    <!-- SUCCESS MESSAGE -->
    <% if (success_message != null) { %>
        <div class="success-message">
            <%= escapeHTML(success_message) %>
        </div>
    <% } %>

    <!-- ERROR MESSAGE -->
    <% if (error_message != null) { %>
        <div class="error-message">
            <%= escapeHTML(error_message) %>
        </div>
    <% } %>

    <!-- ====================================================== -->
    <!-- CUSTOMER FORM                                          -->
    <!-- ====================================================== -->

    <div class="section">

        <h2>
            <%= is_edit ? "Edit Customer" : "Add New Customer" %>
        </h2>

        <form action="CustomerServlet" method="POST">

            <input type="hidden"
                   name="customer_id"
                   value="<%= is_edit ? edit_customer.get_customer_id() : "" %>">

            <div class="form-grid">

                <div class="field">
                    <label>Business Name</label>
                    <input type="text"
                           name="business_name"
                           required
                           maxlength="150"
                           value="<%= is_edit ? escapeHTML(edit_customer.get_business_name()) : "" %>">
                </div>

                <div class="field">
                    <label>Company Type</label>

                    <select name="company_type" required>
                        <option value="">-- Select Company Type --</option>

                        <option value="Restaurant"
                            <%= is_edit && "Restaurant".equals(edit_customer.get_company_type()) ? "selected" : "" %>>
                            Restaurant
                        </option>

                        <option value="Grocery"
                            <%= is_edit && "Grocery".equals(edit_customer.get_company_type()) ? "selected" : "" %>>
                            Grocery
                        </option>

                        <option value="Catering"
                            <%= is_edit && "Catering".equals(edit_customer.get_company_type()) ? "selected" : "" %>>
                            Catering
                        </option>

                        <option value="Other"
                            <%= is_edit && "Other".equals(edit_customer.get_company_type()) ? "selected" : "" %>>
                            Other
                        </option>
                    </select>
                </div>

                <div class="field">
                    <label>Representative First Name</label>
                    <input type="text"
                           name="representative_first_name"
                           required
                           maxlength="100"
                           value="<%= is_edit ? escapeHTML(edit_customer.get_representative_first_name()) : "" %>">
                </div>

                <div class="field">
                    <label>Representative Last Name</label>
                    <input type="text"
                           name="representative_last_name"
                           required
                           maxlength="100"
                           value="<%= is_edit ? escapeHTML(edit_customer.get_representative_last_name()) : "" %>">
                </div>

                <div class="field">
                    <label>Representative Contact Number</label>
                    <input type="tel"
                           name="representative_contact_no"
                           required
                           maxlength="30"
                           value="<%= is_edit ? escapeHTML(edit_customer.get_representative_contact_no()) : "" %>">
                </div>

                <div class="field">
                    <label>Registration Date</label>
                    <input type="date"
                           name="registration_date"
                           required
                           value="<%= is_edit ? escapeHTML(edit_customer.get_registration_date()) : "" %>">
                </div>

            </div>

            <br>

            <button type="submit" class="primary">
                <%= is_edit ? "Update Customer" : "Add Customer" %>
            </button>

            <% if (is_edit) { %>
                <a href="CustomerServlet" class="btn secondary">
                    Cancel Edit
                </a>
            <% } %>

        </form>
    </div>

    <!-- ====================================================== -->
    <!-- FILTER SECTION                                         -->
    <!-- ====================================================== -->

    <div class="section">

        <h2>Search and Filter Customers</h2>

        <div class="filter-grid">

            <!-- Filter 1: Registration Month and Year -->
            <div class="filter-box">
                <h3>Registration Month/Year</h3>

                <form action="CustomerServlet" method="GET">
                    <input type="hidden"
                           name="action"
                           value="filter_registration_date">

                    <label>Month</label>
                    <select name="month" required>
                        <option value="">-- Select Month --</option>

                        <% for (int m = 1; m <= 12; m++) { %>
                            <option value="<%= m %>">
                                <%= java.time.Month.of(m).name() %>
                            </option>
                        <% } %>
                    </select>

                    <label>Year</label>
                    <input type="number"
                           name="year"
                           min="2000"
                           max="2100"
                           required
                           placeholder="e.g. 2026">

                    <button type="submit" class="primary">
                        Filter
                    </button>
                </form>
            </div>

            <!-- Filter 2: Representative Name -->
            <div class="filter-box">
                <h3>Representative Name</h3>

                <form action="CustomerServlet" method="GET">
                    <input type="hidden"
                           name="action"
                           value="filter_representative_name">

                    <input type="text"
                           name="name"
                           required
                           placeholder="First or last name">

                    <button type="submit" class="primary">
                        Search Name
                    </button>
                </form>
            </div>

            <!-- Filter 3: Customer ID -->
            <div class="filter-box">
                <h3>Customer ID</h3>

                <form action="CustomerServlet" method="GET">
                    <input type="hidden"
                           name="action"
                           value="filter_customer_id">

                    <input type="number"
                           name="customer_id"
                           min="1"
                           required
                           placeholder="Enter customer ID">

                    <button type="submit" class="primary">
                        Search ID
                    </button>
                </form>
            </div>

            <!-- Filter 4: Company Type -->
            <div class="filter-box">
                <h3>Company Type</h3>

                <form action="CustomerServlet" method="GET">
                    <input type="hidden"
                           name="action"
                           value="filter_company_type">

                    <select name="company_type" required>
                        <option value="">-- Select Type --</option>
                        <option value="Restaurant">Restaurant</option>
                        <option value="Grocery">Grocery</option>
                        <option value="Catering">Catering</option>
                        <option value="Other">Other</option>
                    </select>

                    <button type="submit" class="primary">
                        Filter Type
                    </button>
                </form>
            </div>

            <!-- Filter 5: Contact Number -->
            <div class="filter-box">
                <h3>Representative Contact Number</h3>

                <form action="CustomerServlet" method="GET">
                    <input type="hidden"
                           name="action"
                           value="filter_contact_number">

                    <input type="text"
                           name="contact_number"
                           required
                           placeholder="Enter contact number">

                    <button type="submit" class="primary">
                        Search Contact
                    </button>
                </form>
            </div>

        </div>

        <br>

        <a href="CustomerServlet" class="btn secondary">
            Reset Filters / Show All
        </a>

    </div>

    <!-- ====================================================== -->
    <!-- CUSTOMER TABLE                                         -->
    <!-- ====================================================== -->

    <div class="section">

        <h2>Customer Records</h2>

        <% if (active_filter != null) { %>
            <p>
                <strong>Active Filter:</strong>
                <%= escapeHTML(active_filter) %>
            </p>
        <% } %>

        <p>
            <strong>Total Records Displayed:</strong>
            <%= customer_list.size() %>
        </p>

        <div class="table-wrapper">

            <table>

                <thead>
                    <tr>
                        <th>Customer ID</th>
                        <th>Business Name</th>
                        <th>Company Type</th>
                        <th>Representative First Name</th>
                        <th>Representative Last Name</th>
                        <th>Contact Number</th>
                        <th>Registration Date</th>
                        <th>Actions</th>
                    </tr>
                </thead>

                <tbody>

                    <% if (customer_list.isEmpty()) { %>

                        <tr>
                            <td colspan="8" class="empty">
                                No customer records found.
                            </td>
                        </tr>

                    <% } else { %>

                        <% for (Customer c : customer_list) { %>

                            <tr>
                                <td><%= c.get_customer_id() %></td>

                                <td>
                                    <%= escapeHTML(c.get_business_name()) %>
                                </td>

                                <td>
                                    <%= escapeHTML(c.get_company_type()) %>
                                </td>

                                <td>
                                    <%= escapeHTML(c.get_representative_first_name()) %>
                                </td>

                                <td>
                                    <%= escapeHTML(c.get_representative_last_name()) %>
                                </td>

                                <td>
                                    <%= escapeHTML(c.get_representative_contact_no()) %>
                                </td>

                                <td>
                                    <%= escapeHTML(c.get_registration_date()) %>
                                </td>

                                <td class="actions">

                                    <a class="btn edit"
                                       href="CustomerServlet?action=edit&customer_id=<%= c.get_customer_id() %>">
                                        Edit
                                    </a>

                                    <a class="btn danger"
                                       href="CustomerServlet?action=delete&customer_id=<%= c.get_customer_id() %>"
                                       onclick="return confirm('Are you sure you want to delete this customer?');">
                                        Delete
                                    </a>

                                </td>
                            </tr>

                        <% } %>

                    <% } %>

                </tbody>

            </table>

        </div>

    </div>

</div>

</body>
</html>
