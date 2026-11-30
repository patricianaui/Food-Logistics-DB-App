package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;
import util.DBConnection;

@WebServlet("/FleetReportServlet")
public class FleetReportServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String start_date = request.getParameter("start_date");
        String end_date = request.getParameter("end_date");

        boolean has_period = (start_date != null && !start_date.trim().isEmpty()
                && end_date != null && !end_date.trim().isEmpty());

        List<String[]> category_summary_list = new ArrayList<>();
        List<String[]> active_lease_list = new ArrayList<>();

        int total_active_leases = 0;
        double weighted_duration_sum = 0.0;
        double total_mrr = 0.0;

        try (Connection conn = DBConnection.getConnection()) {

            // ------------------------------------------------------------------
            // QUERY 1: Aggregate metrics per vehicle category
            // Overlap condition for active leases in [start_date, end_date]:
            // lease_start_date <= end_date AND lease_end_date >= start_date
            // ------------------------------------------------------------------
            StringBuilder summary_sql = new StringBuilder();
            summary_sql.append("SELECT v.category, ")
                       .append("COUNT(r.rental_id) AS active_leases, ")
                       .append("AVG(GREATEST(1, DATEDIFF(r.lease_end_date, r.lease_start_date))) AS avg_duration_days, ")
                       .append("AVG(CASE WHEN r.rate_type = 'MONTHLY' THEN r.agreed_rate ELSE r.agreed_rate * 30 END) AS avg_monthly_rate, ")
                       .append("SUM(CASE WHEN r.rate_type = 'MONTHLY' THEN r.agreed_rate ELSE r.agreed_rate * 30 END) AS category_mrr ")
                       .append("FROM vehicles v ")
                       .append("INNER JOIN rental_records r ON v.vehicle_id = r.vehicle_id ");

            if (has_period) {
                summary_sql.append("WHERE r.lease_start_date <= ? AND r.lease_end_date >= ? ");
            }

            summary_sql.append("GROUP BY v.category ")
                       .append("ORDER BY category_mrr DESC");

            try (PreparedStatement ps = conn.prepareStatement(summary_sql.toString())) {
                if (has_period) {
                    ps.setString(1, end_date.trim());
                    ps.setString(2, start_date.trim());
                }

                try (ResultSet rs = ps.executeQuery()) {
                    while (rs.next()) {
                        String category = rs.getString("category");
                        int active_leases = rs.getInt("active_leases");
                        double avg_duration_days = rs.getDouble("avg_duration_days");
                        double avg_monthly_rate = rs.getDouble("avg_monthly_rate");
                        double category_mrr = rs.getDouble("category_mrr");

                        total_active_leases += active_leases;
                        weighted_duration_sum += (avg_duration_days * active_leases);
                        total_mrr += category_mrr;

                        category_summary_list.add(new String[]{
                            category != null ? category : "UNCATEGORIZED",
                            String.valueOf(active_leases),
                            String.format("%.1f", avg_duration_days),
                            String.format("%,.2f", avg_monthly_rate),
                            String.format("%,.2f", category_mrr)
                        });
                    }
                }
            }

            // ------------------------------------------------------------------
            // QUERY 2: Detailed list of active leases included in the report
            // ------------------------------------------------------------------
            StringBuilder detail_sql = new StringBuilder();
            detail_sql.append("SELECT r.rental_id, v.vehicle_id, v.make, v.model, v.category, ")
                      .append("r.lease_start_date, r.lease_end_date, ")
                      .append("GREATEST(1, DATEDIFF(r.lease_end_date, r.lease_start_date)) AS duration_days, ")
                      .append("r.rate_type, r.agreed_rate, ")
                      .append("CASE WHEN r.rate_type = 'MONTHLY' THEN r.agreed_rate ELSE r.agreed_rate * 30 END AS monthly_mrr ")
                      .append("FROM vehicles v ")
                      .append("INNER JOIN rental_records r ON v.vehicle_id = r.vehicle_id ");

            if (has_period) {
                detail_sql.append("WHERE r.lease_start_date <= ? AND r.lease_end_date >= ? ");
            }

            detail_sql.append("ORDER BY v.category ASC, r.lease_start_date DESC");

            try (PreparedStatement ps = conn.prepareStatement(detail_sql.toString())) {
                if (has_period) {
                    ps.setString(1, end_date.trim());
                    ps.setString(2, start_date.trim());
                }

                try (ResultSet rs = ps.executeQuery()) {
                    while (rs.next()) {
                        active_lease_list.add(new String[]{
                            String.valueOf(rs.getLong("rental_id")),
                            String.valueOf(rs.getLong("vehicle_id")),
                            rs.getString("make") + " " + rs.getString("model"),
                            rs.getString("category"),
                            rs.getString("lease_start_date"),
                            rs.getString("lease_end_date"),
                            String.valueOf(rs.getInt("duration_days")),
                            rs.getString("rate_type"),
                            String.format("%,.2f", rs.getDouble("agreed_rate")),
                            String.format("%,.2f", rs.getDouble("monthly_mrr"))
                        });
                    }
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error_message", "Error generating fleet report: " + e.getMessage());
        }

        double overall_avg_duration = (total_active_leases > 0)
                ? (weighted_duration_sum / total_active_leases) : 0.0;
        double overall_avg_monthly_rate = (total_active_leases > 0)
                ? (total_mrr / total_active_leases) : 0.0;

        String period_label = has_period
                ? (start_date.trim() + " to " + end_date.trim())
                : "All Recorded Lease Periods";

        // Send summary cards, category aggregate table, and lease breakdown to fleet_report.jsp
        request.setAttribute("category_summary_list", category_summary_list);
        request.setAttribute("active_lease_list", active_lease_list);
        request.setAttribute("total_active_leases", total_active_leases);
        request.setAttribute("overall_avg_duration", overall_avg_duration);
        request.setAttribute("overall_avg_monthly_rate", overall_avg_monthly_rate);
        request.setAttribute("total_mrr", total_mrr);
        request.setAttribute("start_date", has_period ? start_date.trim() : "");
        request.setAttribute("end_date", has_period ? end_date.trim() : "");
        request.setAttribute("period_label", period_label);

        request.getRequestDispatcher("fleet_report.jsp").forward(request, response);
    }
}