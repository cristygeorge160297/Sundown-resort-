package in.sr.Controller;

import java.io.IOException;
import java.util.List;

import in.sr.DAO.ServiceRequestDAO;
import in.sr.Model.ServiceRequest;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/adminServiceRequests")
public class AdminServiceRequestServlet extends HttpServlet {

    private ServiceRequestDAO serviceRequestDAO;

    @Override
    public void init() {
        serviceRequestDAO = new ServiceRequestDAO();
    }

    // View all service requests
    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        List<ServiceRequest> requests =
                serviceRequestDAO.getAllServiceRequests();

        request.setAttribute(
                "requests",
                requests
        );

        request.getRequestDispatcher(
                "/adminServiceRequests.jsp")
               .forward(request, response);
    }

    // Update service request status
    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String requestId =
                request.getParameter("requestId");

        String status =
                request.getParameter("status");

        try {

            int requestIdValue =
                    Integer.parseInt(requestId);

            String result =
                    serviceRequestDAO.updateServiceRequest(
                            requestIdValue,
                            status
                    );

            if ("SUCCESS".equals(result)) {

                response.sendRedirect(
                    "adminServiceRequests?success=updated"
                );

            } else {

                response.sendRedirect(
                    "adminServiceRequests?error=failed"
                );
            }

        } catch (Exception e) {

            e.printStackTrace();

            response.sendRedirect(
                "adminServiceRequests?error=failed"
            );
        }
    }
}
