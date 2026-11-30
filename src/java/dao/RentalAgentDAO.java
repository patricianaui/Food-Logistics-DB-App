package dao;

import model.RentalAgent;
import model.RentalAgentReport;
import util.DBConnection;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class RentalAgentDAO {

    // CREATE
    public boolean addAgent(RentalAgent agent) {
        String sql = "INSERT INTO rental_agents "
                + "(full_name, phone, monthly_quota, status) "
                + "VALUES (?, ?, ?, ?)";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, agent.getFull_name());
            ps.setString(2, agent.getPhone());
            ps.setDouble(3, agent.getMonthly_quota());
            ps.setString(4, agent.getStatus());

            return ps.executeUpdate() > 0;

        } catch (SQLException | ClassNotFoundException e) {
            e.printStackTrace();
            return false;
        }
    }

    // READ ALL
    public List<RentalAgent> getAllAgents() {
        List<RentalAgent> agents = new ArrayList<>();

        String sql = "SELECT * FROM rental_agents ORDER BY agent_id";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                RentalAgent agent = new RentalAgent(
                        rs.getInt("agent_id"),
                        rs.getString("full_name"),
                        rs.getString("phone"),
                        rs.getDouble("monthly_quota"),
                        rs.getString("status")
                );

                agents.add(agent);
            }

        } catch (SQLException | ClassNotFoundException e) {
            e.printStackTrace();
        }

        return agents;
    }

    // READ BY ID
    public RentalAgent getAgentById(int agentId) {
        String sql = "SELECT * FROM rental_agents WHERE agent_id = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, agentId);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return new RentalAgent(
                            rs.getInt("agent_id"),
                            rs.getString("full_name"),
                            rs.getString("phone"),
                            rs.getDouble("monthly_quota"),
                            rs.getString("status")
                    );
                }
            }

        } catch (SQLException | ClassNotFoundException e) {
            e.printStackTrace();
        }

        return null;
    }

    // UPDATE
    public boolean updateAgent(RentalAgent agent) {
        String sql = "UPDATE rental_agents SET "
                + "full_name = ?, phone = ?, monthly_quota = ?, status = ? "
                + "WHERE agent_id = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, agent.getFull_name());
            ps.setString(2, agent.getPhone());
            ps.setDouble(3, agent.getMonthly_quota());
            ps.setString(4, agent.getStatus());
            ps.setInt(5, agent.getAgent_id());

            return ps.executeUpdate() > 0;

        } catch (SQLException | ClassNotFoundException e) {
            e.printStackTrace();
            return false;
        }
    }

    // DELETE
    public boolean deleteAgent(int agentId) {
        String sql = "DELETE FROM rental_agents WHERE agent_id = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, agentId);

            return ps.executeUpdate() > 0;

        } catch (SQLException | ClassNotFoundException e) {
            e.printStackTrace();
            return false;
        }
    }
    
        // FILTER BY STATUS
    public List<RentalAgent> filterByStatus(String status) {
        List<RentalAgent> agents = new ArrayList<>();

        String sql = "SELECT * FROM rental_agents WHERE status = ? "
                   + "ORDER BY agent_id";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, status);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    RentalAgent agent = new RentalAgent(
                            rs.getInt("agent_id"),
                            rs.getString("full_name"),
                            rs.getString("phone"),
                            rs.getDouble("monthly_quota"),
                            rs.getString("status")
                    );

                    agents.add(agent);
                }
            }

        } catch (SQLException | ClassNotFoundException e) {
            e.printStackTrace();
        }

        return agents;
    }

    // FILTER BY MONTHLY QUOTA THRESHOLD
    public List<RentalAgent> filterByQuota(double quota) {
        List<RentalAgent> agents = new ArrayList<>();

        String sql = "SELECT * FROM rental_agents "
                   + "WHERE monthly_quota >= ? ORDER BY monthly_quota DESC";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setDouble(1, quota);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    RentalAgent agent = new RentalAgent(
                            rs.getInt("agent_id"),
                            rs.getString("full_name"),
                            rs.getString("phone"),
                            rs.getDouble("monthly_quota"),
                            rs.getString("status")
                    );

                    agents.add(agent);
                }
            }

        } catch (SQLException | ClassNotFoundException e) {
            e.printStackTrace();
        }

        return agents;
    }
    
        // FILTER AGENTS WHO MEET OR EXCEED MONTHLY QUOTA
    public List<RentalAgent> filterAgentsMeetingQuota(int month, int year) {
        List<RentalAgent> agents = new ArrayList<>();

        String sql = "SELECT a.agent_id, a.full_name, a.phone, "
                   + "a.monthly_quota, a.status "
                   + "FROM rental_agents a "
                   + "JOIN rental_records r ON a.agent_id = r.agent_id "
                   + "WHERE MONTH(r.lease_start_date) = ? "
                   + "AND YEAR(r.lease_start_date) = ? "
                   + "GROUP BY a.agent_id, a.full_name, a.phone, "
                   + "a.monthly_quota, a.status "
                   + "HAVING SUM(r.total_contract_value) >= a.monthly_quota "
                   + "ORDER BY a.full_name";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, month);
            ps.setInt(2, year);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    RentalAgent agent = new RentalAgent(
                            rs.getInt("agent_id"),
                            rs.getString("full_name"),
                            rs.getString("phone"),
                            rs.getDouble("monthly_quota"),
                            rs.getString("status")
                    );

                    agents.add(agent);
                }
            }

        } catch (SQLException | ClassNotFoundException e) {
            e.printStackTrace();
        }

        return agents;
    }
    
    
    public List<RentalAgentReport> getAnnualAgentReport(int year) {

        List<RentalAgentReport> reports = new ArrayList<>();

        String sql =
            "SELECT a.agent_id, a.full_name, " +
            "COUNT(r.rental_id) AS annual_transactions, " +
            "COALESCE(SUM(r.total_contract_value), 0) AS annual_revenue, " +
            "COALESCE(AVG(DATEDIFF(r.lease_end_date, r.lease_start_date)), 0) AS average_rental_duration, " +
            "(SELECT COUNT(*) FROM (" +
            "   SELECT MONTH(r2.lease_start_date) AS rental_month, " +
            "          SUM(r2.total_contract_value) AS monthly_revenue " +
            "   FROM rental_records r2 " +
            "   WHERE r2.agent_id = a.agent_id " +
            "   AND YEAR(r2.lease_start_date) = ? " +
            "   GROUP BY MONTH(r2.lease_start_date) " +
            "   HAVING SUM(r2.total_contract_value) >= a.monthly_quota " +
            ") AS achieved_months) AS months_achieved " +
            "FROM rental_agents a " +
            "LEFT JOIN rental_records r ON a.agent_id = r.agent_id " +
            "AND YEAR(r.lease_start_date) = ? " +
            "GROUP BY a.agent_id, a.full_name " +
            "ORDER BY a.full_name";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, year);
            ps.setInt(2, year);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    RentalAgentReport report = new RentalAgentReport();

                    report.setAgent_id(rs.getInt("agent_id"));
                    report.setFull_name(rs.getString("full_name"));
                    report.setAnnual_transactions(rs.getInt("annual_transactions"));
                    report.setAnnual_revenue(rs.getDouble("annual_revenue"));
                    report.setAverage_rental_duration(
                        rs.getDouble("average_rental_duration")
                    );

                    int monthsAchieved = rs.getInt("months_achieved");
                    report.setMonths_achieved(monthsAchieved);
                    report.setQuota_achievement_percentage(
                        (monthsAchieved / 12.0) * 100
                    );

                    reports.add(report);
                }
            }

        } catch (SQLException | ClassNotFoundException e) {
            e.printStackTrace();
        }

        return reports;
    }

}
