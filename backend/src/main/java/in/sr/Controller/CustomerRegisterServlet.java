package in.sr.Controller;

import java.io.IOException;

import org.mindrot.jbcrypt.BCrypt;

import in.sr.DAO.CustomerDAO;
import in.sr.Model.Customer;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;


@WebServlet("/register")
public class CustomerRegisterServlet extends HttpServlet {
	
	   private CustomerDAO customerDAO;

	    @Override
	    public void init() {
	        customerDAO = new CustomerDAO();
	    }
	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) 
			throws ServletException, IOException {
		
		String customerName = request.getParameter("customerName");
		String email = request.getParameter("email");
		String phone = request.getParameter("phone");
		String password = request.getParameter("password");
		String address = request.getParameter("address");

		// BCrypt password hashing
		String hashedPassword = BCrypt.hashpw(password, BCrypt.gensalt());

        Customer customer = new Customer();

        customer.setCustomerName(customerName);
        customer.setEmail(email);
        customer.setPhone(phone);

        // Store hashed password, NOT plain password
        customer.setPassword(hashedPassword);
        customer.setAddress(address);


        String result = customerDAO.registerCustomer(customer);


        if ("SUCCESS".equals(result)) {

            response.sendRedirect("login.jsp");
        	//response.getWriter().println("Registration Successful");

        } else if ("EMAIL_EXISTS".equals(result)) {

            response.sendRedirect(
                "register.jsp?error=email"
            );

        } else {

            response.sendRedirect(
                "register.jsp?error=failed"
            );
        }
    }

}
