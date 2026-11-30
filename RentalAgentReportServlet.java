
package controller;

import dao.RentalAgentDAO;
import model.RentalAgentReport;

import java.io.IOException;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/RentalAgentReportServlet")
public class RentalAgentReportServlet extends HttpServlet {

    private RentalAgentDAO agentDAO;

    @Override
    public void init() {
        agentDAO = new RentalAgentDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        int year = 2026;

        try {
            String yearParam = request.getParameter("year");

            if (yearParam != null && !yearParam.isEmpty()) {
                year = Integer.parseInt(yearParam);
            }
        } catch (NumberFormatException e) {
            year = 2026;
        }

        List<RentalAgentReport> reports =
                agentDAO.getAnnualAgentReport(year);

        request.setAttribute("reports", reports);
        request.setAttribute("selectedYear", year);

        request.getRequestDispatcher("rental_agent_report.jsp")
               .forward(request, response);
    }
}
