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

@WebServlet("/adminBookings")
public class AdminBookingServlet extends HttpServlet {
	private BookingDAO bookingDAO;

    @Override
    public void init() {
        bookingDAO = new BookingDAO();
    }
    //view all booking
	protected void doGet(HttpServletRequest request, HttpServletResponse response) 
			throws ServletException, IOException {
		List<Booking> bookings = bookingDAO.getAllBookings();

		request.setAttribute("bookings", bookings);

		request.getRequestDispatcher("adminBookings.jsp").forward(request, response);
	}
	
	//change status
	
	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		String bookingId = request.getParameter("bookingId");

		String status = request.getParameter("status");

		try {

			int bookingIdValue = Integer.parseInt(bookingId);

			String result = bookingDAO.updateBookingStatus(bookingIdValue, status);

			if ("SUCCESS".equals(result)) {

				if ("CONFIRMED".equals(status)) {

					response.sendRedirect("adminBookings?success=confirmed");

				} else if ("CANCELLED".equals(status)) {

					response.sendRedirect("adminBookings?success=cancelled");

				} else if ("COMPLETED".equals(status)) {

					response.sendRedirect("adminBookings?success=completed");

				} else {

					response.sendRedirect("adminBookings");
				}

			} else {

				response.sendRedirect("adminBookings?error=failed");
			}

		} catch (Exception e) {

			e.printStackTrace();

			response.sendRedirect("adminBookings?error=failed");
		}
	}

}
