package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import model.RentalRecord;
import util.DBConnection;

public class RentalRecordDAO {

    // Base SELECT query joining parent tables for readable names and calculating lease duration
    // NOTE: Verify column names (business_name, make, first_name, last_name) match your tables
    private static final String BASE_SELECT =
        "SELECT r.rental_id, r.customer_id, r.vehicle_id, r.agent_id, " +
        "r.lease_start_date, r.lease_end_date, r.rate_type, r.agreed_rate, r.total_contract_value, " +
        "DATEDIFF(r.lease_end_date, r.lease_start_date) AS lease_duration, " +
        "c.business_name AS customer_name, " +
        "v.make AS vehicle_name, " +
        "CONCAT(a.first_name, ' ', a.last_name) AS agent_name " +
        "FROM rental_record r " +
        "LEFT JOIN customers c ON r.customer_id = c.customer_id " +
        "LEFT JOIN vehicles v ON r.vehicle_id = v.vehicle_id " +
        "LEFT JOIN agents a ON r.agent_id = a.agent_id ";

    // 1. CREATE: Insert a new rental record
    public boolean addRentalRecord(RentalRecord record) throws SQLException, ClassNotFoundException {
        String sql = "INSERT INTO rental_record " +
                     "(customer_id, vehicle_id, agent_id, lease_start_date, lease_end_date, " +
                     "rate_type, agreed_rate, total_contract_value) " +
                     "VALUES (?, ?, ?, ?, ?, ?, ?, ?)";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setLong(1, record.getCustomerId());
            ps.setLong(2, record.getVehicleId());
            ps.setLong(3, record.getAgentId());
            ps.setString(4, record.getLeaseStartDate());
            ps.setString(5, record.getLeaseEndDate());
            ps.setString(6, record.getRateType());
            ps.setDouble(7, record.getAgreedRate());
            ps.setDouble(8, record.getTotalContractValue());

            return ps.executeUpdate() > 0;
        }
    }

    // 2. READ ALL: Get all rental records for the main table
    public List<RentalRecord> getAllRentalRecords() throws SQLException, ClassNotFoundException {
        List<RentalRecord> list = new ArrayList<>();
        String sql = BASE_SELECT + "ORDER BY r.rental_id DESC";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                list.add(mapRowToRentalRecord(rs));
            }
        }
        return list;
    }

    // 3. READ ONE: Get a single rental record by ID (used when clicking Edit)
    public RentalRecord getRentalRecordById(long rentalId) throws SQLException, ClassNotFoundException {
        String sql = BASE_SELECT + "WHERE r.rental_id = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setLong(1, rentalId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return mapRowToRentalRecord(rs);
                }
            }
        }
        return null;
    }

    // 4. UPDATE: Save changes to an existing rental record
    public boolean updateRentalRecord(RentalRecord record) throws SQLException, ClassNotFoundException {
        String sql = "UPDATE rental_record SET " +
                     "customer_id = ?, vehicle_id = ?, agent_id = ?, " +
                     "lease_start_date = ?, lease_end_date = ?, " +
                     "rate_type = ?, agreed_rate = ?, total_contract_value = ? " +
                     "WHERE rental_id = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setLong(1, record.getCustomerId());
            ps.setLong(2, record.getVehicleId());
            ps.setLong(3, record.getAgentId());
            ps.setString(4, record.getLeaseStartDate());
            ps.setString(5, record.getLeaseEndDate());
            ps.setString(6, record.getRateType());
            ps.setDouble(7, record.getAgreedRate());
            ps.setDouble(8, record.getTotalContractValue());
            ps.setLong(9, record.getRentalId());

            return ps.executeUpdate() > 0;
        }
    }

    // 5. DELETE: Remove a rental record by ID
    public boolean deleteRentalRecord(long rentalId) throws SQLException, ClassNotFoundException {
        String sql = "DELETE FROM rental_record WHERE rental_id = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setLong(1, rentalId);
            return ps.executeUpdate() > 0;
        }
    }

    // ========================================================================
    // THREE REQUIRED FILTER VIEWS 
    // ========================================================================

    // Filter 1: Viewing rental records by lease duration (in days)
    public List<RentalRecord> filterByLeaseDuration(int durationDays) throws SQLException, ClassNotFoundException {
        List<RentalRecord> list = new ArrayList<>();
        String sql = BASE_SELECT +
                     "WHERE DATEDIFF(r.lease_end_date, r.lease_start_date) = ? " +
                     "ORDER BY r.rental_id DESC";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, durationDays);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(mapRowToRentalRecord(rs));
                }
            }
        }
        return list;
    }

    // Filter 2: Viewing rental records by customer ID
    public List<RentalRecord> filterByCustomerId(long customerId) throws SQLException, ClassNotFoundException {
        List<RentalRecord> list = new ArrayList<>();
        String sql = BASE_SELECT +
                     "WHERE r.customer_id = ? " +
                     "ORDER BY r.rental_id DESC";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setLong(1, customerId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(mapRowToRentalRecord(rs));
                }
            }
        }
        return list;
    }

    // Filter 3: Viewing rental records by daily/monthly rate (rate type and/or max rate)
    public List<RentalRecord> filterByRate(String rateType, double maxRate) throws SQLException, ClassNotFoundException {
        List<RentalRecord> list = new ArrayList<>();
        String sql = BASE_SELECT + "WHERE 1=1 ";

        if (rateType != null && !rateType.isEmpty() && !rateType.equals("ALL")) {
            sql += "AND r.rate_type = ? ";
        }
        if (maxRate > 0) {
            sql += "AND r.agreed_rate <= ? ";
        }
        sql += "ORDER BY r.rental_id DESC";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            int paramIndex = 1;
            if (rateType != null && !rateType.isEmpty() && !rateType.equals("ALL")) {
                ps.setString(paramIndex++, rateType);
            }
            if (maxRate > 0) {
                ps.setDouble(paramIndex++, maxRate);
            }

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(mapRowToRentalRecord(rs));
                }
            }
        }
        return list;
    }

    // ========================================================================
    // DROPDOWN HELPERS FOR RENTAL FORM (Populates <select> options from DB)
    // ========================================================================

    // Returns list of [customer_id, business_name]
    public List<String[]> getCustomerOptions() throws SQLException, ClassNotFoundException {
        List<String[]> options = new ArrayList<>();
        String sql = "SELECT customer_id, business_name FROM customers ORDER BY business_name";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                options.add(new String[]{
                    String.valueOf(rs.getLong("customer_id")),
                    rs.getString("business_name")
                });
            }
        }
        return options;
    }

    // Returns list of [vehicle_id, label, daily_rate, monthly_rate]
    public List<String[]> getVehicleOptions() throws SQLException, ClassNotFoundException {
        List<String[]> options = new ArrayList<>();
        String sql = "SELECT vehicle_id, make, category, daily_rate, monthly_rate, status " +
                     "FROM vehicles ORDER BY make";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                String label = rs.getString("make") + " - " + rs.getString("category")
                             + " (" + rs.getString("status") + ")";
                options.add(new String[]{
                    String.valueOf(rs.getLong("vehicle_id")),
                    label,
                    String.valueOf(rs.getDouble("daily_rate")),
                    String.valueOf(rs.getDouble("monthly_rate"))
                });
            }
        }
        return options;
    }

    // Returns list of [agent_id, full_name]
    public List<String[]> getAgentOptions() throws SQLException, ClassNotFoundException {
        List<String[]> options = new ArrayList<>();
        String sql = "SELECT agent_id, first_name, last_name FROM agents ORDER BY last_name";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                String fullName = rs.getString("first_name") + " " + rs.getString("last_name");
                options.add(new String[]{
                    String.valueOf(rs.getLong("agent_id")),
                    fullName
                });
            }
        }
        return options;
    }

    // Helper method to convert a ResultSet row into a RentalRecord object
    private RentalRecord mapRowToRentalRecord(ResultSet rs) throws SQLException {
        RentalRecord r = new RentalRecord();
        r.setRentalId(rs.getLong("rental_id"));
        r.setCustomerId(rs.getLong("customer_id"));
        r.setVehicleId(rs.getLong("vehicle_id"));
        r.setAgentId(rs.getLong("agent_id"));
        r.setLeaseStartDate(rs.getString("lease_start_date"));
        r.setLeaseEndDate(rs.getString("lease_end_date"));
        r.setRateType(rs.getString("rate_type"));
        r.setAgreedRate(rs.getDouble("agreed_rate"));
        r.setTotalContractValue(rs.getDouble("total_contract_value"));
        r.setLeaseDuration(rs.getInt("lease_duration"));

        String customerName = rs.getString("customer_name");
        r.setCustomerName(customerName != null ? customerName : "Customer #" + r.getCustomerId());

        String vehicleName = rs.getString("vehicle_name");
        r.setVehicleName(vehicleName != null ? vehicleName : "Vehicle #" + r.getVehicleId());

        String agentName = rs.getString("agent_name");
        r.setAgentName(agentName != null ? agentName : "Agent #" + r.getAgentId());

        return r;
    }
}