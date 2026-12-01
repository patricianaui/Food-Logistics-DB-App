<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List, model.Customer" %>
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
    List<Customer> customer_list = (List<Customer>) request.getAttribute("customer_list");
    Customer edit_customer = (Customer) request.getAttribute("edit_customer");
    String success_message = (String) request.getAttribute("success_message");
    String error_message = (String) request.getAttribute("error_message");
    String active_filter = (String) request.getAttribute("active_filter");

    if (customer_list == null) {
        customer_list = new java.util.ArrayList<Customer>();
    }

    boolean is_edit = (edit_customer != null);
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Customer Records Management - CCINFOM</title>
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
        input[type="text"], input[type="tel"], input[type="number"], input[type="date"], select {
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
            min-width: 220px;
        }
        .table-wrapper {
            overflow-x: auto;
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
            white-space: nowrap;
        }
        table.data-table tr:nth-child(even) {
            background-color: #f9f9f9;
        }
        .actions {
            white-space: nowrap;
        }
    </style>
</head>
<body>

    <div class="header">
        <h1>Customer Records Management</h1>
        <a href="index.jsp">&larr; Back to Main Menu</a>
    </div>

    <div class="container">

        <!-- Status Messages -->
        <% if (success_message != null) { %>
            <div class="alert-success"><%= escapeHTML(success_message) %></div>
        <% } %>
        <% if (error_message != null) { %>
            <div class="alert-error"><%= escapeHTML(error_message) %></div>
        <% } %>

        <!-- ============================================================== -->
        <!-- SECTION 1: ADD / EDIT CUSTOMER FORM                            -->
        <!-- ============================================================== -->
        <div class="box">
            <h2><%= is_edit ? "Edit Customer #" + edit_customer.get_customer_id() : "Add New Customer" %></h2>

            <form action="CustomerServlet" method="POST">
                <input type="hidden" name="customer_id"
                       value="<%= is_edit ? edit_customer.get_customer_id() : "" %>">

                <table class="form-table">
                    <tr>
                        <td><strong>Business Name:</strong></td>
                        <td>
                            <input type="text" name="business_name" required maxlength="150"
                                   placeholder="e.g. Bella Italia Restaurant"
                                   value="<%= is_edit ? escapeHTML(edit_customer.get_business_name()) : "" %>">
                        </td>

                        <td><strong>Company Type:</strong></td>
                        <td>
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
                        </td>
                    </tr>

                    <tr>
                        <td><strong>Representative First Name:</strong></td>
                        <td>
                            <input type="text" name="representative_first_name" required maxlength="100"
                                   placeholder="e.g. Marco"
                                   value="<%= is_edit ? escapeHTML(edit_customer.get_representative_first_name()) : "" %>">
                        </td>

                        <td><strong>Representative Last Name:</strong></td>
                        <td>
                            <input type="text" name="representative_last_name" required maxlength="100"
                                   placeholder="e.g. Santos"
                                   value="<%= is_edit ? escapeHTML(edit_customer.get_representative_last_name()) : "" %>">
                        </td>
                    </tr>

                    <tr>
                        <td><strong>Representative Contact No.:</strong></td>
                        <td>
                            <input type="tel" name="representative_contact_no" required maxlength="30"
                                   placeholder="e.g. 09171234567"
                                   value="<%= is_edit ? escapeHTML(edit_customer.get_representative_contact_no()) : "" %>">
                        </td>

                        <td><strong>Registration Date:</strong></td>
                        <td>
                            <input type="date" name="registration_date" required
                                   value="<%= is_edit ? escapeHTML(edit_customer.get_registration_date()) : "" %>">
                        </td>
                    </tr>

                    <tr>
                        <td colspan="4">
                            <button type="submit" class="btn">
                                <%= is_edit ? "Update Customer" : "Save Customer" %>
                            </button>
                            <% if (is_edit) { %>
                                <a href="CustomerServlet" class="btn btn-gray">Cancel Edit</a>
                            <% } %>
                        </td>
                    </tr>
                </table>
            </form>
        </div>

        <!-- ============================================================== -->
        <!-- SECTION 2: FIVE REQUIRED FILTER VIEWS                          -->
        <!-- ============================================================== -->
        <div class="box">
            <h2>Search and Filter Customers</h2>

            <!-- Filter 1: Registration Month and Year -->
            <div class="filter-row">
                <form action="CustomerServlet" method="GET">
                    <input type="hidden" name="action" value="filter_registration_date">
                    <strong>1. By Registration Date:</strong>
                    <select name="month" required>
                        <option value="">-- Select Month --</option>
                        <% for (int m = 1; m <= 12; m++) { %>
                            <option value="<%= m %>"><%= java.time.Month.of(m).name() %></option>
                        <% } %>
                    </select>
                    <input type="number" name="year" min="2000" max="2100" required
                           placeholder="Year (e.g. 2026)" style="width: 150px;">
                    <button type="submit" class="btn">Filter Date</button>
                </form>
            </div>

            <!-- Filter 2: Representative Name -->
            <div class="filter-row">
                <form action="CustomerServlet" method="GET">
                    <input type="hidden" name="action" value="filter_representative_name">
                    <strong>2. By Representative Name:</strong>
                    <input type="text" name="name" required placeholder="First or last name">
                    <button type="submit" class="btn">Search Name</button>
                </form>
            </div>

            <!-- Filter 3: Customer ID -->
            <div class="filter-row">
                <form action="CustomerServlet" method="GET">
                    <input type="hidden" name="action" value="filter_customer_id">
                    <strong>3. By Customer ID:</strong>
                    <input type="number" name="customer_id" min="1" required placeholder="Enter customer ID">
                    <button type="submit" class="btn">Search ID</button>
                </form>
            </div>

            <!-- Filter 4: Company Type -->
            <div class="filter-row">
                <form action="CustomerServlet" method="GET">
                    <input type="hidden" name="action" value="filter_company_type">
                    <strong>4. By Company Type:</strong>
                    <select name="company_type" required>
                        <option value="">-- Select Type --</option>
                        <option value="Restaurant">Restaurant</option>
                        <option value="Grocery">Grocery</option>
                        <option value="Catering">Catering</option>
                        <option value="Other">Other</option>
                    </select>
                    <button type="submit" class="btn">Filter Type</button>
                </form>
            </div>

            <!-- Filter 5: Contact Number -->
            <div class="filter-row">
                <form action="CustomerServlet" method="GET">
                    <input type="hidden" name="action" value="filter_contact_number">
                    <strong>5. By Contact Number:</strong>
                    <input type="text" name="contact_number" required placeholder="Enter contact number">
                    <button type="submit" class="btn">Search Contact</button>
                    <a href="CustomerServlet" class="btn btn-gray">Reset / Show All</a>
                </form>
            </div>
        </div>

        <!-- ============================================================== -->
        <!-- SECTION 3: CUSTOMER RECORDS TABLE                              -->
        <!-- ============================================================== -->
        <div class="box">
            <h2>
                Customer Records List
                <span style="font-size: 14px; font-weight: normal; color: #555;">
                    (<%= customer_list.size() %> records)
                </span>
                <% if (active_filter != null) { %>
                    <span style="font-size: 14px; color: #117864;">
                        &mdash; Filtered by <%= escapeHTML(active_filter) %>
                    </span>
                <% } %>
            </h2>

            <div class="table-wrapper">
                <table class="data-table">
                    <thead>
                        <tr>
                            <th>Customer ID</th>
                            <th>Business Name</th>
                            <th>Company Type</th>
                            <th>Rep. First Name</th>
                            <th>Rep. Last Name</th>
                            <th>Contact Number</th>
                            <th>Registration Date</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% if (customer_list.isEmpty()) { %>
                            <tr>
                                <td colspan="8" style="text-align: center; padding: 15px;">
                                    No customer records found. (Make sure you open this page through <strong>CustomerServlet</strong>.)
                                </td>
                            </tr>
                        <% } else { %>
                            <% for (Customer c : customer_list) { %>
                                <tr>
                                    <td><%= c.get_customer_id() %></td>
                                    <td><%= escapeHTML(c.get_business_name()) %></td>
                                    <td><%= escapeHTML(c.get_company_type()) %></td>
                                    <td><%= escapeHTML(c.get_representative_first_name()) %></td>
                                    <td><%= escapeHTML(c.get_representative_last_name()) %></td>
                                    <td><%= escapeHTML(c.get_representative_contact_no()) %></td>
                                    <td><%= escapeHTML(c.get_registration_date()) %></td>
                                    <td class="actions">
                                        <a class="btn btn-edit"
                                           href="CustomerServlet?action=edit&customer_id=<%= c.get_customer_id() %>">
                                            Edit
                                        </a>
                                        <a class="btn btn-delete"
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