package controller;

import dao.CustomerDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.time.LocalDate;

@WebServlet("/CustomerReportServlet")
public class CustomerReportServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
                        HttpServletResponse response)
            throws ServletException, IOException {

        int month;
        int year;

        try {
            month = Integer.parseInt(request.getParameter("month"));
            year = Integer.parseInt(request.getParameter("year"));

            if (month < 1 || month > 12 || year < 2000 || year > 2100) {
                throw new NumberFormatException();
            }

        } catch (NumberFormatException e) {
            LocalDate today = LocalDate.now();
            month = today.getMonthValue();
            year = today.getYear();
        }

        CustomerDAO dao = new CustomerDAO();

        request.setAttribute("report",
                dao.getMonthlyRentalReport(month, year));

        request.setAttribute("selectedMonth", month);
        request.setAttribute("selectedYear", year);

        request.getRequestDispatcher("customer_report.jsp")
               .forward(request, response);
    }
}
