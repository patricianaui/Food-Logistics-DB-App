package controller;

import dao.RentalRecordDAO;
import java.io.IOException;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.RentalRecord;

// NOTE FOR PROJECT LEAD: If your NetBeans / Tomcat uses Jakarta EE (Tomcat 10+),
// change "javax.servlet.*" above to "jakarta.servlet.*".
@WebServlet("/RentalRecordServlet")
public class RentalRecordServlet extends HttpServlet {

    private RentalRecordDAO rentalDAO = new RentalRecordDAO();

    // Handles page loads, Delete links, Edit links, and the 3 Filter forms
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");
        if (action == null) {
            action = "list";
        }

        try {
            // 1. Handle Delete action first, then redirect back to clean list
            if (action.equals("delete")) {
                long rentalId = Long.parseLong(request.getParameter("rentalId"));
                rentalDAO.deleteRentalRecord(rentalId);
                response.sendRedirect("RentalRecordServlet?msg=deleted");
                return;
            }

            // 2. Load dropdown lists so Customer, Vehicle, and Agent menus always work
            request.setAttribute("customerOptions", rentalDAO.getCustomerOptions());
            request.setAttribute("vehicleOptions", rentalDAO.getVehicleOptions());
            request.setAttribute("agentOptions", rentalDAO.getAgentOptions());

            // 3. Load table rows based on the chosen view or filter
            List<RentalRecord> rentalList;

            if (action.equals("edit")) {
                long rentalId = Long.parseLong(request.getParameter("rentalId"));
                RentalRecord editRecord = rentalDAO.getRentalRecordById(rentalId);
                request.setAttribute("editRecord", editRecord);
                rentalList = rentalDAO.getAllRentalRecords();

            } else if (action.equals("filterDuration")) {
                int durationDays = Integer.parseInt(request.getParameter("durationDays"));
                rentalList = rentalDAO.filterByLeaseDuration(durationDays);
                request.setAttribute("activeFilter", "Lease Duration: " + durationDays + " days");

            } else if (action.equals("filterCustomer")) {
                long customerId = Long.parseLong(request.getParameter("customerId"));
                rentalList = rentalDAO.filterByCustomerId(customerId);
                request.setAttribute("activeFilter", "Customer ID: " + customerId);

            } else if (action.equals("filterRate")) {
                String rateType = request.getParameter("rateType");
                String maxRateStr = request.getParameter("maxRate");
                double maxRate = 0;
                if (maxRateStr != null && !maxRateStr.trim().isEmpty()) {
                    maxRate = Double.parseDouble(maxRateStr);
                }
                rentalList = rentalDAO.filterByRate(rateType, maxRate);
                request.setAttribute("activeFilter", "Rate Filter (" + rateType + ")");

            } else {
                // Default view: show all rental records
                rentalList = rentalDAO.getAllRentalRecords();
            }

            request.setAttribute("rentalList", rentalList);

            // Show a confirmation banner after Add, Update, or Delete
            String msg = request.getParameter("msg");
            if ("added".equals(msg)) {
                request.setAttribute("successMessage", "New rental record added successfully.");
            } else if ("updated".equals(msg)) {
                request.setAttribute("successMessage", "Rental record updated successfully.");
            } else if ("deleted".equals(msg)) {
                request.setAttribute("successMessage", "Rental record deleted successfully.");
            }

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("errorMessage", "Database error: " + e.getMessage());
        }

        // Send all data to the JSP page to display
        request.getRequestDispatcher("rental_records.jsp").forward(request, response);
    }

    // Handles Add and Update form submissions
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            String rentalIdStr = request.getParameter("rentalId");
            long customerId = Long.parseLong(request.getParameter("customerId"));
            long vehicleId = Long.parseLong(request.getParameter("vehicleId"));
            long agentId = Long.parseLong(request.getParameter("agentId"));
            String leaseStartDate = request.getParameter("leaseStartDate");
            String leaseEndDate = request.getParameter("leaseEndDate");
            String rateType = request.getParameter("rateType");
            double agreedRate = Double.parseDouble(request.getParameter("agreedRate"));
            double totalContractValue = Double.parseDouble(request.getParameter("totalContractValue"));

            // If rentalId is empty, create a new record; otherwise, update the existing one
            if (rentalIdStr == null || rentalIdStr.trim().isEmpty()) {
                RentalRecord newRecord = new RentalRecord(
                        customerId, vehicleId, agentId,
                        leaseStartDate, leaseEndDate,
                        rateType, agreedRate, totalContractValue
                );
                rentalDAO.addRentalRecord(newRecord);
                response.sendRedirect("RentalRecordServlet?msg=added");
            } else {
                long rentalId = Long.parseLong(rentalIdStr);
                RentalRecord updatedRecord = new RentalRecord(
                        rentalId, customerId, vehicleId, agentId,
                        leaseStartDate, leaseEndDate,
                        rateType, agreedRate, totalContractValue
                );
                rentalDAO.updateRentalRecord(updatedRecord);
                response.sendRedirect("RentalRecordServlet?msg=updated");
            }

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("errorMessage", "Error saving rental record: " + e.getMessage());
            doGet(request, response);
        }
    }
}