<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>CCINFOM Food Logistics Vehicle Rental System</title>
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
            padding: 20px;
            text-align: center;
        }
        .container {
            width: 85%;
            max-width: 900px;
            margin: 30px auto;
        }
        h2 {
            color: #1b4f72;
            border-bottom: 2px solid #ccc;
            padding-bottom: 5px;
            margin-top: 30px;
        }
        .menu-box {
            background: white;
            border: 1px solid #ddd;
            border-radius: 6px;
            padding: 15px 20px;
            margin-bottom: 15px;
        }
        .menu-box h3 {
            margin: 0 0 8px 0;
        }
        .menu-box p {
            margin: 0 0 12px 0;
            font-size: 14px;
            color: #555;
        }
        .btn {
            display: inline-block;
            padding: 8px 14px;
            background-color: #2874a6;
            color: white;
            text-decoration: none;
            border-radius: 4px;
            font-size: 14px;
        }
        .btn:hover {
            background-color: #1b4f72;
        }
        .btn-report {
            background-color: #117864;
        }
        .btn-report:hover {
            background-color: #0e6251;
        }
    </style>
</head>
<body>

    <div class="header">
        <h1>B2B Food Logistics Vehicle Rental System</h1>
        <p>Main Menu</p>
    </div>

    <div class="container">

        <h2>Records Management Modules</h2>

        <div class="menu-box">
            <h3>Vehicle Records (Patricia Naui)</h3>
            <p>Manage refrigerated vans and trucks, load limits, rental rates, and availability.</p>
            <a href="VehicleServlet" class="btn">Open Vehicle Module</a>
        </div>

        <div class="menu-box">
            <h3>Customer Records (AJ Baking)</h3>
            <p>Manage B2B restaurant and grocery clients and company representatives.</p>
            <a href="CustomerServlet" class="btn">Open Customer Module</a>
        </div>

        <div class="menu-box">
            <h3>Rental Agent Records (No Member Yet)</h3>
            <p>Manage rental consultants, monthly quotas, and agent statuses.</p>
            <a href="AgentServlet" class="btn">Open Agent Module</a>
        </div>

        <div class="menu-box">
            <h3>Rental Records (CJ Tan)</h3>
            <p>Create and manage rental transactions and filter by duration, customer, or rate.</p>
            <a href="RentalRecordServlet" class="btn">Open Rental Module</a>
        </div>

        <h2>Reports</h2>

        <div class="menu-box">
            <h3>Long-Term Fleet Lease &amp; MRR Report (Patricia Naui)</h3>
            <p>View active leases by vehicle category, average duration, and monthly recurring revenue.</p>
            <a href="FleetReportServlet" class="btn btn-report">View Report</a>
        </div>

        <div class="menu-box">
            <h3>Monthly Customer Rental &amp; Revenue Report (AJ Baking)</h3>
            <p>View monthly rental totals and revenue grouped by business name and company type.</p>
            <a href="CustomerRevenueReportServlet" class="btn btn-report">View Report</a>
        </div>

        <div class="menu-box">
            <h3>Annual Rental Agent Performance Report (No Member Yet)</h3>
            <p>View annual rentals handled, revenue generated, and monthly quota achievement.</p>
            <a href="AgentPerformanceReportServlet" class="btn btn-report">View Report</a>
        </div>

        <div class="menu-box">
            <h3>Rental Lease &amp; Vehicle Record Report (CJ Tan)</h3>
            <p>View detailed lease logs alongside the complete vehicle fleet manifest.</p>
            <a href="LeaseReportServlet" class="btn btn-report">View Report</a>
        </div>

    </div>

</body>
</html>