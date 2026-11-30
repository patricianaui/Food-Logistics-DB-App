package controller;

import dao.VehicleDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;
import java.util.concurrent.ThreadLocalRandom;
import model.Vehicle;

@WebServlet("/VehicleServlet")
public class VehicleServlet extends HttpServlet {

    private VehicleDAO vehicle_dao = new VehicleDAO();

    // Handles page loads, Delete links, Edit links, and the 4 Filter forms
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
                long vehicle_id = Long.parseLong(request.getParameter("vehicle_id"));
                vehicle_dao.deleteVehicle(vehicle_id);
                response.sendRedirect("VehicleServlet?msg=deleted");
                return;
            }

            // 2. Load table rows based on the chosen view or filter
            List<Vehicle> vehicle_list;

            if (action.equals("edit")) {
                long vehicle_id = Long.parseLong(request.getParameter("vehicle_id"));
                Vehicle edit_vehicle = vehicle_dao.getVehicleById(vehicle_id);
                request.setAttribute("edit_vehicle", edit_vehicle);
                vehicle_list = vehicle_dao.getAllVehicles();

            } else if (action.equals("filter_category")) {
                String category = request.getParameter("category");
                vehicle_list = vehicle_dao.filterByCategory(category);
                request.setAttribute("active_filter", "Category: " + category);

            } else if (action.equals("filter_capacity")) {
                String min_weight_str = request.getParameter("min_weight");
                String min_volume_str = request.getParameter("min_volume");
                double min_weight = (min_weight_str != null && !min_weight_str.trim().isEmpty())
                        ? Double.parseDouble(min_weight_str) : 0;
                double min_volume = (min_volume_str != null && !min_volume_str.trim().isEmpty())
                        ? Double.parseDouble(min_volume_str) : 0;

                vehicle_list = vehicle_dao.filterByCapacity(min_weight, min_volume);
                request.setAttribute("active_filter",
                        "Min Weight: " + min_weight + " kg | Min Volume: " + min_volume + " m³");

            } else if (action.equals("filter_available")) {
                vehicle_list = vehicle_dao.getAvailableVehicles();
                request.setAttribute("active_filter", "Available Vehicles Only");

            } else if (action.equals("filter_available_rate")) {
                double max_daily_rate = Double.parseDouble(request.getParameter("max_daily_rate"));
                vehicle_list = vehicle_dao.filterAvailableByDailyRate(max_daily_rate);
                request.setAttribute("active_filter", "Available Vehicles <= ₱" + max_daily_rate + "/day");

            } else {
                // Default view: show all vehicles
                vehicle_list = vehicle_dao.getAllVehicles();
            }

            request.setAttribute("vehicle_list", vehicle_list);

            // Show a confirmation banner after Add, Update, or Delete
            String msg = request.getParameter("msg");
            if ("added".equals(msg)) {
                request.setAttribute("success_message", "New vehicle record added successfully.");
            } else if ("updated".equals(msg)) {
                request.setAttribute("success_message", "Vehicle record updated successfully.");
            } else if ("deleted".equals(msg)) {
                request.setAttribute("success_message", "Vehicle record deleted successfully.");
            }

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error_message", "Database error: " + e.getMessage());
        }

        // Send all data to the JSP page to display
        request.getRequestDispatcher("vehicle.jsp").forward(request, response);
    }

    // Handles Add and Update form submissions
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            String vehicle_id_str = request.getParameter("vehicle_id");
            String make = request.getParameter("make");
            String model = request.getParameter("model");
            String category = request.getParameter("category");
            double weight_limit = Double.parseDouble(request.getParameter("weight_limit"));
            double volume_limit = Double.parseDouble(request.getParameter("volume_limit"));
            double daily_rate = Double.parseDouble(request.getParameter("daily_rate"));
            double monthly_rate = Double.parseDouble(request.getParameter("monthly_rate"));
            String status = request.getParameter("status");

            // If vehicle_id is empty, generate a random 10-digit ID and create a new record;
            // otherwise, update the existing record
            if (vehicle_id_str == null || vehicle_id_str.trim().isEmpty()) {
                long random_vehicle_id = ThreadLocalRandom.current().nextLong(1_000_000_000L, 10_000_000_000L);
                Vehicle new_vehicle = new Vehicle(
                        random_vehicle_id, make, model, category,
                        weight_limit, volume_limit, daily_rate, monthly_rate, status
                );
                vehicle_dao.addVehicle(new_vehicle);
                response.sendRedirect("VehicleServlet?msg=added");
            } else {
                long vehicle_id = Long.parseLong(vehicle_id_str);
                Vehicle updated_vehicle = new Vehicle(
                        vehicle_id, make, model, category,
                        weight_limit, volume_limit, daily_rate, monthly_rate, status
                );
                vehicle_dao.updateVehicle(updated_vehicle);
                response.sendRedirect("VehicleServlet?msg=updated");
            }

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error_message", "Error saving vehicle record: " + e.getMessage());
            doGet(request, response);
        }
    }
}