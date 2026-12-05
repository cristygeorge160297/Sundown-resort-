package in.sr.Controller;

import java.io.IOException;
import java.util.List;

import in.sr.DAO.BookingDAO;
import in.sr.Model.Booking;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/customerBookings")
public class CustomerBookingServlet extends HttpServlet {
	private BookingDAO bookingDAO;

	@Override
	public void init() {
		bookingDAO = new BookingDAO();
	}

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		HttpSession session = request.getSession(false);

		// Check customer session
		if (session == null || session.getAttribute("customerId") == null) {

			response.sendRedirect("login.jsp");
			return;
		}

		// Get customer ID from session
		int customerId = (Integer) session.getAttribute("customerId");

		// Get customer's bookings
		List<Booking> bookings = bookingDAO.getMyBookings(customerId);

		// Send bookings to JSP
		request.setAttribute("bookings", bookings);

		// Open JSP
		request.getRequestDispatcher("customerBookings.jsp").forward(request, response);
	}

}
