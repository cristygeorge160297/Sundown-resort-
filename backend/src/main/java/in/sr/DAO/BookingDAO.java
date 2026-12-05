package in.sr.DAO;

import java.sql.CallableStatement;
import java.sql.Connection;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import in.sr.Model.Booking;
import in.sr.Util.DBConnection;

public class BookingDAO {
	//customer booking
	public String createBooking(Booking booking) {

        String sql = "{CALL cus_createBooking(?, ?, ?, ?, ?)}";

        try (
            Connection con = DBConnection.getConnection();
            CallableStatement cs = con.prepareCall(sql)
        ) {

			cs.setInt(1, booking.getCustomerId());
			cs.setInt(2, booking.getRoomId());
			cs.setDate(3, booking.getCheckInDate());
			cs.setDate(4, booking.getCheckOutDate());
			cs.setInt(5, booking.getNumberOfGuests());

			boolean hasResult = cs.execute();

			if (hasResult) {

				try (ResultSet rs = cs.getResultSet()) {

					if (rs.next()) {

						String result = rs.getString("result");

						if ("SUCCESS".equals(result)) {

							booking.setBookingId(rs.getInt("booking_id"));
							booking.setTotalAmount(rs.getDouble("total_amount"));
						}
                        return result;
                    }
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return "FAILED";
    }
	
	//admin view all booking
	public List<Booking> getAllBookings() {

	    String sql = "{CALL admin_getAllBookings}";

	    List<Booking> bookings = new ArrayList<>();

	    try (
	        Connection con = DBConnection.getConnection();
	        CallableStatement cs = con.prepareCall(sql)
	    ) {

	        boolean hasResult = cs.execute();

	        if (hasResult) {

	            try (ResultSet rs = cs.getResultSet()) {

	                while (rs.next()) {

	                    Booking booking = new Booking();

						booking.setBookingId(rs.getInt("booking_id"));
						booking.setCustomerId(rs.getInt("customer_id"));
						booking.setCustomerName(rs.getString("customer_name"));
						booking.setCustomerEmail(rs.getString("email"));
						booking.setRoomId(rs.getInt("room_id"));
						booking.setRoomNumber(rs.getString("room_number"));
						booking.setRoomType(rs.getString("room_type"));
						booking.setCheckInDate(rs.getDate("check_in_date"));
						booking.setCheckOutDate(rs.getDate("check_out_date"));
						booking.setNumberOfGuests(rs.getInt("number_of_guests"));
						booking.setTotalAmount(rs.getDouble("total_amount"));
						booking.setStatus(rs.getString("status"));
						booking.setBookingDate(rs.getTimestamp("booking_date"));
						bookings.add(booking);
					}
				}
			}

		} catch (Exception e) {
			e.printStackTrace();
		}
		return bookings;
	}
	//admin update booking status
	public String updateBookingStatus(int bookingId, String status) {

		String sql = "{CALL admin_updateBookingStatus(?, ?)}";

		try (Connection con = DBConnection.getConnection(); 
				CallableStatement cs = con.prepareCall(sql)) {

			cs.setInt(1, bookingId);
			cs.setString(2, status);

			boolean hasResult = cs.execute();

			if (hasResult) {

				try (ResultSet rs = cs.getResultSet()) {

					if (rs.next()) {

						return rs.getString("result");
					}
				}
			}

		} catch (Exception e) {

			e.printStackTrace();
		}

		return "FAILED";
	}
	
	//customer my booking
	public List<Booking> getMyBookings(int customerId) {

	    String sql = "{CALL cus_getMyBookings(?)}";

	    List<Booking> bookings = new ArrayList<>();

	    try (
	        Connection con = DBConnection.getConnection();
	        CallableStatement cs = con.prepareCall(sql)
	    ) {

	        cs.setInt(1, customerId);

	        boolean hasResult = cs.execute();

	        if (hasResult) {

	            try (ResultSet rs = cs.getResultSet()) {

	                while (rs.next()) {

	                    Booking booking = new Booking();

						booking.setBookingId(rs.getInt("booking_id"));
						booking.setRoomId(rs.getInt("room_id"));
						booking.setRoomNumber(rs.getString("room_number"));
						booking.setRoomType(rs.getString("room_type"));
						booking.setCheckInDate(rs.getDate("check_in_date"));
						booking.setCheckOutDate(rs.getDate("check_out_date"));
						booking.setNumberOfGuests(rs.getInt("number_of_guests"));
						booking.setTotalAmount(rs.getDouble("total_amount"));
						booking.setStatus(rs.getString("status"));
						booking.setBookingDate(rs.getTimestamp("booking_date"));
						bookings.add(booking);
					}
				}
			}

		} catch (Exception e) {

			e.printStackTrace();
		}

		return bookings;
	}
}
