package controller;

import dao.RentalRecordDAO;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.RentalRecord;
import util.DBConnection;

// NOTE (delete before submit): If your NetBeans / Tomcat uses Jakarta EE (Tomcat 10+),
// change "javax.servlet.*" above to "jakarta.servlet.*".
@WebServlet("/LeaseReportServlet")
public class LeaseReportServlet extends HttpServlet {

    private RentalRecordDAO rentalDAO = new RentalRecordDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            // 1. Get all rental lease records (reuses your existing DAO method)
            List<RentalRecord> leaseList = rentalDAO.getAllRentalRecords();

            // Calculate summary totals for the lease report
            int totalLeases = leaseList.size();
            double grandTotalRevenue = 0;
            int totalDurationDays = 0;

            for (RentalRecord r : leaseList) {
                grandTotalRevenue += r.getTotalContractValue();
                totalDurationDays += r.getLeaseDuration();
            }

            double averageDuration = 0;
            if (totalLeases > 0) {
                averageDuration = (double) totalDurationDays / totalLeases;
            }

            // 2. Get the complete vehicle fleet manifest
            // NOTE: Make sure these column names match Pat's vehicles table
            List<String[]> vehicleManifest = new ArrayList<>();
            int availableVehicles = 0;

            String sql = "SELECT vehicle_id, make, category, daily_rate, monthly_rate, status " +
                         "FROM vehicles ORDER BY vehicle_id ASC";

            try (Connection conn = DBConnection.getConnection();
                 PreparedStatement ps = conn.prepareStatement(sql);
                 ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {
                    String status = rs.getString("status");
                    if (status != null && status.equalsIgnoreCase("AVAILABLE")) {
                        availableVehicles++;
                    }

                    vehicleManifest.add(new String[]{
                        String.valueOf(rs.getLong("vehicle_id")),
                        rs.getString("make"),
                        rs.getString("category"),
                        String.format("%.2f", rs.getDouble("daily_rate")),
                        String.format("%.2f", rs.getDouble("monthly_rate")),
                        status != null ? status : "UNKNOWN"
                    });
                }
            }

            // 3. Send both report tables and summary numbers to lease_report.jsp
            request.setAttribute("leaseList", leaseList);
            request.setAttribute("totalLeases", totalLeases);
            request.setAttribute("grandTotalRevenue", grandTotalRevenue);
            request.setAttribute("averageDuration", averageDuration);

            request.setAttribute("vehicleManifest", vehicleManifest);
            request.setAttribute("totalVehicles", vehicleManifest.size());
            request.setAttribute("availableVehicles", availableVehicles);

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("errorMessage", "Error generating report: " + e.getMessage());
        }

        request.getRequestDispatcher("lease_report.jsp").forward(request, response);
    }
}