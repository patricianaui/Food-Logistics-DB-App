
package controller;

import dao.CustomerDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;
import model.Customer;

@WebServlet("/CustomerServlet")
public class CustomerServlet extends HttpServlet {

    private CustomerDAO customer_dao = new CustomerDAO();

    // Handles page loads, Delete links, Edit links, and filters
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if (action == null) {
            action = "list";
        }

        try {
            // 1. Handle Delete action
            if (action.equals("delete")) {
                long customer_id = Long.parseLong(request.getParameter("customer_id"));

                customer_dao.deleteCustomer(customer_id);

                response.sendRedirect("CustomerServlet?msg=deleted");
                return;
            }

            // 2. Load records based on the selected view or filter
            List<Customer> customer_list;

            if (action.equals("edit")) {

                long customer_id = Long.parseLong(request.getParameter("customer_id"));
                Customer edit_customer = customer_dao.getCustomerById(customer_id);

                request.setAttribute("edit_customer", edit_customer);
                customer_list = customer_dao.getAllCustomers();

            } else if (action.equals("filter_registration_date")) {

                int month = Integer.parseInt(request.getParameter("month"));
                int year = Integer.parseInt(request.getParameter("year"));

                customer_list = customer_dao.filterByRegistrationDate(month, year);

                request.setAttribute("active_filter",
                        "Registration Date: " + month + "/" + year);

            } else if (action.equals("filter_representative_name")) {

                String name = request.getParameter("name");

                customer_list = customer_dao.filterByRepresentativeName(name);

                request.setAttribute("active_filter",
                        "Representative Name: " + name);

            } else if (action.equals("filter_customer_id")) {

                long customer_id = Long.parseLong(request.getParameter("customer_id"));

                customer_list = customer_dao.filterByCustomerId(customer_id);

                request.setAttribute("active_filter",
                        "Customer ID: " + customer_id);

            } else if (action.equals("filter_company_type")) {

                String company_type = request.getParameter("company_type");

                customer_list = customer_dao.filterByCompanyType(company_type);

                request.setAttribute("active_filter",
                        "Company Type: " + company_type);

            } else if (action.equals("filter_contact_number")) {

                String contact_number = request.getParameter("contact_number");

                customer_list = customer_dao.filterByContactNumber(contact_number);

                request.setAttribute("active_filter",
                        "Contact Number: " + contact_number);

            } else {

                // Default view: show all customers
                customer_list = customer_dao.getAllCustomers();
            }

            request.setAttribute("customer_list", customer_list);

            // 3. Show confirmation banner after Add, Update, or Delete
            String msg = request.getParameter("msg");

            if ("added".equals(msg)) {
                request.setAttribute("success_message",
                        "New customer record added successfully.");

            } else if ("updated".equals(msg)) {
                request.setAttribute("success_message",
                        "Customer record updated successfully.");

            } else if ("deleted".equals(msg)) {
                request.setAttribute("success_message",
                        "Customer record deleted successfully.");
            }

        } catch (Exception e) {

            e.printStackTrace();

            request.setAttribute("error_message",
                    "Database error: " + e.getMessage());

            // Attempt to load the main table even when an error occurs
            try {
                request.setAttribute("customer_list",
                        customer_dao.getAllCustomers());
            } catch (Exception innerException) {
                innerException.printStackTrace();
            }
        }

        // Forward to the Customer JSP page
        request.getRequestDispatcher("customer.jsp").forward(request, response);
    }

    // Handles Add and Update form submissions
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {

            String customer_id_str = request.getParameter("customer_id");
            String business_name = request.getParameter("business_name");
            String company_type = request.getParameter("company_type");
            String representative_first_name =
                    request.getParameter("representative_first_name");
            String representative_last_name =
                    request.getParameter("representative_last_name");
            String representative_contact_no =
                    request.getParameter("representative_contact_no");
            String registration_date =
                    request.getParameter("registration_date");

            // If customer_id is empty, create a new customer
            if (customer_id_str == null || customer_id_str.trim().isEmpty()) {

                Customer new_customer = new Customer(
                        business_name,
                        company_type,
                        representative_first_name,
                        representative_last_name,
                        representative_contact_no,
                        registration_date
                );

                customer_dao.addCustomer(new_customer);

                response.sendRedirect("CustomerServlet?msg=added");

            } else {

                // Otherwise, update the existing customer
                long customer_id = Long.parseLong(customer_id_str);

                Customer updated_customer = new Customer(
                        customer_id,
                        business_name,
                        company_type,
                        representative_first_name,
                        representative_last_name,
                        representative_contact_no,
                        registration_date
                );

                customer_dao.updateCustomer(updated_customer);

                response.sendRedirect("CustomerServlet?msg=updated");
            }

        } catch (Exception e) {

            e.printStackTrace();

            request.setAttribute("error_message",
                    "Error saving customer record: " + e.getMessage());

            // Reload records and display the page with the error
            try {
                request.setAttribute("customer_list",
                        customer_dao.getAllCustomers());
            } catch (Exception innerException) {
                innerException.printStackTrace();
            }

            request.getRequestDispatcher("customer.jsp").forward(request, response);
        }
    }
}
