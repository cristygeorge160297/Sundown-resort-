package in.sr.DAO;

import java.sql.CallableStatement;
import java.sql.Connection;
import java.sql.ResultSet;

import in.sr.Model.Customer;
import in.sr.Util.DBConnection;

public class CustomerProfileDAO {
	//get customer
	public Customer getCustomerProfile(int customerId) {

        String sql = "{CALL cus_getProfile(?)}";

        Customer customer = null;

        try (
            Connection con = DBConnection.getConnection();
            CallableStatement cs = con.prepareCall(sql)
        ) {

            cs.setInt(1, customerId);

            boolean hasResult = cs.execute();

            if (hasResult) {

                try (ResultSet rs = cs.getResultSet()) {

                    if (rs.next()) {

                        customer = new Customer();

						customer.setCustomerId(rs.getInt("customer_id"));
						customer.setCustomerName(rs.getString("customer_name"));
						customer.setEmail(rs.getString("email"));
						customer.setPhone(rs.getString("phone"));
						customer.setAddress(rs.getString("address"));
						customer.setStatus(rs.getString("status"));
					}
				}
			}

		} catch (Exception e) {
			e.printStackTrace();
		}
		return customer;
    }
	
	//edit customer
	public String updateCustomerProfile(Customer customer) {

	    String sql = "{CALL cus_updateProfile(?, ?, ?, ?)}";

	    try (
	        Connection con = DBConnection.getConnection();
	        CallableStatement cs = con.prepareCall(sql)
	    ) {

	        cs.setInt(1, customer.getCustomerId());
	        cs.setString(2, customer.getCustomerName());
	        cs.setString(3, customer.getPhone());
	        cs.setString(4, customer.getAddress());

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
}
