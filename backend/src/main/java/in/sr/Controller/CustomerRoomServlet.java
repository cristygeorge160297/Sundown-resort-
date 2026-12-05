package in.sr.Controller;

import java.io.IOException;
import java.sql.Date;
import java.util.List;

import in.sr.DAO.BookingDAO;
import in.sr.DAO.RoomDAO;
import in.sr.Model.Booking;
import in.sr.Model.Room;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

/**
 * Servlet implementation class CustomerRoomServlet
 */
@WebServlet("/customerRooms")
public class CustomerRoomServlet extends HttpServlet {
	private RoomDAO roomDAO;
	private BookingDAO bookingDAO;

    @Override
    public void init() {
        roomDAO = new RoomDAO();
        bookingDAO = new BookingDAO();
    }
    //check availability
	protected void doGet(HttpServletRequest request, HttpServletResponse response) 
			throws ServletException, IOException {
		String checkInDate = request.getParameter("checkInDate");
		String checkOutDate = request.getParameter("checkOutDate");
		String guests = request.getParameter("numberOfGuests");

		// First time opening the page
		if (checkInDate == null || checkOutDate == null || guests == null) {

			request.getRequestDispatcher("customerRooms.jsp").forward(request, response);
			return;
		}

		try {

			int numberOfGuests = Integer.parseInt(guests);

			List<Room> rooms = roomDAO.getAvailableRooms(checkInDate, checkOutDate, numberOfGuests);

			request.setAttribute("rooms", rooms);
			request.setAttribute("checkInDate", checkInDate);
			request.setAttribute("checkOutDate", checkOutDate);
			request.setAttribute("numberOfGuests", numberOfGuests);

		} catch (NumberFormatException e) {
			request.setAttribute("error", "Invalid number of guests.");
		}
		request.getRequestDispatcher("customerRooms.jsp").forward(request, response);
	}
	//book room
	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		HttpSession session = request.getSession(false);

		if (session == null || session.getAttribute("customerId") == null) {

			response.sendRedirect("login.jsp");
			return;
		}

		int customerId = (Integer) session.getAttribute("customerId");

		String roomId = request.getParameter("roomId");
		String checkInDate = request.getParameter("checkInDate");
		String checkOutDate = request.getParameter("checkOutDate");
		String guests = request.getParameter("numberOfGuests");

		try {

			int roomIdValue = Integer.parseInt(roomId);

			int numberOfGuests = Integer.parseInt(guests);

			Booking booking = new Booking();

			booking.setCustomerId(customerId);
			booking.setRoomId(roomIdValue);
			booking.setCheckInDate(Date.valueOf(checkInDate));
			booking.setCheckOutDate(Date.valueOf(checkOutDate));
			booking.setNumberOfGuests(numberOfGuests);

			String result = bookingDAO.createBooking(booking);

			if ("SUCCESS".equals(result)) {
				response.sendRedirect("customerRooms?success=booked");
				
			} else if ("INVALID_DATES".equals(result)) {
				response.sendRedirect("customerRooms?error=dates");

			} else if ("INVALID_GUESTS".equals(result)) {
				response.sendRedirect("customerRooms?error=guests");

			} else if ("ROOM_NOT_AVAILABLE".equals(result)) {
				response.sendRedirect("customerRooms?error=unavailable");

			} else if ("ROOM_ALREADY_BOOKED".equals(result)) {
				response.sendRedirect("customerRooms?error=booked");

			} else {
				response.sendRedirect("customerRooms?error=failed");
			}
		} catch (Exception e) {
			e.printStackTrace();
			response.sendRedirect("customerRooms?error=failed");
	    }
	}

}
