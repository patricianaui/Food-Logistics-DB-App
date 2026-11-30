/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import model.Vehicle;
import util.DBConnection;

public class VehicleDAO {

    private static final String BASE_SELECT =
        "SELECT vehicle_id, make, model, category, weight_limit, volume_limit, " +
        "daily_rate, monthly_rate, status FROM vehicles ";

    // 1. CREATE: insert a new vehicle record
    public boolean addVehicle(Vehicle v) throws SQLException, ClassNotFoundException {
        String sql = "INSERT INTO vehicles " +
                     "(vehicle_id, make, model, category, weight_limit, volume_limit, " +
                     "daily_rate, monthly_rate, status) " +
                     "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setLong(1, v.get_vehicle_id());
            ps.setString(2, v.get_make());
            ps.setString(3, v.get_model());
            ps.setString(4, v.get_category());
            ps.setDouble(5, v.get_weight_limit());
            ps.setDouble(6, v.get_volume_limit());
            ps.setDouble(7, v.get_daily_rate());
            ps.setDouble(8, v.get_monthly_rate());
            ps.setString(9, v.get_status());

            return ps.executeUpdate() > 0;
        }
    }

    // 2. READ ALL: Get all vehicles for the main table
    public List<Vehicle> getAllVehicles() throws SQLException, ClassNotFoundException {
        List<Vehicle> list = new ArrayList<>();
        String sql = BASE_SELECT + "ORDER BY make, model";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                list.add(mapRowToVehicle(rs));
            }
        }
        return list;
    }

    // 3. READ ONE: Get a single vehicle by ID (used when clicking Edit)
    public Vehicle getVehicleById(long vehicleId) throws SQLException, ClassNotFoundException {
        String sql = BASE_SELECT + "WHERE vehicle_id = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setLong(1, vehicleId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return mapRowToVehicle(rs);
                }
            }
        }
        return null;
    }

    // 4. UPDATE: Save changes to an existing vehicle record
    public boolean updateVehicle(Vehicle v) throws SQLException, ClassNotFoundException {
        String sql = "UPDATE vehicles SET " +
                     "make = ?, model = ?, category = ?, weight_limit = ?, volume_limit = ?, " +
                     "daily_rate = ?, monthly_rate = ?, status = ? " +
                     "WHERE vehicle_id = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, v.get_make());
            ps.setString(2, v.get_model());
            ps.setString(3, v.get_category());
            ps.setDouble(4, v.get_weight_limit());
            ps.setDouble(5, v.get_volume_limit());
            ps.setDouble(6, v.get_daily_rate());
            ps.setDouble(7, v.get_monthly_rate());
            ps.setString(8, v.get_status());
            ps.setLong(9, v.get_vehicle_id());

            return ps.executeUpdate() > 0;
        }
    }

    // 5. DELETE: Remove a vehicle record by ID
    public boolean deleteVehicle(long vehicleId) throws SQLException, ClassNotFoundException {
        String sql = "DELETE FROM vehicles WHERE vehicle_id = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setLong(1, vehicleId);
            return ps.executeUpdate() > 0;
        }
    }

    // ========================================================================
    // FOUR REQUIRED FILTER VIEWS (From Revised Proposal Section 3.0)
    // ========================================================================

    // Filter 1: Viewing vehicles based on category
    public List<Vehicle> filterByCategory(String category) throws SQLException, ClassNotFoundException {
        List<Vehicle> list = new ArrayList<>();
        String sql = BASE_SELECT + "WHERE category = ? ORDER BY make, model";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, category);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(mapRowToVehicle(rs));
                }
            }
        }
        return list;
    }

    // Filter 2: Viewing vehicles based on minimum weight/volume limit
    public List<Vehicle> filterByCapacity(double minWeight, double minVolume) throws SQLException, ClassNotFoundException {
        List<Vehicle> list = new ArrayList<>();
        String sql = BASE_SELECT + "WHERE 1=1 ";

        if (minWeight > 0) {
            sql += "AND weight_limit >= ? ";
        }
        if (minVolume > 0) {
            sql += "AND volume_limit >= ? ";
        }
        sql += "ORDER BY weight_limit ASC, volume_limit ASC";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            int paramIndex = 1;
            if (minWeight > 0) {
                ps.setDouble(paramIndex++, minWeight);
            }
            if (minVolume > 0) {
                ps.setDouble(paramIndex++, minVolume);
            }

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(mapRowToVehicle(rs));
                }
            }
        }
        return list;
    }

    // Filter 3: Viewing available vehicles for rent
    public List<Vehicle> getAvailableVehicles() throws SQLException, ClassNotFoundException {
        List<Vehicle> list = new ArrayList<>();
        String sql = BASE_SELECT + "WHERE status = 'AVAILABLE' ORDER BY category, daily_rate ASC";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                list.add(mapRowToVehicle(rs));
            }
        }
        return list;
    }

    // Filter 4: Viewing available vehicles based on maximum daily rate
    public List<Vehicle> filterAvailableByDailyRate(double maxDailyRate) throws SQLException, ClassNotFoundException {
        List<Vehicle> list = new ArrayList<>();
        String sql = BASE_SELECT + "WHERE status = 'AVAILABLE' AND daily_rate <= ? ORDER BY daily_rate ASC";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setDouble(1, maxDailyRate);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(mapRowToVehicle(rs));
                }
            }
        }
        return list;
    }

    // Helper method to convert a ResultSet row into a Vehicle object
    private Vehicle mapRowToVehicle(ResultSet rs) throws SQLException {
        Vehicle v = new Vehicle();
        v.set_vehicle_id(rs.getLong("vehicle_id"));
        v.set_make(rs.getString("make"));
        v.set_model(rs.getString("model"));
        v.set_category(rs.getString("category"));
        v.set_weight_limit(rs.getDouble("weight_limit"));
        v.set_volume_limit(rs.getDouble("volume_limit"));
        v.set_daily_rate(rs.getDouble("daily_rate"));
        v.set_monthly_rate(rs.getDouble("monthly_rate"));
        v.set_status(rs.getString("status"));
        return v;
    }
}
