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
import jakarta.servlet.http.HttpSession;

@WebServlet("/customerServiceRequest")
public class CustomerServiceRequestServlet extends HttpServlet {

	private ServiceRequestDAO serviceRequestDAO;

	@Override
	public void init() {
		serviceRequestDAO = new ServiceRequestDAO();
	}

	// View service requests
	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		HttpSession session = request.getSession(false);

		if (session == null || session.getAttribute("customerId") == null) {

			response.sendRedirect("login.jsp");
			return;
		}

		int customerId = (Integer) session.getAttribute("customerId");

		List<ServiceRequest> requests = serviceRequestDAO.getMyServiceRequests(customerId);

		request.setAttribute("requests", requests);

		request.getRequestDispatcher("/customerServiceRequest.jsp").forward(request, response);
	}

	// Create service request
	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		HttpSession session = request.getSession(false);

		if (session == null || session.getAttribute("customerId") == null) {

			response.sendRedirect("login.jsp");
			return;
		}

		int customerId = (Integer) session.getAttribute("customerId");

		String serviceType = request.getParameter("serviceType");

		String description = request.getParameter("description");

		String result = serviceRequestDAO.createServiceRequest(customerId, serviceType, description);

		if ("SUCCESS".equals(result)) {

			response.sendRedirect("customerServiceRequest?success=created");

		} else {

			response.sendRedirect("customerServiceRequest?error=failed");
		}
	}
}
