package in.sr.DAO;

import java.sql.CallableStatement;
import java.sql.Connection;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import in.sr.Model.Room;
import in.sr.Util.DBConnection;

public class RoomDAO {
	//get all rooms
	public List<Room> getAllRooms() {

        String sql = "{CALL admin_getAllRooms}";

        List<Room> rooms = new ArrayList<>();

        try (
            Connection con = DBConnection.getConnection();
            CallableStatement cs = con.prepareCall(sql)
        ) {

            boolean hasResult = cs.execute();

            if (hasResult) {

                try (ResultSet rs = cs.getResultSet()) {

                    while (rs.next()) {

                        Room room = new Room();

						room.setRoomId(rs.getInt("room_id"));
						room.setRoomNumber(rs.getString("room_number"));
						room.setRoomType(rs.getString("room_type"));
						room.setPricePerNight(rs.getDouble("price_per_night"));
						room.setCapacity(rs.getInt("capacity"));
						room.setStatus(rs.getString("status"));
						rooms.add(room);
					}
				}
			}

		} catch (Exception e) {
			e.printStackTrace();
		}
		return rooms;
    }
	
	//add room
	public String addRoom(Room room) {

	    String sql = "{CALL admin_addRoom(?, ?, ?, ?, ?)}";

	    try (
	        Connection con = DBConnection.getConnection();
	        CallableStatement cs = con.prepareCall(sql)
	    ) {

	        cs.setString(1, room.getRoomNumber());
	        cs.setString(2, room.getRoomType());
	        cs.setDouble(3, room.getPricePerNight());
	        cs.setInt(4, room.getCapacity());
	        cs.setString(5, room.getStatus());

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
	
	//update room
	public String updateRoom(Room room) {

	    String sql = "{CALL admin_updateRoom(?, ?, ?, ?, ?, ?)}";

	    try (
	        Connection con = DBConnection.getConnection();
	        CallableStatement cs = con.prepareCall(sql)
	    ) {

	        cs.setInt(1, room.getRoomId());
	        cs.setString(2, room.getRoomNumber());
	        cs.setString(3, room.getRoomType());
	        cs.setDouble(4, room.getPricePerNight());
	        cs.setInt(5, room.getCapacity());
	        cs.setString(6, room.getStatus());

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
	
	//get by id
	public Room getRoomById(int roomId) {

	    String sql = "{CALL admin_getRoomById(?)}";

	    Room room = null;

	    try (
	        Connection con = DBConnection.getConnection();
	        CallableStatement cs = con.prepareCall(sql)
	    ) {

	        cs.setInt(1, roomId);

	        boolean hasResult = cs.execute();

	        if (hasResult) {

	            try (ResultSet rs = cs.getResultSet()) {

	                if (rs.next()) {

						room = new Room();

						room.setRoomId(rs.getInt("room_id"));
						room.setRoomNumber(rs.getString("room_number"));
						room.setRoomType(rs.getString("room_type"));
						room.setPricePerNight(rs.getDouble("price_per_night"));
						room.setCapacity(rs.getInt("capacity"));
						room.setStatus(rs.getString("status"));
					}
				}
			}

		} catch (Exception e) {
			e.printStackTrace();
		}
		return room;
	}
	
	//check room availablity
	public List<Room> getAvailableRooms(String checkInDate,
	        String checkOutDate,int numberOfGuests) {

	    String sql = "{CALL cus_getAvailableRooms(?, ?, ?)}";

	    List<Room> rooms = new ArrayList<>();

	    try (
	        Connection con = DBConnection.getConnection();
	        CallableStatement cs = con.prepareCall(sql)
	    ) {

	        cs.setString(1, checkInDate);
	        cs.setString(2, checkOutDate);
	        cs.setInt(3, numberOfGuests);

	        boolean hasResult = cs.execute();

	        if (hasResult) {

				try (ResultSet rs = cs.getResultSet()) {

					while (rs.next()) {

						Room room = new Room();

						room.setRoomId(rs.getInt("room_id"));
						room.setRoomNumber(rs.getString("room_number"));
						room.setRoomType(rs.getString("room_type"));
						room.setPricePerNight(rs.getDouble("price_per_night"));
						room.setCapacity(rs.getInt("capacity"));
						room.setStatus(rs.getString("status"));
						rooms.add(room);
					}
				}
			}

		} catch (Exception e) {
			e.printStackTrace();
		}
		return rooms;
	}
}
