package in.sr.Controller;

import java.io.IOException;

import in.sr.DAO.ReportDAO;
import in.sr.Model.Report;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/adminDashboard")
public class AdminDashboardServlet extends HttpServlet {

    private ReportDAO reportDAO;

    @Override
    public void init() {
        reportDAO = new ReportDAO();
    }

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        Report report =
                reportDAO.getDashboardReport();

        request.setAttribute(
                "report",
                report
        );

        request.getRequestDispatcher(
                "/adminDashboard.jsp")
               .forward(request, response);
    }
}
