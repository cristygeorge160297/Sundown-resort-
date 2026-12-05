package in.sr.DAO;

import java.sql.CallableStatement;
import java.sql.Connection;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import in.sr.Model.Bill;
import in.sr.Util.DBConnection;

public class BillDAO {

    // Create bill for a confirmed booking
    public String createBill(int bookingId) {

        String sql =
            "{CALL admin_createBill(?)}";

        try (
            Connection con = DBConnection.getConnection();
            CallableStatement cs = con.prepareCall(sql)
        ) {

            cs.setInt(1, bookingId);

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


    // Get bills belonging to a customer
    public List<Bill> getMyBills(int customerId) {

		String sql = "{CALL cus_getMyBills(?)}";

		List<Bill> bills = new ArrayList<>();

        try (
            Connection con = DBConnection.getConnection();
            CallableStatement cs = con.prepareCall(sql)
        ) {

            cs.setInt(1, customerId);

            boolean hasResult = cs.execute();

            if (hasResult) {

                try (ResultSet rs = cs.getResultSet()) {

                    while (rs.next()) {

                        Bill bill = new Bill();

						bill.setBillId(rs.getInt("bill_id"));
						bill.setBookingId(rs.getInt("booking_id"));
						bill.setBillAmount(rs.getDouble("bill_amount"));
						bill.setPaymentStatus(rs.getString("payment_status"));
						bill.setPaymentMethod(rs.getString("payment_method"));
						bill.setPaymentDate(rs.getTimestamp("payment_date"));
						bill.setCreatedDate(rs.getTimestamp("created_date"));
						bill.setCheckInDate(rs.getDate("check_in_date"));
						bill.setCheckOutDate(rs.getDate("check_out_date"));
						bill.setRoomNumber(rs.getString("room_number"));
						bill.setRoomType(rs.getString("room_type"));
						bills.add(bill);
					}
				}
			}

        } catch (Exception e) {

            e.printStackTrace();
        }

        return bills;
    }


    // Update payment status
    public String updatePayment(int billId,
            String paymentStatus,String paymentMethod) {

        String sql = "{CALL admin_updatePayment(?, ?, ?)}";

        try (
            Connection con = DBConnection.getConnection();
            CallableStatement cs = con.prepareCall(sql)
        ) {

            cs.setInt(1, billId);
            cs.setString(2, paymentStatus);
            cs.setString(3, paymentMethod);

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
    
 // Get all bills for admin
    public List<Bill> getAllBills() {

		String sql = "{CALL admin_getAllBills()}";

		List<Bill> bills = new ArrayList<>();

		try (Connection con = DBConnection.getConnection(); 
				CallableStatement cs = con.prepareCall(sql)) {

			boolean hasResult = cs.execute();

			if (hasResult) {

				try (ResultSet rs = cs.getResultSet()) {

					while (rs.next()) {

						Bill bill = new Bill();

						bill.setBillId(rs.getInt("bill_id"));
						bill.setBookingId(rs.getInt("booking_id"));
						bill.setCustomerId(rs.getInt("customer_id"));
						bill.setCustomerName(rs.getString("customer_name"));
						bill.setCustomerEmail(rs.getString("email"));
						bill.setBillAmount(rs.getDouble("bill_amount"));
						bill.setPaymentStatus(rs.getString("payment_status"));
						bill.setPaymentMethod(rs.getString("payment_method"));
						bill.setPaymentDate(rs.getTimestamp("payment_date"));
						bill.setCreatedDate(rs.getTimestamp("created_date"));
						bill.setCheckInDate(rs.getDate("check_in_date"));
						bill.setCheckOutDate(rs.getDate("check_out_date"));
						bill.setRoomNumber(rs.getString("room_number"));
						bill.setRoomType(rs.getString("room_type"));
						bills.add(bill);
					}
				}
			}

		} catch (Exception e) {

			e.printStackTrace();
		}

		return bills;
	}
}
