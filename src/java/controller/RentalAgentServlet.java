package controller;

import dao.RentalAgentDAO;
import model.RentalAgent;

import java.io.IOException;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/RentalAgentServlet")
public class RentalAgentServlet extends HttpServlet {

    private RentalAgentDAO dao = new RentalAgentDAO();

    @Override
    protected void doGet(HttpServletRequest request,
                        HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");
        List<RentalAgent> agents;

        // EDIT
        if ("edit".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            RentalAgent agent = dao.getAgentById(id);

            request.setAttribute("agent", agent);
            request.getRequestDispatcher("rental_agent_form.jsp")
                    .forward(request, response);
            return;
        }

        // FILTER BY STATUS
        else if ("filterStatus".equals(action)) {
            String status = request.getParameter("status");
            agents = dao.filterByStatus(status);
            request.setAttribute("filterType", "status");
            request.setAttribute("filterValue", status);
        }

        // FILTER BY QUOTA
        else if ("filterQuota".equals(action)) {
            double quota = Double.parseDouble(request.getParameter("quota"));
            agents = dao.filterByQuota(quota);
            request.setAttribute("filterType", "quota");
            request.setAttribute("filterValue", quota);
        }

        // FILTER AGENTS WHO MEET OR EXCEED MONTHLY QUOTA
        else if ("filterMeetingQuota".equals(action)) {
            int month = Integer.parseInt(request.getParameter("month"));
            int year = Integer.parseInt(request.getParameter("year"));

            agents = dao.filterAgentsMeetingQuota(month, year);

            request.setAttribute("filterType", "meetingQuota");
            request.setAttribute("filterValue", month + "/" + year);
        }

        // DEFAULT: SHOW ALL
        else {
            agents = dao.getAllAgents();
        }

        request.setAttribute("agents", agents);

        request.getRequestDispatcher("rental_agents.jsp")
                .forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String action = request.getParameter("action");

        if ("add".equals(action)) {
            RentalAgent agent = new RentalAgent();
            agent.setFull_name(request.getParameter("full_name"));
            agent.setPhone(request.getParameter("phone"));
            agent.setMonthly_quota(
                    Double.parseDouble(request.getParameter("monthly_quota")));
            agent.setStatus(request.getParameter("status"));

            dao.addAgent(agent);

        } else if ("update".equals(action)) {
            RentalAgent agent = new RentalAgent();
            agent.setAgent_id(
                    Integer.parseInt(request.getParameter("agent_id")));
            agent.setFull_name(request.getParameter("full_name"));
            agent.setPhone(request.getParameter("phone"));
            agent.setMonthly_quota(
                    Double.parseDouble(request.getParameter("monthly_quota")));
            agent.setStatus(request.getParameter("status"));

            dao.updateAgent(agent);

        } else if ("delete".equals(action)) {
            int id = Integer.parseInt(request.getParameter("agent_id"));
            dao.deleteAgent(id);
        }

        response.sendRedirect("RentalAgentServlet");
    }
}
