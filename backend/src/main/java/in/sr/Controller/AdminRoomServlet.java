package in.sr.Controller;

import java.io.IOException;
import java.util.List;

import in.sr.DAO.RoomDAO;
import in.sr.Model.Room;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;


@WebServlet("/adminRooms")
public class AdminRoomServlet extends HttpServlet {
	private RoomDAO roomDAO;

    @Override
    public void init() {
        roomDAO = new RoomDAO();
    }
	protected void doGet(HttpServletRequest request, HttpServletResponse response) 
			throws ServletException, IOException {
		// Check whether Edit was clicked
		String editRoomId = request.getParameter("edit");

		if (editRoomId != null) {

			try {

				int roomId = Integer.parseInt(editRoomId);

				Room room = roomDAO.getRoomById(roomId);

				request.setAttribute("editRoom", room);

			} catch (NumberFormatException e) {

				e.printStackTrace();
			}
		}

		// Get all rooms
		List<Room> rooms = roomDAO.getAllRooms();

		request.setAttribute("rooms", rooms);

		// Forward to JSP
		request.getRequestDispatcher("adminRooms.jsp").forward(request, response);
 
	}
	
	// Add room
    @Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

    	String action = request.getParameter("action");

        // =========================
        // ADD ROOM
        // =========================
		if ("add".equals(action)) {

			String roomNumber = request.getParameter("roomNumber");
			String roomType = request.getParameter("roomType");
			String pricePerNight = request.getParameter("pricePerNight");
			String capacity = request.getParameter("capacity");
			String status = request.getParameter("status");

			Room room = new Room();

			room.setRoomNumber(roomNumber);
			room.setRoomType(roomType);
			room.setPricePerNight(Double.parseDouble(pricePerNight));
			room.setCapacity(Integer.parseInt(capacity));
			room.setStatus(status);

			String result = roomDAO.addRoom(room);

			if ("SUCCESS".equals(result)) {
				response.sendRedirect("adminRooms?success=added");

			} else if ("ROOM_EXISTS".equals(result)) {
				response.sendRedirect("adminRooms?error=exists");

			} else {
				response.sendRedirect("adminRooms?error=failed");
			}
			return;
		}

		// =========================
		// UPDATE ROOM
		// =========================
		if ("update".equals(action)) {

			String roomId = request.getParameter("roomId");
			String roomNumber = request.getParameter("roomNumber");
			String roomType = request.getParameter("roomType");
			String pricePerNight = request.getParameter("pricePerNight");
			String capacity = request.getParameter("capacity");
			String status = request.getParameter("status");

			Room room = new Room();

			room.setRoomId(Integer.parseInt(roomId));
			room.setRoomNumber(roomNumber);
			room.setRoomType(roomType);
			room.setPricePerNight(Double.parseDouble(pricePerNight));
			room.setCapacity(Integer.parseInt(capacity));
			room.setStatus(status);

			String result = roomDAO.updateRoom(room);

			if ("SUCCESS".equals(result)) {
				response.sendRedirect("adminRooms?success=updated");

			} else if ("ROOM_EXISTS".equals(result)) {
				response.sendRedirect("adminRooms?error=exists");

			} else {
				response.sendRedirect("adminRooms?error=failed");
			}
			return;
		}
        // Unknown action
        response.sendRedirect("adminRooms?error=failed");
	}
}
