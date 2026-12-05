package in.sr.Controller;

import java.io.IOException;

import org.mindrot.jbcrypt.BCrypt;

import in.sr.DAO.AdminLoginDAO;
import in.sr.DAO.CustomerLoginDAO;
import in.sr.Model.Admin;
import in.sr.Model.Customer;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;


@WebServlet("/login")
public class LoginServlet extends HttpServlet {
	
	private CustomerLoginDAO customerLoginDAO;
    private AdminLoginDAO adminLoginDAO;

    @Override
    public void init() {

        customerLoginDAO = new CustomerLoginDAO();
        adminLoginDAO = new AdminLoginDAO();
    }
	protected void doPost(HttpServletRequest request, HttpServletResponse response) 
			throws ServletException, IOException {
		String email = request.getParameter("email");
        String password = request.getParameter("password");
        String role = request.getParameter("role");

        // CUSTOMER LOGIN
        if ("CUSTOMER".equals(role)) {

            Customer customer = customerLoginDAO.loginCustomer(email);

            if (customer == null) {
				response.sendRedirect("login.jsp?error=invalid");
                return;
            }

			boolean passwordMatch = BCrypt.checkpw(password, customer.getPassword());

            if (!passwordMatch) {
				response.sendRedirect("login.jsp?error=invalid");
                return;
            }

			if (!"ACTIVE".equalsIgnoreCase(customer.getStatus())) {
				response.sendRedirect("login.jsp?error=inactive");
				return;
            }

			HttpSession session = request.getSession();

			session.setAttribute("customerId", customer.getCustomerId());
			session.setAttribute("customerName", customer.getCustomerName());
			session.setAttribute("customerEmail", customer.getEmail());
			session.setAttribute("role", "CUSTOMER");
			response.sendRedirect("customerDashboard.jsp");

			return;
		}

        // ADMIN LOGIN
        if ("ADMIN".equals(role)) {

			Admin admin = adminLoginDAO.loginAdmin(email);

			if (admin == null) {
				response.sendRedirect("login.jsp?error=invalid");
				return;
			}

			boolean passwordMatch = BCrypt.checkpw(password, admin.getPassword());

			if (!passwordMatch) {
				response.sendRedirect("login.jsp?error=invalid");
				return;
			}

			if (!"ACTIVE".equalsIgnoreCase(admin.getStatus())) {
				response.sendRedirect("login.jsp?error=inactive");
				return;
			}

			HttpSession session = request.getSession();

			session.setAttribute("adminId", admin.getAdminId());
			session.setAttribute("adminName", admin.getAdminName());
			session.setAttribute("adminEmail", admin.getEmail());
			session.setAttribute("role", "ADMIN");
			response.sendRedirect("adminDashboard");

			return;
		}

		// No role selected
		response.sendRedirect("login.jsp?error=role");

	}

}
