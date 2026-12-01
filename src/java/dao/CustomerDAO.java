package dao;

import model.CustomerRentalReport;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import model.Customer;
import util.DBConnection;

public class CustomerDAO {

    private static final String BASE_SELECT =
        "SELECT customer_id, business_name, company_type, " +
        "representative_first_name, representative_last_name, " +
        "representative_contact_no, registration_date " +
        "FROM customers ";

    // 1. CREATE: Insert a new customer record
    public boolean addCustomer(Customer c) throws SQLException, ClassNotFoundException {
        String sql = "INSERT INTO customers " +
                     "(business_name, company_type, representative_first_name, " +
                     "representative_last_name, representative_contact_no, registration_date) " +
                     "VALUES (?, ?, ?, ?, ?, ?)";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, c.get_business_name());
            ps.setString(2, c.get_company_type());
            ps.setString(3, c.get_representative_first_name());
            ps.setString(4, c.get_representative_last_name());
            ps.setString(5, c.get_representative_contact_no());
            ps.setString(6, c.get_registration_date());

            return ps.executeUpdate() > 0;
        }
    }

    // 2. READ ALL: Get all customers
    public List<Customer> getAllCustomers() throws SQLException, ClassNotFoundException {
        List<Customer> list = new ArrayList<>();
        String sql = BASE_SELECT + "ORDER BY business_name ASC";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                list.add(mapRowToCustomer(rs));
            }
        }
        return list;
    }

    // 3. READ ONE: Get a customer by ID
    public Customer getCustomerById(long customerId) throws SQLException, ClassNotFoundException {
        String sql = BASE_SELECT + "WHERE customer_id = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setLong(1, customerId);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return mapRowToCustomer(rs);
                }
            }
        }
        return null;
    }

    // 4. UPDATE: Update an existing customer
    public boolean updateCustomer(Customer c) throws SQLException, ClassNotFoundException {
        String sql = "UPDATE customers SET " +
                     "business_name = ?, company_type = ?, " +
                     "representative_first_name = ?, representative_last_name = ?, " +
                     "representative_contact_no = ?, registration_date = ? " +
                     "WHERE customer_id = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, c.get_business_name());
            ps.setString(2, c.get_company_type());
            ps.setString(3, c.get_representative_first_name());
            ps.setString(4, c.get_representative_last_name());
            ps.setString(5, c.get_representative_contact_no());
            ps.setString(6, c.get_registration_date());
            ps.setLong(7, c.get_customer_id());

            return ps.executeUpdate() > 0;
        }
    }

    // 5. DELETE: Delete a customer by ID
    public boolean deleteCustomer(long customerId) throws SQLException, ClassNotFoundException {
        String sql = "DELETE FROM customers WHERE customer_id = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setLong(1, customerId);
            return ps.executeUpdate() > 0;
        }
    }

    // ==============================================================
    // REQUIRED FILTER VIEWS
    // ==============================================================

    // Filter 1: Viewing customers by registration month and year
    public List<Customer> filterByRegistrationDate(int month, int year)
            throws SQLException, ClassNotFoundException {

        List<Customer> list = new ArrayList<>();
        String sql = BASE_SELECT +
                     "WHERE MONTH(registration_date) = ? " +
                     "AND YEAR(registration_date) = ? " +
                     "ORDER BY registration_date DESC";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, month);
            ps.setInt(2, year);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(mapRowToCustomer(rs));
                }
            }
        }
        return list;
    }

    // Filter 2: Viewing customers by representative first or last name
    public List<Customer> filterByRepresentativeName(String name)
            throws SQLException, ClassNotFoundException {

        List<Customer> list = new ArrayList<>();
        String sql = BASE_SELECT +
                     "WHERE representative_first_name LIKE ? " +
                     "OR representative_last_name LIKE ? " +
                     "ORDER BY representative_last_name, representative_first_name";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            String search = "%" + name + "%";
            ps.setString(1, search);
            ps.setString(2, search);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(mapRowToCustomer(rs));
                }
            }
        }
        return list;
    }

    // Filter 3: Viewing customers by customer ID
    public List<Customer> filterByCustomerId(long customerId)
            throws SQLException, ClassNotFoundException {

        List<Customer> list = new ArrayList<>();
        String sql = BASE_SELECT + "WHERE customer_id = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setLong(1, customerId);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(mapRowToCustomer(rs));
                }
            }
        }
        return list;
    }

    // Filter 4: Viewing customers by company type
    public List<Customer> filterByCompanyType(String companyType)
            throws SQLException, ClassNotFoundException {

        List<Customer> list = new ArrayList<>();
        String sql = BASE_SELECT +
                     "WHERE company_type = ? " +
                     "ORDER BY business_name ASC";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, companyType);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(mapRowToCustomer(rs));
                }
            }
        }
        return list;
    }

    // Filter 5: Viewing customers by representative contact number
    public List<Customer> filterByContactNumber(String contactNumber)
            throws SQLException, ClassNotFoundException {

        List<Customer> list = new ArrayList<>();
        String sql = BASE_SELECT +
                     "WHERE representative_contact_no LIKE ? " +
                     "ORDER BY business_name ASC";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, "%" + contactNumber + "%");

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(mapRowToCustomer(rs));
                }
            }
        }
        return list;
    }

    // ==============================================================
    // HELPER METHOD
    // ==============================================================

    // Convert a ResultSet row into a Customer object
    private Customer mapRowToCustomer(ResultSet rs) throws SQLException {
        Customer c = new Customer();

        c.set_customer_id(rs.getLong("customer_id"));
        c.set_business_name(rs.getString("business_name"));
        c.set_company_type(rs.getString("company_type"));
        c.set_representative_first_name(rs.getString("representative_first_name"));
        c.set_representative_last_name(rs.getString("representative_last_name"));
        c.set_representative_contact_no(rs.getString("representative_contact_no"));
        c.set_registration_date(rs.getString("registration_date"));

        return c;
    }
    
    public List<CustomerRentalReport> getMonthlyRentalReport(int month, int year) {
    List<CustomerRentalReport> reportList = new ArrayList<>();

    String sql = "SELECT c.customer_id, c.business_name, c.company_type, " +
                 "COUNT(r.rental_id) AS total_rentals, " +
                 "COALESCE(SUM(r.total_contract_value), 0) AS total_revenue " +
                 "FROM customers c " +
                 "INNER JOIN rental_records r ON c.customer_id = r.customer_id " +
                 "WHERE MONTH(r.lease_start_date) = ? " +
                 "AND YEAR(r.lease_start_date) = ? " +
                 "GROUP BY c.customer_id, c.business_name, c.company_type " +
                 "ORDER BY c.company_type ASC, total_revenue DESC, c.business_name ASC";

    try (Connection conn = DBConnection.getConnection();
         PreparedStatement ps = conn.prepareStatement(sql)) {

        ps.setInt(1, month);
        ps.setInt(2, year);

        try (ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                CustomerRentalReport row = new CustomerRentalReport(
                    rs.getLong("customer_id"),
                    rs.getString("business_name"),
                    rs.getString("company_type"),
                    rs.getInt("total_rentals"),
                    rs.getDouble("total_revenue")
                );
                reportList.add(row);
            }
        }
    } catch (SQLException | ClassNotFoundException e) {
        e.printStackTrace();
    }

    return reportList;
    }
}

