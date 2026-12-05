package in.sr.Controller;

import java.io.IOException;
import java.util.List;

import in.sr.DAO.CustomerDAO;
import in.sr.Model.Customer;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;


@WebServlet("/adminCustomers")
public class AdminCustomerServlet extends HttpServlet {
    private CustomerDAO customerDAO;

    @Override
    public void init() {
        customerDAO = new CustomerDAO();
    }

	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		String customerId = request.getParameter("customerId");

		// View customer by id
		if (customerId != null) {

			try {

				int customerIdValue = Integer.parseInt(customerId);

				Customer customer = customerDAO.getCustomerById(customerIdValue);

				request.setAttribute("customer", customer);

				request.getRequestDispatcher("adminCustomerDetails.jsp").forward(request, response);

				return;

			} catch (Exception e) {

				e.printStackTrace();

				response.sendRedirect("adminCustomers?error=failed");

				return;
			}
		}

		// Display all customers
		List<Customer> customers = customerDAO.getAllCustomers();

		request.setAttribute("customers", customers);

		request.getRequestDispatcher("adminCustomers.jsp").forward(request, response);
	}

	//update 
	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		String customerId = request.getParameter("customerId");

		String status = request.getParameter("status");

		try {

			int customerIdValue = Integer.parseInt(customerId);

			String result = customerDAO.updateCustomerStatus(customerIdValue, status);

			if ("SUCCESS".equals(result)) {

				response.sendRedirect("adminCustomers?success=" + status.toLowerCase());

			} else {

				response.sendRedirect("adminCustomers?error=failed");
			}

		} catch (Exception e) {

			e.printStackTrace();

			response.sendRedirect("adminCustomers?error=failed");
		}
	}
}
