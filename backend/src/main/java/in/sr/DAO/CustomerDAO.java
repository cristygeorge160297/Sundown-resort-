package in.sr.DAO;

import java.sql.CallableStatement;
import java.sql.Connection;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import in.sr.Model.Customer;
import in.sr.Util.DBConnection;

public class CustomerDAO {
	//register customer
	public String registerCustomer(Customer customer) {

        String sql = "{CALL cus_register(?, ?, ?, ?, ?)}";

        try (
            Connection con = DBConnection.getConnection();
            CallableStatement cs = con.prepareCall(sql)
        ) {

            cs.setString(1, customer.getCustomerName());
            cs.setString(2, customer.getEmail());
            cs.setString(3, customer.getPhone());
            cs.setString(4, customer.getPassword());
            cs.setString(5, customer.getAddress());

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
	//admin view all customer
	public List<Customer> getAllCustomers() {

	    String sql = "{CALL admin_getAllCustomers}";

	    List<Customer> customers = new ArrayList<>();

	    try (
	        Connection con = DBConnection.getConnection();
	        CallableStatement cs = con.prepareCall(sql)
	    ) {

	        boolean hasResult = cs.execute();

	        if (hasResult) {

	            try (ResultSet rs = cs.getResultSet()) {

	                while (rs.next()) {

	                    Customer customer = new Customer();

						customer.setCustomerId(rs.getInt("customer_id"));
						customer.setCustomerName(rs.getString("customer_name"));
						customer.setEmail(rs.getString("email"));
						customer.setPhone(rs.getString("phone"));
						customer.setAddress(rs.getString("address"));
						customer.setStatus(rs.getString("status"));
						customer.setCreatedDate(rs.getTimestamp("created_date"));
						customers.add(customer);
					}
				}
			}

		} catch (Exception e) {
			e.printStackTrace();
		}
		return customers;
	}
	//admin customer get by id
	public Customer getCustomerById(int customerId) {

	    String sql = "{CALL admin_getCustomerById(?)}";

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
						customer.setCreatedDate(rs.getTimestamp("created_date"));
					}
				}
			}

	    } catch (Exception e) {
	        e.printStackTrace();
	    }
	    return customer;
	}
	//admin update customer 
	public String updateCustomerStatus(
	        int customerId,
	        String status) {

	    String sql =
	        "{CALL admin_updateCustomerStatus(?, ?)}";

	    try (
	        Connection con = DBConnection.getConnection();
	        CallableStatement cs = con.prepareCall(sql)
	    ) {

	        cs.setInt(1, customerId);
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
}
