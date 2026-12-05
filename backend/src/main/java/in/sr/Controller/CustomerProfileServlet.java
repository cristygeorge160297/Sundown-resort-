package in.sr.Controller;

import java.io.IOException;

import in.sr.DAO.CustomerProfileDAO;
import in.sr.Model.Customer;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;


@WebServlet("/customerProfile")
public class CustomerProfileServlet extends HttpServlet {

	private CustomerProfileDAO customerProfileDAO;

	@Override
	public void init() {

		customerProfileDAO = new CustomerProfileDAO();
	}
	//get profile
	protected void doGet(HttpServletRequest request, HttpServletResponse response) 
			throws ServletException, IOException {
		HttpSession session = request.getSession(false);

		// Check whether customer is logged in
		if (session == null || session.getAttribute("customerId") == null) {

			response.sendRedirect("login.jsp");
			return;
		}

		// Get customer ID from session
		int customerId = (Integer) session.getAttribute("customerId");

		// Get customer profile
		Customer customer = customerProfileDAO.getCustomerProfile(customerId);

		if (customer == null) {
			response.sendRedirect("customerDashboard.jsp");
			return;
		}

		// Send customer object to JSP
		request.setAttribute("customer", customer);

		request.getRequestDispatcher("customerProfile.jsp").forward(request, response);
	}
	//edit profile
	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		HttpSession session = request.getSession(false);

		// Check login
		if (session == null || session.getAttribute("customerId") == null) {

			response.sendRedirect("login.jsp");
			return;
		}

		// Get customer ID from session
		int customerId = (Integer) session.getAttribute("customerId");

		// Get updated values from form
		String customerName = request.getParameter("customerName");
		String phone = request.getParameter("phone");
		String address = request.getParameter("address");

		// Create Customer object
		Customer customer = new Customer();

		customer.setCustomerId(customerId);
		customer.setCustomerName(customerName);
		customer.setPhone(phone);
		customer.setAddress(address);

		// Update profile
		String result = customerProfileDAO.updateCustomerProfile(customer);

		if ("SUCCESS".equals(result)) {

			// Update name stored in session
			session.setAttribute("customerName", customerName);

			response.sendRedirect("customerProfile?success=updated");

		} else {
			response.sendRedirect("customerProfile?edit=true&error=failed");
		}
	}

}
